import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EmiCalculatorApp());
}

class EmiCalculatorApp extends StatefulWidget {
  const EmiCalculatorApp({super.key});

  @override
  State<EmiCalculatorApp> createState() => _EmiCalculatorAppState();
}

class _EmiCalculatorAppState extends State<EmiCalculatorApp> {
  final _formKey = GlobalKey<FormState>();
  final _loanAmountController = TextEditingController();
  final _interestRateController = TextEditingController();
  final _tenureController = TextEditingController();

  String _emiResult = "";
  String _totalInterest = "";
  String _loanAmount = "";

  void _calculateEmi() {
    if (_formKey.currentState!.validate()) {
      double principal = double.parse(_loanAmountController.text);
      double annualRate = double.parse(_interestRateController.text);
      int tenure = int.parse(_tenureController.text);

      double monthlyRate = annualRate / 12 / 100;
      int n = tenure;

      double emi = 0;
      if (monthlyRate == 0) {
        emi = principal / n;
      } else {
        emi = principal *
            monthlyRate *
            (pow(1 + monthlyRate, n)) /
            (pow(1 + monthlyRate, n) - 1);
      }
      double totalPayment = emi * n;
      double totalInterest = totalPayment - principal;

      setState(() {
        _loanAmount = "Loan Amount: ₹${principal.toStringAsFixed(2)}";
        _emiResult = "EMI: ₹${emi.toStringAsFixed(2)}";
        _totalInterest = "Total Interest: ₹${totalInterest.toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EMI Calculator',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('EMI Calculator'),
          backgroundColor: const Color.fromARGB(137, 250, 127, 127),
        ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _loanAmountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Loan Amount",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the loan amount";
                    }
                    double? val = double.tryParse(value);
                    if (val == null || val <= 0) {
                      return "Loan amount must be a positive number";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _interestRateController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Annual Interest Rate (%)",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the interest rate";
                    }
                    double? val = double.tryParse(value);
                    if (val == null || val <= 0) {
                      return "Interest rate must be a positive number";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _tenureController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Loan Tenure (months)",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the loan tenure";
                    }
                    int? val = int.tryParse(value);
                    if (val == null || val <= 0) {
                      return "Loan tenure must be a positive integer";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _calculateEmi,
                  child: const Text('Calculate EMI'),
                ),
                const SizedBox(height: 20),
                if (_loanAmount.isNotEmpty)
                  Text(
                    _loanAmount,
                    style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                if (_emiResult.isNotEmpty)
                  Text(
                    _emiResult,
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                if (_totalInterest.isNotEmpty)
                  Text(
                    _totalInterest,
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}