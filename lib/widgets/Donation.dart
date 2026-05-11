import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

import '../key_constants/key_constants.dart';

class SupportBottomSheet extends StatefulWidget {
  final Function(double) onDonate;

  const SupportBottomSheet({super.key, required this.onDonate});

  @override
  State<SupportBottomSheet> createState() => _SupportBottomSheetState();
}

class _SupportBottomSheetState extends State<SupportBottomSheet> {
  double? selectedAmount;
  TextEditingController customAmountController = TextEditingController();
  Map<String, dynamic>? paymentIntent;
  @override
  void dispose() {
    customAmountController.dispose();
    super.dispose();
  }

  void _makeDonation() {
    double? amount = selectedAmount;

    if (amount == null && customAmountController.text.isNotEmpty) {
      amount = double.tryParse(customAmountController.text);
    }

    if (amount != null && amount > 0) {
      widget.onDonate(amount);
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter or select a valid amount")),
      );
    }
  }

  Widget _amountButton(double amount, String label) {
    bool isSelected = selectedAmount == amount;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAmount = amount;
          customAmountController.clear();
        });
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.97,
        height: 70,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(
              color: isSelected ? Colors.blue : Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("\$$amount", style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black)),
            SizedBox(height: 4),
            Text(label, style: TextStyle(
                fontSize: 12, color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Container(
  //     padding: EdgeInsets.all(20),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         Container(
  //           width: 40,
  //           height: 4,
  //           decoration: BoxDecoration(
  //             color: Colors.grey.shade400,
  //             borderRadius: BorderRadius.circular(2),
  //           ),
  //         ),
  //         SizedBox(height: 16),
  //         Text("Support the Creator",
  //             style: TextStyle(
  //                 fontSize: 18, fontWeight: FontWeight.bold)),
  //         SizedBox(height: 8),
  //         Text(
  //           "Together, We Can Make a Difference",
  //           style: TextStyle(
  //               fontSize: 14,
  //               fontWeight: FontWeight.bold,
  //               color: Colors.black),
  //         ),
  //         SizedBox(height: 4),
  //         Text(
  //           "Your support fuels our passion to help others, spread positivity, and create a better tomorrow.",
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
  //         ),
  //         SizedBox(height: 20),
  //         Align(
  //           alignment: Alignment.centerLeft,
  //           child: Text(
  //             "How much do you want to support?",
  //             style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         SizedBox(height: 12),
  //         Column(
  //           children: [
  //             _amountButton(10, "A small step, a big impact"),
  //             SizedBox(height: 8),
  //             _amountButton(50, "Empower change"),
  //             SizedBox(height: 8),
  //             _amountButton(100, "Champion our mission"),
  //           ],
  //         ),
  //         SizedBox(height: 12),
  //         Text("or", style: TextStyle(fontSize: 12, color: Colors.grey)),
  //         SizedBox(height: 8),
  //         TextField(
  //           controller: customAmountController,
  //           keyboardType: TextInputType.number,
  //           decoration: InputDecoration(
  //             hintText: "Enter price manually",
  //             border: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(12),
  //               borderSide: BorderSide(color: Colors.grey.shade300),
  //             ),
  //             contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  //           ),
  //           onTap: () {
  //             setState(() {
  //               selectedAmount = null;
  //             });
  //           },
  //         ),
  //         SizedBox(height: 20),
  //         ElevatedButton(
  //
  //           // onPressed: _makeDonation,
  //           onPressed: makePayment,
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: Color(0xff6a6af6),
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             minimumSize: Size(double.infinity, 48),
  //
  //           ),
  //           child: Text("Make Donation" , style: TextStyle(color: Colors.white),),
  //         ),
  //         SizedBox(height: 8),
  //         TextButton(
  //           onPressed: () => Navigator.of(context).pop(),
  //           child: Text("Cancel", style: TextStyle(color: Colors.black)),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView( // Add SingleChildScrollView here
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text("Support the Creator",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "Together, We Can Make a Difference",
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            const SizedBox(height: 4),
            Text(
              "Your support fuels our passion to help others, spread positivity, and create a better tomorrow.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "How much do you want to support?",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                _amountButton(10, "A small step, a big impact"),
                const SizedBox(height: 8),
                _amountButton(50, "Empower change"),
                const SizedBox(height: 8),
                _amountButton(100, "Champion our mission"),
              ],
            ),
            const SizedBox(height: 12),
            const Text("or", style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 8),
            TextField(
              controller: customAmountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Enter price manually",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onTap: () {
                setState(() {
                  selectedAmount = null;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: makePayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff6a6af6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Make Donation" , style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> makePayment() async{
    try{
      paymentIntent = await createPaymentIntent('1000','PKR');
      await Stripe.instance.initPaymentSheet(paymentSheetParameters: SetupPaymentSheetParameters(
          customFlow: true,
          merchantDisplayName: 'Usman Khalid',
          paymentIntentClientSecret: paymentIntent!['client_secret'],
          googlePay: const PaymentSheetGooglePay(
            merchantCountryCode: 'PK',
            currencyCode: 'PKR',

            testEnv: true,
          )
      ));
      await displayPaymentSheet();
    }catch(e){
      print(e.toString());
    }
  }

  createPaymentIntent(String amount, String currency) async{
    try{
      Map<String, dynamic> body = {
        'currency' : currency,
        'amount': ((int.parse(amount)) * 100).toString(),
        'payment_method_types[]' : 'card',
      };
      var response = await http.post(
          Uri.parse('https://api.stripe.com/v1/payment_intents'),
          body: body,
          headers: {
            'Authorization': 'Bearer ${secret_key}',
            'Content-Type': 'application/x-www-form-urlencoded'
          });

      return jsonDecode(response.body);

    }catch(e){
      print(e.toString());
    }
  }

  displayPaymentSheet() async {
    try{
      await Stripe.instance.presentPaymentSheet().then((value) async{
        await Stripe.instance.confirmPaymentSheetPayment();
      });
      paymentIntent = null;

    } on StripeException catch(e){
      print(e.toString());
    }

    catch(e){
      print(e.toString());
    }
  }





}

