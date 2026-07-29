// import 'package:flutter/material.dart';
//
// class AmountCalculatorScreen extends StatefulWidget {
//   const AmountCalculatorScreen({super.key});
//
//   @override
//   State<AmountCalculatorScreen> createState() =>
//       _AmountCalculatorScreenState();
// }
//
// class _AmountCalculatorScreenState
//     extends State<AmountCalculatorScreen> {
//   final TextEditingController priceController =
//   TextEditingController();
//
//   final TextEditingController kgController =
//   TextEditingController();
//
//   final TextEditingController gramController =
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
//   double amount = 0;
//
//   void calculateAmount() {
//     double price =
//         double.tryParse(priceController.text) ?? 0;
//
//     double kg =
//         double.tryParse(kgController.text) ?? 0;
//
//     double gram =
//         double.tryParse(gramController.text) ?? 0;
//
//     double totalGrams =
//         (kg * 1000) + gram;
//
//     switch (selectedUnit) {
//       case "Kg":
//         amount =
//             (totalGrams / 1000) * price;
//         break;
//
//       case "250g":
//         amount =
//             (totalGrams / 250) * price;
//         break;
//
//       case "125g":
//         amount =
//             (totalGrams / 125) * price;
//         break;
//
//       case "50g":
//         amount =
//             (totalGrams / 50) * price;
//         break;
//     }
//
//     setState(() {});
//   }
//
//   @override
//   void dispose() {
//     priceController.dispose();
//     kgController.dispose();
//     gramController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:
//       const Color(0xffF4F7FC),
//
//       appBar: AppBar(
//         title: const Text("Amount Calculator"),
//         centerTitle: true,
//         backgroundColor: const Color(0xffF4F7FC),
//         foregroundColor: Colors.black,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//       ),
//
//       body: SingleChildScrollView(
//         padding:
//         const EdgeInsets.all(20),
//
//         child: Column(
//           children: [
//             Card(
//               elevation: 6,
//               shape:
//               RoundedRectangleBorder(
//                 borderRadius:
//                 BorderRadius.circular(
//                     20),
//               ),
//               child: Padding(
//                 padding:
//                 const EdgeInsets.all(
//                     20),
//                 child: Column(
//                   children: [
//                     DropdownButtonFormField<
//                         String>(
//                       value: selectedUnit,
//                       decoration:
//                       const InputDecoration(
//                         labelText:
//                         "Price Type",
//                         border:
//                         OutlineInputBorder(),
//                       ),
//                       items:
//                       units.map((unit) {
//                         return DropdownMenuItem(
//                           value: unit,
//                           child: Text(
//                             "Price per $unit",
//                           ),
//                         );
//                       }).toList(),
//                       onChanged: (value) {
//                         setState(() {
//                           selectedUnit =
//                           value!;
//                         });
//                         calculateAmount();
//                       },
//                     ),
//
//                     const SizedBox(
//                         height: 20),
//
//                     TextField(
//                       controller:
//                       priceController,
//                       keyboardType:
//                       TextInputType
//                           .number,
//                       onChanged: (_) =>
//                           calculateAmount(),
//                       decoration:
//                       InputDecoration(
//                         labelText:
//                         "Price per $selectedUnit (₹)",
//                         border:
//                         const OutlineInputBorder(),
//                       ),
//                     ),
//
//                     const SizedBox(
//                         height: 20),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: TextField(
//                             controller:
//                             kgController,
//                             keyboardType:
//                             TextInputType
//                                 .number,
//                             onChanged:
//                                 (_) =>
//                                 calculateAmount(),
//                             decoration:
//                             const InputDecoration(
//                               labelText:
//                               "Kg",
//                               border:
//                               OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(
//                             width: 10),
//
//                         Expanded(
//                           child: TextField(
//                             controller:
//                             gramController,
//                             keyboardType:
//                             TextInputType
//                                 .number,
//                             onChanged:
//                                 (_) =>
//                                 calculateAmount(),
//                             decoration:
//                             const InputDecoration(
//                               labelText:
//                               "Gram",
//                               border:
//                               OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             Container(
//               width:
//               double.infinity,
//               padding:
//               const EdgeInsets
//                   .symmetric(
//                 vertical: 30,
//               ),
//               decoration:
//               BoxDecoration(
//                 color: Colors
//                     .green.shade50,
//                 borderRadius:
//                 BorderRadius
//                     .circular(
//                     20),
//               ),
//               child: Column(
//                 children: [
//                   const Text(
//                     "Amount",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight:
//                       FontWeight
//                           .w500,
//                     ),
//                   ),
//                   const SizedBox(
//                       height: 10),
//                   Text(
//                     "₹ ${amount.toStringAsFixed(2)}",
//                     style:
//                     const TextStyle(
//                       fontSize: 38,
//                       fontWeight:
//                       FontWeight
//                           .bold,
//                       color: Colors
//                           .green,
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

class AmountCalculatorScreen extends StatefulWidget {
  const AmountCalculatorScreen({super.key});

  @override
  State<AmountCalculatorScreen> createState() => _AmountCalculatorScreenState();
}

class _AmountCalculatorScreenState extends State<AmountCalculatorScreen> {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController kgController = TextEditingController();
  final TextEditingController gramController = TextEditingController();

  String selectedUnit = "Kg";
  final List<String> units = ["Kg", "250g", "125g", "50g"];

  double amount = 0;

  void calculateAmount() {
    double price = double.tryParse(priceController.text) ?? 0;
    double kg = double.tryParse(kgController.text) ?? 0;
    double gram = double.tryParse(gramController.text) ?? 0;
    double totalGrams = (kg * 1000) + gram;

    switch (selectedUnit) {
      case "Kg":
        amount = (totalGrams / 1000) * price;
        break;
      case "250g":
        amount = (totalGrams / 250) * price;
        break;
      case "125g":
        amount = (totalGrams / 125) * price;
        break;
      case "50g":
        amount = (totalGrams / 50) * price;
        break;
    }
    setState(() {});
  }

  @override
  void dispose() {
    priceController.dispose();
    kgController.dispose();
    gramController.dispose();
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
                        "Amount Calculator",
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

                      // Result Card at top (prominent)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xffff9966), Color(0xffff5e62)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xffff5e62).withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              "Total Amount",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "₹ ${amount.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 44,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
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
                            // Price Type label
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

                            // Unit selector as chips
                            Row(
                              children: units.map((unit) {
                                final isSelected = selectedUnit == unit;
                                return Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedUnit = unit;

                                        priceController.clear();
                                        kgController.clear();
                                        gramController.clear();

                                        amount = 0;
                                      });
                                      calculateAmount();
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      margin: const EdgeInsets.only(right: 6),
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      decoration: BoxDecoration(
                                        gradient: isSelected
                                            ? const LinearGradient(
                                          colors: [Color(0xffff9966), Color(0xffff5e62)],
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

                            // Price field
                            _DarkTextField(
                              controller: priceController,
                              label: "Price per $selectedUnit",
                              suffix: "₹",
                              onChanged: (_) => calculateAmount(),
                            ),

                            const SizedBox(height: 16),

                            // Weight row
                            Row(
                              children: [
                                Expanded(
                                  child: _DarkTextField(
                                    controller: kgController,
                                    label: "Kilograms",
                                    suffix: "kg",
                                    onChanged: (_) => calculateAmount(),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _DarkTextField(
                                    controller: gramController,
                                    label: "Grams",
                                    suffix: "g",
                                    onChanged: (_) => calculateAmount(),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Info chips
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
                            Expanded(
                              child: Column(
                                children: [
                                  const Text(
                                    "Unit",
                                    style: TextStyle(
                                      color: Color(0xff64748b),
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    selectedUnit,
                                    style: const TextStyle(
                                      color: Color(0xff4facfe),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              width: 1,
                              height: 40,
                              color: const Color(0xff334155),
                            ),

                            Expanded(
                              child: Column(
                                children: [
                                  const Text(
                                    "Price",
                                    style: TextStyle(
                                      color: Color(0xff64748b),
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    priceController.text.isEmpty
                                        ? "₹0"
                                        : "₹${priceController.text}",
                                    style: const TextStyle(
                                      color: Color(0xffff9966),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              width: 1,
                              height: 40,
                              color: const Color(0xff334155),
                            ),

                            Expanded(
                              child: Column(
                                children: [
                                  const Text(
                                    "Weight",
                                    style: TextStyle(
                                      color: Color(0xff64748b),
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    gramController.text.isEmpty ||
                                        gramController.text == "0"
                                        ? "${kgController.text.isEmpty ? '0' : kgController.text} Kg"
                                        : "${kgController.text.isEmpty ? '0' : kgController.text} Kg "
                                        "${gramController.text} g",
                                    style: const TextStyle(
                                      color: Color(0xff56ab2f),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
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
          borderSide: const BorderSide(color: Color(0xffff9966), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final LinearGradient gradient;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}