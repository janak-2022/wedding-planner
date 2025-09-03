import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:perfect_wedding_planner/index.dart';

extension PurchaseVerificationDataExt on PurchaseVerificationData {
  String string() {
    return 'PurchaseVerificationData{localVerificationData: $localVerificationData, serverVerificationData: $serverVerificationData, source: $source}';
  }
}

extension PurchaseDetailsExt on PurchaseDetails {
  String string() {
    return 'PurchaseDetails{purchaseID: $purchaseID, productID: $productID, verificationData: ${verificationData.string()}, transactionDate: $transactionDate, status: $status, error: $error, pendingCompletePurchase: $pendingCompletePurchase}';
  }
}

abstract class IapService {
  Stream<PurchaseEvent> get events;

  Future<void> init();

  Future<List<ProductDetails>> getProducts();

  Future<void> buProduct(String id, String userId);

  Future<void> restorePurchases();

  Future<void> cancelSubscription();

  Future<void> dispose();
}
