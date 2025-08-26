import 'package:ecommerce_app/features/checkout/widgets/address_card.dart';
import 'package:ecommerce_app/features/checkout/widgets/checkout_bottom_bar.dart';
import 'package:ecommerce_app/features/checkout/widgets/order_summary_card.dart';
import 'package:ecommerce_app/features/checkout/widgets/payment_method_card.dart';
import 'package:ecommerce_app/features/order_confirmation/screens/order_confirmations_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_textstyles.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          "Checkout",
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(context, 'Shipping Address'),
            const SizedBox(height: 16),
            AddressCard(),
            const SizedBox(height: 24,),
            _buildSectionTitle(context, 'Payment Method'),
            const SizedBox(height: 16),
            PaymentMethodCard(),
            const SizedBox(height: 24,),
            _buildSectionTitle(context, 'Order Summary'),
            const SizedBox(height: 16),
            OrderSummaryCard(),

          ],
        ),
      ),
      bottomNavigationBar: CheckoutBottomBar(
        totalAmount: 18148,
        onPlaceOrder:(){
          final orderNumber = 'ORD${DateTime.now().microsecondsSinceEpoch.toString().substring(7)}';
          Get.to(()=> OrderConfirmationsScreen(
            orderNumbers: orderNumber,
            totalAmount: 18148,
          ));
        } ,
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: AppTextStyle.withColor(
        AppTextStyle.h3,
        Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}
