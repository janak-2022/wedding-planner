import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'subscription_cubit.freezed.dart';

part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit(this.iapService, this._getSubscriptionsUseCase)
    : super(const SubscriptionState.initial());

  final IapService iapService;
  final GetSubscriptionsUseCase _getSubscriptionsUseCase;

  final subscription = ValueNotifier<Subscriptions?>(null);

  Future<void> init(BuildContext context) async {
    await getSubscriptions();
    await _initIapService(context);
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

  Future<void> _initIapService(BuildContext context) async {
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
          subscription.value = state.getSubscription(e.details);
          showPurchaseSuccessAlert(context);
          return null;
        },
        purchaseRestored: (e) {
          logger.fine("Purchase restored: ${e.details.string()}");
          subscription.value = state.getSubscription(e.details);
          return null;
        },
        purchaseCancelled: (e) {
          logger.fine("Purchase cancelled: ${e.details.string()}");
          return null;
        },
        purchaseError: (e) {
          logger.fine("Error: ${e.error}");
          //showPurchaseFailedAlert(context);
          return null;
        },
      ),
    );

    await iapService.init();
    //await iapService.restorePurchases();
  }

  void productPurchase(
    BuildContext context,
    Subscriptions data,
    String userId,
  ) async {
    if (subscription.value != null) {
      showInformationDialog(
        context,
        title: context.strings.activeSubscription,
        message: context.strings.alreadySubscribed,
      );
    } else {
      iapService.buProduct(data.product.id, userId);
    }
  }

  void restorePurchase() async {
    await iapService.restorePurchases();
  }

  void cancelSubscription(BuildContext context, Subscriptions item) async {
    final result = await showConfirmationDialog(
      context,
      title: context.strings.cancelSubscription,
      message: context.strings.cancelSubscriptionMessage,
    );

    if (result == true) {
      await iapService.cancelSubscription();
      await iapService.restorePurchases();
    }
  }

  @override
  Future<void> close() {
    iapService.dispose();
    return super.close();
  }
}
