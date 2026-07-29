import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';


class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  List<Map<String, String>> history = [];
  late final TextEditingController _expressionController;
  String result = "0";

  final List<String> buttons = [
    "AC", "⌫", "+/-", "/",
    "7",  "8",  "9",  "*",
    "4",  "5",  "6",  "-",
    "1",  "2",  "3",  "+",
    "%",  "0",  ".",  "=",
  ];

  @override
  void initState() {
    super.initState();
    _expressionController = TextEditingController();
    loadHistory();
  }

  @override
  void dispose() {
    _expressionController.dispose();
    super.dispose();
  }

  Future<void> saveHistory() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'calculator_history',
      jsonEncode(history),
    );
  }

  Future<void> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();

    String? data =
    prefs.getString('calculator_history');

    if (data != null) {
      List decoded = jsonDecode(data);

      history = decoded
          .map<Map<String, String>>(
            (e) => Map<String, String>.from(e),
      )
          .toList();

      setState(() {});
    }
  }

  void calculateLiveResult() {
    final exprText = _expressionController.text;
    if (exprText.isEmpty ||
        exprText == "0") {
      setState(() {
        result = "0";
      });
      return;
    }

    try {
      Parser p = Parser();
      Expression exp = p.parse(exprText);
      ContextModel cm = ContextModel();

      double eval = exp.evaluate(
        EvaluationType.REAL,
        cm,
      );

      if (eval.isNaN || eval.isInfinite) {
        result = "Error";
        setState(() {});
        return;
      }

      result = eval % 1 == 0
          ? eval.toInt().toString()
          : eval
          .toStringAsFixed(6)
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');

      setState(() {});
    } catch (_) {
      // Keep previous result
    }
  }

  void onButtonClick(String value) {
    final textStr = _expressionController.text;
    final selection = _expressionController.selection;
    int start = selection.start;
    int end = selection.end;

    // Normalize selection boundaries
    if (start < 0 || end < 0) {
      start = textStr.length;
      end = textStr.length;
    }

    if (value == "AC") {
      _expressionController.clear();
      result = "0";
    } else if (value == "⌫") {
      if (start != end) {
        final newText = textStr.replaceRange(start, end, "");
        _expressionController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: start),
        );
      } else if (start > 0) {
        final newText = textStr.replaceRange(start - 1, start, "");
        _expressionController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: start - 1),
        );
      }
      calculateLiveResult();
    } else if (value == "+/-") {
      if (textStr.isNotEmpty) {
        if (textStr.startsWith("-")) {
          _expressionController.value = TextEditingValue(
            text: textStr.substring(1),
            selection: TextSelection.collapsed(offset: (start > 0) ? start - 1 : 0),
          );
        } else {
          _expressionController.value = TextEditingValue(
            text: "-$textStr",
            selection: TextSelection.collapsed(offset: start + 1),
          );
        }
      }
    } else if (value == "=") {
      if (textStr.isEmpty) return;

      try {
        Parser p = Parser();
        Expression exp = p.parse(textStr);
        ContextModel cm = ContextModel();

        double eval =
        exp.evaluate(EvaluationType.REAL, cm);

        if (eval.isNaN || eval.isInfinite) {
          setState(() {
            result = "Error";
            _expressionController.clear();
          });
          return;
        }

        String finalResult = eval % 1 == 0
            ? eval.toInt().toString()
            : eval
            .toStringAsFixed(6)
            .replaceAll(RegExp(r'0+$'), '')
            .replaceAll(RegExp(r'\.$'), '');

        history.insert(0, {
          "expression": textStr,
          "result": finalResult,
        });

        saveHistory();

        setState(() {
          result = finalResult;
          _expressionController.clear();
        });
      } catch (_) {
        setState(() {
          result = "Error";
          _expressionController.clear();
        });
      }
    } else {
      final List<String> operators = ["+", "-", "*", "/", "%"];

      if (operators.contains(value)) {
        if (textStr.isEmpty) {
          final firstOperand = (result == "Error" || result.isEmpty) ? "0" : result;
          final insertStr = firstOperand + value;
          _expressionController.value = TextEditingValue(
            text: insertStr,
            selection: TextSelection.collapsed(offset: insertStr.length),
          );
        } else {
          if (start > 0) {
            final charBefore = textStr.substring(start - 1, start);
            if (operators.contains(charBefore)) {
              final newText = textStr.replaceRange(start - 1, start, value);
              _expressionController.value = TextEditingValue(
                text: newText,
                selection: TextSelection.collapsed(offset: start),
              );
            } else {
              final newText = textStr.replaceRange(start, end, value);
              _expressionController.value = TextEditingValue(
                text: newText,
                selection: TextSelection.collapsed(offset: start + value.length),
              );
            }
          } else {
            final newText = textStr.replaceRange(start, end, value);
            _expressionController.value = TextEditingValue(
              text: newText,
              selection: TextSelection.collapsed(offset: start + value.length),
            );
          }
        }
      } else {
        final newText = textStr.replaceRange(start, end, value);
        _expressionController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: start + value.length),
        );
      }
      calculateLiveResult();
    }
    setState(() {});
  }

  // Button style config
  _ButtonStyle _getStyle(String text) {
    if (text == "=") {
      return _ButtonStyle(
        gradient: const LinearGradient(
          colors: [Color(0xff56ab2f), Color(0xffa8e063)],
        ),
        textColor: Colors.white,
        isSpecial: true,
      );
    }
    if (["+", "-", "*", "/"].contains(text)) {
      return _ButtonStyle(
        gradient: const LinearGradient(
          colors: [Color(0xff4facfe), Color(0xff00f2fe)],
        ),
        textColor: Colors.white,
        isSpecial: true,
      );
    }
    if (["AC", "⌫", "+/-"].contains(text)) {
      return _ButtonStyle(
        gradient: const LinearGradient(
          colors: [Color(0xffff9966), Color(0xffff5e62)],
        ),
        textColor: Colors.white,
        isSpecial: true,
      );
    }
    return _ButtonStyle(
      gradient: null,
      textColor: Colors.white,
      isSpecial: false,
    );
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
              // AppBar row



              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),

                    const Expanded(
                      child: Text(
                        "Calculator",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.history,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor:
                          const Color(0xff1e293b),
                          shape:
                          const RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          builder: (_) {
                            return Column(
                              children: [
                                const SizedBox(height: 12),

                                const Text(
                                  "Calculation History",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                Expanded(
                                  child: history.isEmpty
                                      ? const Center(
                                    child: Text(
                                      "No History",
                                      style: TextStyle(
                                        color:
                                        Colors.white70,
                                      ),
                                    ),
                                  )
                                      : ListView.builder(
                                    itemCount:
                                    history.length,
                                    itemBuilder:
                                        (context, index) {
                                      return ListTile(
                                        title: Text(
                                          history[index]
                                          ["expression"]!,
                                          style:
                                          const TextStyle(
                                            color:
                                            Colors.white,
                                          ),
                                        ),
                                        subtitle: Text(
                                          "= ${history[index]["result"]}",
                                          style:
                                          const TextStyle(
                                            color:
                                            Colors.green,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                TextButton(
                                  onPressed: () async {
                                    history.clear();
                                    await saveHistory();
                                    setState(() {});
                                    Navigator.pop(context);
                                  },
                                  child: const Text(
                                    "Clear History",
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Display area
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Expression
                      TextField(
                        controller: _expressionController,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          fontSize: 28,
                          color: Color(0xff94a3b8),
                          fontWeight: FontWeight.w400,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                        readOnly: true,
                        showCursor: true,
                        cursorColor: const Color(0xff4facfe),
                      ),
                      const SizedBox(height: 8),
                      // Result
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xff56ab2f), Color(0xffa8e063)],
                          ).createShader(bounds),
                          child: AnimatedSwitcher(
                            duration: const Duration(
                              milliseconds: 250,
                            ),
                            transitionBuilder:
                                (child, animation) {
                              return ScaleTransition(
                                scale: animation,
                                child: child,
                              );
                            },
                            child: Text(
                              result,
                              key: ValueKey(result),
                              style: const TextStyle(
                                fontSize: 56,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Divider
                      Container(
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              const Color(0xff4facfe).withOpacity(0.5),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Buttons grid
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final btn = buttons[index];
                    final style = _getStyle(btn);
                    return _CalcButton(
                      label: btn,
                      buttonStyle: style,
                      onTap: () => onButtonClick(btn),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ButtonStyle {
  final LinearGradient? gradient;
  final Color textColor;
  final bool isSpecial;
  const _ButtonStyle({required this.gradient, required this.textColor, required this.isSpecial});
}

class _CalcButton extends StatelessWidget {
  final String label;
  final _ButtonStyle buttonStyle;
  final VoidCallback onTap;

  const _CalcButton({
    required this.label,
    required this.buttonStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: buttonStyle.gradient,
          color: buttonStyle.gradient == null ? const Color(0xff1e293b) : null,
          borderRadius: BorderRadius.circular(18),
          border: buttonStyle.gradient == null
              ? Border.all(color: const Color(0xff334155), width: 1.5)
              : null,
          boxShadow: buttonStyle.isSpecial
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ]
              : [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: buttonStyle.textColor,
            ),
          ),
        ),
      ),
    );
  }
}