// A UI-less purchase manager for 3 products: monthly, yearly, lifetime
// Platform: Android (Play Billing) + iOS (StoreKit)

import 'dart:async';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

enum ProductTypes {
  lifetime('de_perfect_weddingplanner_lifetime');

  final String id;

  const ProductTypes(this.id);

  static Set<String> get ids => {for (final e in values) e.id};
}

// ---- Events ----
sealed class PurchaseEvent {
  const PurchaseEvent();
}

class StoreAvailabilityChanged extends PurchaseEvent {
  const StoreAvailabilityChanged(this.isAvailable);

  final bool isAvailable;

  @override
  String toString() => 'StoreAvailabilityChanged{isAvailable: $isAvailable}';
}

class ProductsUpdated extends PurchaseEvent {
  const ProductsUpdated(this.products, this.notFoundIds);

  final List<ProductDetails> products;
  final List<String> notFoundIds;

  @override
  String toString() =>
      'ProductsUpdated{products: $products, notFoundIds: $notFoundIds}';
}

class PurchasePending extends PurchaseEvent {
  const PurchasePending();
}

class PurchaseSucceeded extends PurchaseEvent {
  const PurchaseSucceeded(this.details);

  final PurchaseDetails details;

  @override
  String toString() => 'PurchaseSucceeded{details: $details}';
}

class PurchaseRestored extends PurchaseEvent {
  const PurchaseRestored(this.details);

  final PurchaseDetails details;

  @override
  String toString() => 'PurchaseRestored{details: $details}';
}

class PurchaseCancelled extends PurchaseEvent {
  const PurchaseCancelled(this.details);

  final PurchaseDetails details;

  @override
  String toString() => 'PurchaseCancelled{details: $details}';
}

class PurchaseError extends PurchaseEvent {
  const PurchaseError(this.error);

  final IAPError error;

  @override
  String toString() => 'PurchaseError{error: $error}';
}

// ---- Typedefs ----
typedef VerifyPurchase = Future<bool> Function(PurchaseDetails purchase);
typedef OnDelivery = Future<void> Function(PurchaseDetails details);
typedef OnIAPError = void Function(IAPError error);

// ---- Service ----
class IapService {
  IapService({
    required VerifyPurchase verifyPurchase,
    required OnDelivery onDelivery,
    OnIAPError? onError,
  }) : _verifyPurchase = verifyPurchase,
       _onDelivery = onDelivery,
       _onError = onError;

  final InAppPurchase _iap = InAppPurchase.instance;
  final VerifyPurchase _verifyPurchase;
  final OnDelivery _onDelivery;
  final OnIAPError? _onError;

  final _events = StreamController<PurchaseEvent>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  SKPaymentQueueDelegateWrapper? _iosDelegate;

  bool _isAvailable = false;
  List<ProductDetails> _products = const [];
  List<String> _notFoundIds = const [];

  Stream<PurchaseEvent> get events => _events.stream;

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
      _events.add(StoreAvailabilityChanged(_isAvailable));
      if (_isAvailable) await _fetchProducts();
    } catch (e) {
      _handleError(
        IAPError(
          source: 'init',
          code: 'init_failed',
          message: e.toString(),
        ),
      );
    }
  }

  Future<List<ProductDetails>> getProducts() async {
    try {
      if (_products.isEmpty && _isAvailable) await _fetchProducts();
    } catch (e) {
      _handleError(
        IAPError(
          source: 'products',
          code: 'fetch_failed',
          message: e.toString(),
        ),
      );
    }
    return _products;
  }

  Future<void> buy(
    String productId, {
    GooglePlayPurchaseDetails? oldSub,
  }) async {
    try {
      final product = _products.firstWhere(
        (p) => p.id == productId,
        orElse: () => throw StateError('Unknown productId: $productId'),
      );

      final param = Platform.isAndroid
          ? GooglePlayPurchaseParam(
              productDetails: product,
              changeSubscriptionParam: oldSub == null
                  ? null
                  : ChangeSubscriptionParam(
                      oldPurchaseDetails: oldSub,
                      replacementMode: ReplacementMode.withTimeProration,
                    ),
            )
          : PurchaseParam(productDetails: product);

      await _iap.buyNonConsumable(purchaseParam: param);
    } catch (e) {
      _handleError(
        IAPError(source: 'buy', code: 'buy_failed', message: e.toString()),
      );
    }
  }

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

  // ---- Internals ----
  Future<void> _fetchProducts() async {
    try {
      final resp = await _iap.queryProductDetails(ProductTypes.ids);
      _products = resp.productDetails;
      _notFoundIds = resp.notFoundIDs;

      if (resp.error != null) {
        _handleError(
          IAPError(
            source: resp.error!.source,
            code: resp.error!.code,
            message: resp.error!.message,
            details: resp.error!.details,
          ),
        );
      }
      _events.add(ProductsUpdated(_products, _notFoundIds));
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
            _events.add(const PurchasePending());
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
          case PurchaseStatus.restored:
            final valid = await _verifyPurchase(purchase);
            if (valid) {
              await _onDelivery(purchase);
              _events.add(
                purchase.status == PurchaseStatus.purchased
                    ? PurchaseSucceeded(purchase)
                    : PurchaseRestored(purchase),
              );
            } else {
              _handleError(
                IAPError(
                  source: 'verification',
                  code: 'verification_failed',
                  message: 'Purchase verification failed',
                ),
              );
            }
            break;

          case PurchaseStatus.canceled:
            _events.add(PurchaseCancelled(purchase));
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

  void _handleError(IAPError err) {
    _events.add(PurchaseError(err));
    _onError?.call(err);
  }
}

// ---- iOS Delegate ----
class _PaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(transaction, storefront) => true;

  @override
  bool shouldShowPriceConsent() => false;
}
