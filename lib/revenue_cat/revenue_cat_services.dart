import 'dart:developer';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseApi {
  final revenueCatAndroidApiKey = "your-android-key";
  final revenueCatiOSApiKey = "your-ios-key";

  Future<void> initPlatformState() async {
    await Purchases.setLogLevel(LogLevel.debug);
    PurchasesConfiguration? configuration;
    if (Platform.isAndroid) {
      configuration = PurchasesConfiguration(revenueCatAndroidApiKey)
        ..appUserID = "merolagani-test";
    } else if (Platform.isIOS) {
      configuration = PurchasesConfiguration(revenueCatiOSApiKey)
        ..appUserID = "merolagani-test-ios";
    }
    await Purchases.configure(configuration!);
  }

  static Future<List<StoreProduct>> fetchOffers() async {
    // Fetch offers from RevenueCat
    try {
      final products = await Purchases.getProducts(
        [
          "com.merolagani.portfolio",
          "1month",
        ],
        productCategory: ProductCategory.subscription,
      );
      final subscription = await Purchases.getProducts(
        [
          "test.merolagani.aichart",
          "com.merolagani.da",
        ],
        productCategory: ProductCategory.nonSubscription,
      );
      final current = [...products, ...subscription];
      return current.isNotEmpty ? [...current] : [];
    } on PlatformException catch (e) {
      log("Offer error ${e.details}");
      return [];
    }
  }

  purchaseProduct(StoreProduct storeProduct) async {
    try {
      final purchase = await Purchases.purchaseStoreProduct(storeProduct);
      log(purchase.toString());
    } on PlatformException catch (e) {
      log(e.message.toString());
    }
  }
}
