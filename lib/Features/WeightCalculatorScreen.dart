// import 'package:flutter/material.dart';
//
// class WeightCalculatorScreen extends StatefulWidget {
//   const WeightCalculatorScreen({super.key});
//
//   @override
//   State<WeightCalculatorScreen> createState() =>
//       _WeightCalculatorScreenState();
// }
//
// class _WeightCalculatorScreenState
//     extends State<WeightCalculatorScreen> {
//   final TextEditingController priceController =
//   TextEditingController();
//
//   final TextEditingController amountController =
//   TextEditingController();
//
//   String selectedUnit = "Kg";
//
//   final List<String> units = [
//     "Kg",
//     "250g",
//     "125g",
//     "50g",
//   ];
//
//   String resultText = "0 g";
//
//   void calculateWeight() {
//     double price =
//         double.tryParse(priceController.text) ?? 0;
//
//     double amount =
//         double.tryParse(amountController.text) ?? 0;
//
//     if (price <= 0 || amount <= 0) {
//       setState(() {
//         resultText = "0 g";
//       });
//       return;
//     }
//
//     double totalGrams = 0;
//
//     switch (selectedUnit) {
//       case "Kg":
//         double kg = amount / price;
//         totalGrams = kg * 1000;
//         break;
//
//       case "250g":
//         double qty = amount / price;
//         totalGrams = qty * 250;
//         break;
//
//       case "125g":
//         double qty = amount / price;
//         totalGrams = qty * 125;
//         break;
//
//       case "50g":
//         double qty = amount / price;
//         totalGrams = qty * 50;
//         break;
//     }
//
//     if (totalGrams < 1000) {
//       resultText =
//       "${totalGrams.toStringAsFixed(0)} g";
//     } else {
//       int kg = totalGrams ~/ 1000;
//       int gm = totalGrams.toInt() % 1000;
//
//       if (gm == 0) {
//         resultText = "$kg Kg";
//       } else {
//         resultText = "$kg Kg $gm g";
//       }
//     }
//
//     setState(() {});
//   }
//
//   @override
//   void dispose() {
//     priceController.dispose();
//     amountController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF4F7FC),
//       appBar: AppBar(
//         title: const Text("Weight Calculator"),
//         centerTitle: true,
//         backgroundColor: const Color(0xffF4F7FC),
//         foregroundColor: Colors.black,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                 borderRadius:
//                 BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding:
//                 const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     DropdownButtonFormField<String>(
//                       value: selectedUnit,
//                       decoration:
//                       const InputDecoration(
//                         labelText:
//                         "Price Type",
//                         border:
//                         OutlineInputBorder(),
//                       ),
//                       items: units.map((unit) {
//                         return DropdownMenuItem(
//                           value: unit,
//                           child: Text(
//                               "Price per $unit"),
//                         );
//                       }).toList(),
//                       onChanged: (value) {
//                         selectedUnit = value!;
//                         calculateWeight();
//                       },
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     TextField(
//                       controller:
//                       priceController,
//                       keyboardType:
//                       TextInputType.number,
//                       onChanged: (_) =>
//                           calculateWeight(),
//                       decoration:
//                       InputDecoration(
//                         labelText:
//                         "Price per $selectedUnit (₹)",
//                         border:
//                         const OutlineInputBorder(),
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     TextField(
//                       controller:
//                       amountController,
//                       keyboardType:
//                       TextInputType.number,
//                       onChanged: (_) =>
//                           calculateWeight(),
//                       decoration:
//                       const InputDecoration(
//                         labelText:
//                         "Purchase Amount (₹)",
//                         border:
//                         OutlineInputBorder(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             Container(
//               width: double.infinity,
//               padding:
//               const EdgeInsets.symmetric(
//                 vertical: 30,
//               ),
//               decoration: BoxDecoration(
//                 color: Colors.green.shade50,
//                 borderRadius:
//                 BorderRadius.circular(20),
//               ),
//               child: Column(
//                 children: [
//                   const Text(
//                     "Weight",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight:
//                       FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     resultText,
//                     style:
//                     const TextStyle(
//                       fontSize: 38,
//                       fontWeight:
//                       FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

class WeightCalculatorScreen extends StatefulWidget {
  const WeightCalculatorScreen({super.key});

  @override
  State<WeightCalculatorScreen> createState() => _WeightCalculatorScreenState();
}

class _WeightCalculatorScreenState extends State<WeightCalculatorScreen> {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  String selectedUnit = "Kg";
  final List<String> units = ["Kg", "250g", "125g", "50g"];

  String resultKg = "0";
  String resultGram = "";

  void calculateWeight() {
    double price = double.tryParse(priceController.text) ?? 0;
    double amount = double.tryParse(amountController.text) ?? 0;

    if (price <= 0 || amount <= 0) {
      setState(() {
        resultKg = "0";
        resultGram = "";
      });
      return;
    }

    double totalGrams = 0;
    switch (selectedUnit) {
      case "Kg":
        totalGrams = (amount / price) * 1000;
        break;
      case "250g":
        totalGrams = (amount / price) * 250;
        break;
      case "125g":
        totalGrams = (amount / price) * 125;
        break;
      case "50g":
        totalGrams = (amount / price) * 50;
        break;
    }

    if (totalGrams < 1000) {
      resultKg = "${totalGrams.toStringAsFixed(0)}";
      resultGram = "g";
    } else {
      int kg = totalGrams ~/ 1000;
      int gm = totalGrams.toInt() % 1000;
      resultKg = "$kg";
      resultGram = gm == 0 ? "Kg" : "Kg  $gm g";
    }

    setState(() {});
  }

  @override
  void dispose() {
    priceController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff0f172a), Color(0xff1e293b)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        "Weight Calculator",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),

                      // Result Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xff4facfe), Color(0xff00f2fe)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xff4facfe).withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              "You Get",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  resultKg,
                                  style: const TextStyle(
                                    fontSize: 44,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),

                                const SizedBox(width: 20),

                                Text(
                                  resultGram,
                                  style: const TextStyle(
                                    fontSize: 44,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Input Card
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xff1e293b),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xff334155), width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Price Type",
                              style: TextStyle(
                                color: Color(0xff94a3b8),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 8),

                            // Unit selector chips
                            Row(
                              children: units.map((unit) {
                                final isSelected = selectedUnit == unit;
                                return Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedUnit = unit;

                                        priceController.clear();
                                        amountController.clear();

                                        resultKg = "0";
                                        resultGram = "";
                                      });
                                      calculateWeight();
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      margin: const EdgeInsets.only(right: 6),
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      decoration: BoxDecoration(
                                        gradient: isSelected
                                            ? const LinearGradient(
                                          colors: [Color(0xff4facfe), Color(0xff00f2fe)],
                                        )
                                            : null,
                                        color: isSelected ? null : const Color(0xff0f172a),
                                        borderRadius: BorderRadius.circular(12),
                                        border: isSelected
                                            ? null
                                            : Border.all(color: const Color(0xff334155)),
                                      ),
                                      child: Text(
                                        unit,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: isSelected ? Colors.white : const Color(0xff64748b),
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),

                            const SizedBox(height: 20),

                            _DarkTextField(
                              controller: priceController,
                              label: "Price per $selectedUnit",
                              suffix: "₹",
                              onChanged: (_) => calculateWeight(),
                            ),

                            const SizedBox(height: 16),

                            _DarkTextField(
                              controller: amountController,
                              label: "Purchase Amount",
                              suffix: "₹",
                              onChanged: (_) => calculateWeight(),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Quick reference row
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xff1e293b),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xff334155),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _StatItem(
                              label: "Unit",
                              value: selectedUnit,
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xff4facfe),
                                  Color(0xff00f2fe),
                                ],
                              ),
                            ),

                            Container(
                              width: 1,
                              height: 40,
                              color: const Color(0xff334155),
                            ),

                            _StatItem(
                              label: "Price",
                              value: priceController.text.isEmpty
                                  ? "₹0"
                                  : "₹${priceController.text}",
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xffff9966),
                                  Color(0xffff5e62),
                                ],
                              ),
                            ),

                            Container(
                              width: 1,
                              height: 40,
                              color: const Color(0xff334155),
                            ),

                            _StatItem(
                              label: "Budget",
                              value: amountController.text.isEmpty
                                  ? "₹0"
                                  : "₹${amountController.text}",
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xff56ab2f),
                                  Color(0xffa8e063),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DarkTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String suffix;
  final ValueChanged<String> onChanged;

  const _DarkTextField({
    required this.controller,
    required this.label,
    required this.suffix,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      onChanged: onChanged,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xff64748b), fontSize: 14),
        suffixText: suffix,
        suffixStyle: const TextStyle(color: Color(0xff94a3b8), fontWeight: FontWeight.bold),
        filled: true,
        fillColor: const Color(0xff0f172a),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xff334155)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xff334155)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xff4facfe), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final LinearGradient gradient;

  const _StatItem({
    required this.label,
    required this.value,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xff64748b),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        ShaderMask(
          shaderCallback: (bounds) => gradient.createShader(bounds),
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}