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

/// ---- IAP Service Interface ----
abstract class IapService {
  /// Stream of purchase events
  Stream<PurchaseEvent> get events;

  /// Initialize the IAP service
  Future<void> init();

  /// Fetch available products
  Future<List<ProductDetails>> getProducts();

  /// Purchase monthly subscription
  Future<void> buyMonthlySubscription();

  /// Purchase yearly subscription
  Future<void> buyYearlySubscription();

  /// Purchase lifetime subscription
  Future<void> buyLifetimeSubscription();

  /// Restore previous purchases
  Future<void> restorePurchases();

  /// Dispose resources
  Future<void> dispose();
}
