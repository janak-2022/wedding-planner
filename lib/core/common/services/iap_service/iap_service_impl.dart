import 'dart:async';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:url_launcher/url_launcher.dart';

class IapServiceImpl implements IapService {
  IapServiceImpl();

  final InAppPurchase _iap = InAppPurchase.instance;

  final _events = StreamController<PurchaseEvent>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  SKPaymentQueueDelegateWrapper? _iosDelegate;

  bool _isAvailable = false;
  List<ProductDetails> _products = const [];
  List<String> _notFoundIds = const [];

  @override
  Stream<PurchaseEvent> get events => _events.stream;

  @override
  Future<void> init() async {
    try {
      _subscription = _iap.purchaseStream.listen(
        _onPurchaseUpdates,
        onError: (Object e) => _handleError(
          IAPError(
            source: 'purchaseStream',
            code: 'stream_error',
            message: e.toString(),
          ),
        ),
      );

      if (Platform.isIOS) {
        final iosAddition = _iap
            .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
        _iosDelegate = _PaymentQueueDelegate();
        await iosAddition.setDelegate(_iosDelegate);
      }

      _isAvailable = await _iap.isAvailable();
      _events.add(PurchaseEvent.storeAvailabilityChanged(_isAvailable));

      if (_isAvailable) await _fetchProducts();
    } catch (e) {
      _handleError(
        IAPError(source: 'init', code: 'init_failed', message: e.toString()),
      );
    }
  }

  @override
  Future<List<ProductDetails>> getProducts() async {
    if (_products.isEmpty && _isAvailable) {
      await _fetchProducts();
    }
    return _products;
  }

  Future<void> _buyProduct(String id, {
    required String userid,
    GooglePlayPurchaseDetails? oldSub,
  }) async {
    try {
      final product = _products.firstWhere(
        (p) => p.id == id,
        orElse: () => throw StateError('Unknown productId: $id'),
      );

      final param = Platform.isAndroid
          ? GooglePlayPurchaseParam(
              applicationUserName: userid,
              productDetails: product,
              changeSubscriptionParam: oldSub == null
                  ? null
                  : ChangeSubscriptionParam(
                      oldPurchaseDetails: oldSub,
                      replacementMode: ReplacementMode.withTimeProration,
                    ),
            )
          : PurchaseParam(
              applicationUserName: userid,
              productDetails: product,
            );

      await _iap.buyNonConsumable(purchaseParam: param);
    } catch (e) {
      _handleError(
        IAPError(source: 'buy', code: 'buy_failed', message: e.toString()),
      );
    }
  }

  @override
  Future<void> buProduct(String id, String userid) =>
      _buyProduct(id, userid: userid);

  @override
  Future<void> restorePurchases() async {
    try {
      await _iap.restorePurchases();
    } catch (e) {
      _handleError(
        IAPError(
          source: 'restore',
          code: 'restore_failed',
          message: e.toString(),
        ),
      );
    }
  }

  @override
  Future<void> cancelSubscription() async {
    try {
      final url = Platform.isAndroid
          ? 'https://play.google.com/store/account/subscriptions'
          : 'https://apps.apple.com/account/subscriptions';

      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      } else {
        _handleError(
          IAPError(
            source: 'cancelSubscription',
            code: 'launch_failed',
            message: 'Could not launch subscription management page.',
          ),
        );
      }
    } catch (e) {
      _handleError(
        IAPError(
          source: 'cancelSubscription',
          code: 'cancel_failed',
          message: e.toString(),
        ),
      );
    }
  }

  @override
  Future<void> dispose() async {
    try {
      if (Platform.isIOS) {
        final iosAddition = _iap
            .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
        await iosAddition.setDelegate(null);
      }
      await _subscription?.cancel();
      await _events.close();
    } catch (e) {
      _handleError(
        IAPError(
          source: 'dispose',
          code: 'dispose_failed',
          message: e.toString(),
        ),
      );
    }
  }

  // ---- Internal helpers ----
  Future<void> _fetchProducts() async {
    try {
      final resp = await _iap.queryProductDetails(ProductTypes.ids);
      _products = resp.productDetails;
      _notFoundIds = resp.notFoundIDs;

      if (resp.error != null) _handleError(resp.error!);
      _events.add(PurchaseEvent.productsUpdated(_products, _notFoundIds));
    } catch (e) {
      _handleError(
        IAPError(
          source: 'fetchProducts',
          code: 'query_failed',
          message: e.toString(),
        ),
      );
    }
  }

  Future<void> _onPurchaseUpdates(List<PurchaseDetails> list) async {
    for (final purchase in list) {
      try {
        switch (purchase.status) {
          case PurchaseStatus.pending:
            _events.add(const PurchaseEvent.purchasePending());
            break;
          case PurchaseStatus.error:
            _handleError(
              purchase.error ??
                  IAPError(
                    source: 'unknown',
                    code: 'unknown',
                    message: 'Unknown error',
                  ),
            );
            break;
          case PurchaseStatus.purchased:
            _events.add(PurchaseEvent.purchaseSucceeded(purchase));
            break;
          case PurchaseStatus.restored:
            _events.add(PurchaseEvent.purchaseRestored(purchase));
            break;
          case PurchaseStatus.canceled:
            _events.add(PurchaseEvent.purchaseCancelled(purchase));
            break;
        }

        if (purchase.pendingCompletePurchase) {
          try {
            await _iap.completePurchase(purchase);
          } catch (e) {
            _handleError(
              IAPError(
                source: 'completePurchase',
                code: 'complete_failed',
                message: e.toString(),
              ),
            );
          }
        }
      } catch (e) {
        _handleError(
          IAPError(
            source: 'onPurchaseUpdates',
            code: 'update_failed',
            message: e.toString(),
          ),
        );
      }
    }
  }

  void _handleError(IAPError error) {
    _events.add(PurchaseEvent.purchaseError(error));
  }
}

/// ---- iOS Delegate ----
class _PaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(transaction, storefront) => true;
  @override
  bool shouldShowPriceConsent() => false;
}
