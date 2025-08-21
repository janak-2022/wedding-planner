// purchase_manager.dart
// A UI-less purchase manager for 3 products: monthly, yearly, lifetime
// Platform: Android (Play Billing) + iOS (StoreKit)

import 'dart:async';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

enum PurchaseTypes {
  // monthly('monthly'),
  // yearly('yearly'),
  lifetime('de_perfect_weddingplanner_lifetime');

  final String productId;

  const PurchaseTypes(this.productId);

  static Set<String> productIds = PurchaseTypes.values
      .map((e) => e.productId)
      .toList().toSet();
}

sealed class PurchaseEvent {
  const PurchaseEvent();
}

class StoreAvailabilityChanged extends PurchaseEvent {
  final bool isAvailable;

  const StoreAvailabilityChanged(this.isAvailable);
}

class ProductsUpdated extends PurchaseEvent {
  final List<ProductDetails> products;
  final List<String> notFoundIds;

  const ProductsUpdated(this.products, this.notFoundIds);
}

class PurchasePending extends PurchaseEvent {
  const PurchasePending();
}

class PurchaseSucceeded extends PurchaseEvent {
  final PurchaseDetails details;

  const PurchaseSucceeded(this.details);
}

class PurchaseRestored extends PurchaseEvent {
  final PurchaseDetails details;

  const PurchaseRestored(this.details);
}

class PurchaseError extends PurchaseEvent {
  final IAPError error;

  const PurchaseError(this.error);
}

class PurchasesCompleted extends PurchaseEvent {
  const PurchasesCompleted();
}

typedef VerifyPurchase = Future<bool> Function(PurchaseDetails purchase);
typedef OnDelivery = Future<void> Function(PurchaseDetails details);
typedef OnIAPError = void Function(IAPError error);

class PurchaseManager {
  PurchaseManager({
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

  StreamSubscription<List<PurchaseDetails>>? _subscription;

  final _events = StreamController<PurchaseEvent>.broadcast();

  Stream<PurchaseEvent> get events => _events.stream;

  bool _isAvailable = false;
  List<ProductDetails> _products = const [];
  List<String> _notFoundIds = const [];

  SKPaymentQueueDelegateWrapper? _iosDelegate;

  Future<void> init() async {
    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdates,
      onError: (Object e) {
        final err = IAPError(
          source: 'purchaseStream',
          code: 'stream_error',
          message: e.toString(),
        );
        _events.add(PurchaseError(err));
        _onError?.call(err);
      },
    );

    if (Platform.isIOS) {
      final add = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      _iosDelegate = _ExamplePaymentQueueDelegate();
      await add.setDelegate(_iosDelegate);
    }

    _isAvailable = await _iap.isAvailable();
    _events.add(StoreAvailabilityChanged(_isAvailable));
    if (!_isAvailable) return;

    final resp = await _iap.queryProductDetails(PurchaseTypes.productIds);

    _products = resp.productDetails;
    _notFoundIds = resp.notFoundIDs;

    if (resp.error != null) {
      final err = resp.error!;
      final iapErr = IAPError(
        source: err.source,
        code: err.code,
        message: err.message,
        details: err.details,
      );
      _events.add(PurchaseError(iapErr));
      _onError?.call(iapErr);
    }

    _events.add(ProductsUpdated(_products, _notFoundIds));
  }

  Future<List<ProductDetails>> getProducts() async {
    if (_products.isNotEmpty || !_isAvailable) return _products;
    final resp = await _iap.queryProductDetails(PurchaseTypes.productIds);
    _products = resp.productDetails;
    _notFoundIds = resp.notFoundIDs;
    _events.add(ProductsUpdated(_products, _notFoundIds));
    return _products;
  }

  Future<void> buy(
    String productId, {
    GooglePlayPurchaseDetails? oldSub,
  }) async {
    final product = _products.firstWhere(
      (p) => p.id == productId,
      orElse: () => throw StateError('Unknown productId: $productId'),
    );

    late PurchaseParam param;
    if (Platform.isAndroid) {
      param = GooglePlayPurchaseParam(
        productDetails: product,
        changeSubscriptionParam: oldSub == null
            ? null
            : ChangeSubscriptionParam(
                oldPurchaseDetails: oldSub,
                replacementMode: ReplacementMode.withTimeProration,
              ),
      );
    } else {
      param = PurchaseParam(productDetails: product);
    }

    await _iap.buyNonConsumable(purchaseParam: param);
  }

  Future<void> restorePurchases() async {
    await _iap.restorePurchases();
  }

  Future<void> dispose() async {
    if (Platform.isIOS) {
      final add = _iap
          .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await add.setDelegate(null);
    }
    await _subscription?.cancel();
    await _events.close();
  }

  Future<void> _onPurchaseUpdates(List<PurchaseDetails> list) async {
    for (final purchase in list) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          _events.add(const PurchasePending());
          break;
        case PurchaseStatus.error:
          final err =
              purchase.error ??
              IAPError(
                source: 'unknown',
                code: 'unknown',
                message: 'Unknown purchase error',
              );
          _events.add(PurchaseError(err));
          _onError?.call(err);
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          final valid = await _verifyPurchase(purchase);
          if (valid) {
            await _onDelivery(purchase);
            if (purchase.status == PurchaseStatus.purchased) {
              _events.add(PurchaseSucceeded(purchase));
            } else {
              _events.add(PurchaseRestored(purchase));
            }
          } else {
            final err = IAPError(
              source: 'verification',
              code: 'verification_failed',
              message: 'Purchase verification failed',
            );
            _events.add(PurchaseError(err));
            _onError?.call(err);
          }
          break;
        case PurchaseStatus.canceled:
          _events.add(const PurchasesCompleted());
          break;
      }

      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }
    }
  }
}

class _ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(transaction, storefront) => true;

  @override
  bool shouldShowPriceConsent() => false;
}
