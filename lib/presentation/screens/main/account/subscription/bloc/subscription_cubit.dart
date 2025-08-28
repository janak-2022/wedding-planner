import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit(this.iapService, this._getSubscriptionsUseCase)
    : super(const SubscriptionState.initial());

  final IapService iapService;
  final GetSubscriptionsUseCase _getSubscriptionsUseCase;

  Future<void> init() async {
    await _initIapService();
    await getSubscriptions();
  }

  Future<void> getSubscriptions() async {
    emit(SubscriptionState.loading());
    (await _getSubscriptionsUseCase()).fold(
      (error) => emit(SubscriptionState.failed(error.message)),
      (response) {
        final items = response.toList()
          ..sort((a, b) => a.price.compareTo(b.price));
        emit(SubscriptionState.success(items));
      },
    );
  }

  Future<void> _initIapService() async {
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
          logger.fine("Purchase succeeded: ${e.details.string()}");
          return null;
        },
        purchaseRestored: (e) {
          logger.fine("Purchase restored: ${e.details.string()}");
          return null;
        },
        purchaseCancelled: (e) {
          logger.fine("Purchase cancelled: ${e.details.string()}");
          return null;
        },
        purchaseError: (e) {
          logger.fine("Error: ${e.error}");
          return null;
        },
      ),
    );

    await iapService.init();
    await iapService.restorePurchases();
  }

  void onMonthlyPurchase(BuildContext context) async {
    iapService.buyMonthlySubscription();
  }

  void onYearlyPurchase(BuildContext context) async {
    iapService.buyYearlySubscription();
  }

  void onLifetimePurchase(BuildContext context) async {
    iapService.buyLifetimeSubscription();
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
