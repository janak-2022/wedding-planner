import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

part 'purchase_event.freezed.dart';

@freezed
class PurchaseEvent with _$PurchaseEvent {
  const factory PurchaseEvent.storeAvailabilityChanged(bool isAvailable) =
      StoreAvailabilityChanged;

  const factory PurchaseEvent.productsUpdated(
    List<ProductDetails> products,
    List<String> notFoundIds,
  ) = ProductsUpdated;

  const factory PurchaseEvent.purchasePending() = PurchasePending;

  const factory PurchaseEvent.purchaseSucceeded(PurchaseDetails details) =
      PurchaseSucceeded;

  const factory PurchaseEvent.purchaseRestored(PurchaseDetails details) =
      PurchaseRestored;

  const factory PurchaseEvent.purchaseCancelled(PurchaseDetails details) =
      PurchaseCancelled;

  const factory PurchaseEvent.purchaseError(IAPError error) = PurchaseError;
}
