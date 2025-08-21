import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(const SubscriptionState.initial());

  PurchaseManager? _purchaseManager;

  void init() {
    _purchaseManager = PurchaseManager(
      verifyPurchase: (details) async {
        logger.fine("Verifying ${details.productID}");
        return await true;
      },
      onDelivery: (details) async {
        logger.fine("Delivering ${details.productID}");
        // Example:
        // if (details.productID == PurchaseTypes.lifetime.productId) {
        //   // unlock all features forever
        // } else if (details.productID == PurchaseTypes.monthly.productId) {
        //   // unlock monthly subscription
        // } else if (details.productID == PurchaseTypes.yearly.productId) {
        //   // unlock yearly subscription
        // }
      },
      onError: (error) {
        logger.fine("Purchase error: ${error.message}");
      },
    )..init();

    _purchaseManager?.events.listen((event) {
      logger.fine('Status: $event');
    });
  }

  Future<void> onLifetimePurchase(BuildContext context) async {
    _purchaseManager?.buy(PurchaseTypes.lifetime.productId);
  }
}
