import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(const SubscriptionState.initial());

  IapService? _purchaseManager;

  void init() {
    _purchaseManager = IapService(
      verifyPurchase: (details) async {
        logger.fine("Verifying ${details.productID}");
        return await true;
      },
      onDelivery: (details) async {
        logger.fine("Delivering ${details.productID}");
        if (details.productID == ProductTypes.lifetime.id) {
          // unlock all features forever
        }
      },
      onError: (error) {
        logger.fine("Error: $error");
      },
    )..init();

    _purchaseManager?.events.listen((event) {
      logger.fine('Status: $event');
    });
  }

  void onLifetimePurchase(BuildContext context) async {
    _purchaseManager?.buy(ProductTypes.lifetime.id);
  }

  void onRestorePurchase() async {
    _purchaseManager?.restorePurchases();
  }

  @override
  Future<void> close() {
    _purchaseManager?.dispose();
    return super.close();
  }
}
