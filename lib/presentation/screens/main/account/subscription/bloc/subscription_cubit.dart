import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit(this.iapService) : super(const SubscriptionState.initial());

  final IapService iapService;

  void init() {
    logger.fine('SubscriptionCubit init');
    iapService.events.listen(
      (event) => event.map(
        storeAvailabilityChanged: (e) {
          logger.fine("Store availability: ${e.isAvailable}");
          return null;
        },
        productsUpdated: (e) {
          logger.fine("Products: ${e.products}, notFound: ${e.notFoundIds}");
          return null;
        },
        purchasePending: (_) {
          logger.fine("Purchase pending...");
          return null;
        },
        purchaseSucceeded: (e) {
          logger.fine("Purchase succeeded: ${e.details}");
          return null;
        },
        purchaseRestored: (e) {
          logger.fine("Purchase restored: ${e.details}");
          return null;
        },
        purchaseCancelled: (e) {
          logger.fine("Purchase cancelled: ${e.details}");
          return null;
        },
        purchaseError: (e) {
          logger.fine("Error: ${e.error}");
          return null;
        },
      ),
    );
  }

  void onLifetimePurchase(BuildContext context) async {
    iapService.buy(ProductTypes.lifetime.id);
  }

  void onRestorePurchase() async {
    iapService.restorePurchases();
  }

  @override
  Future<void> close() {
    iapService.dispose();
    return super.close();
  }
}
