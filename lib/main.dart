import 'package:flutter/material.dart';

void main() {
  runApp(const MultiCalculatorApp());
}

class MultiCalculatorApp extends StatelessWidget {
  const MultiCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF7C4DFF),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
      ),
      home: const HomePage(),
    );
  }
}

// Reusable dark background with neon glow circles
class NeonBackground extends StatelessWidget {
  final Widget child;
  const NeonBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A0E21), Color(0xFF16162E), Color(0xFF0A0E21)],
        ),
      ),
      child: Stack(
        children: [
          // Neon glow circle 1
          Positioned(
            top: -80,
            right: -60,
            child: _glow(const Color(0xFF7C4DFF), 220),
          ),
          // Neon glow circle 2
          Positioned(
            bottom: -100,
            left: -80,
            child: _glow(const Color(0xFF00E5FF), 260),
          ),
          // Neon glow circle 3
          Positioned(
            top: 250,
            left: -40,
            child: _glow(const Color(0xFFFF4D9D), 160),
          ),
          child,
        ],
      ),
    );
  }

  Widget _glow(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withValues(alpha: 0.45), color.withValues(alpha: 0.0)],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      {
        'title': 'BMI Calculator',
        'subtitle': 'Check your body mass index',
        'icon': Icons.monitor_weight_rounded,
        'color': const Color(0xFF00E5A0),
        'page': const BmiPage(),
      },
      {
        'title': 'EMI Calculator',
        'subtitle': 'Calculate your monthly loan',
        'icon': Icons.account_balance_rounded,
        'color': const Color(0xFF00E5FF),
        'page': const EmiPage(),
      },
      {
        'title': 'Age Calculator',
        'subtitle': 'Find your exact age',
        'icon': Icons.cake_rounded,
        'color': const Color(0xFFFF4D9D),
        'page': const AgePage(),
      },
    ];

    return Scaffold(
      body: NeonBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF7C4DFF), Color(0xFF00E5FF)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF7C4DFF)
                                    .withValues(alpha: 0.5),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.calculate_rounded,
                              color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          'Multi Calculator',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'All your calculations in one place',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'TOOLS',
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: tools.length,
                  itemBuilder: (context, index) {
                    final tool = tools[index];
                    final tColor = tool['color'] as Color;
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => tool['page'] as Widget,
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 18),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: tColor.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: tColor.withValues(alpha: 0.35),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: Icon(tool['icon'] as IconData,
                                  color: tColor, size: 28),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tool['title'] as String,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    tool['subtitle'] as String,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color:
                                      Colors.white.withValues(alpha: 0.55),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: Colors.white.withValues(alpha: 0.4),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16, top: 4),
                child: Center(
                  child: Text(
                    'Dynaix Studio',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.4),
                      fontSize: 13,
                      letterSpacing: 1,
                    ),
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

// Reusable result card
class ResultCard extends StatelessWidget {
  final String text;
  final Color color;
  const ResultCard({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 28),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 20),
        ],
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

// Reusable styled page wrapper (dark + neon)
class CalcScaffold extends StatelessWidget {
  final String title;
  final Color color;
  final List<Widget> children;
  const CalcScaffold({
    super.key,
    required this.title,
    required this.color,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: NeonBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

// Shared input decoration for dark theme
InputDecoration darkInput(String label, IconData icon, Color color) {
  return InputDecoration(
    labelText: label,
    labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
    prefixIcon: Icon(icon, color: color),
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.05),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: 2),
    ),
  );
}

// ---------------- BMI CALCULATOR ----------------
class BmiPage extends StatefulWidget {
  const BmiPage({super.key});
  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  String result = '';
  final color = const Color(0xFF00E5A0);

  void calculateBmi() {
    final height = double.tryParse(heightController.text);
    final weight = double.tryParse(weightController.text);
    if (height == null || weight == null || height <= 0 || weight <= 0) {
      setState(() => result = 'Please enter valid height and weight.');
      return;
    }
    final heightM = height / 100;
    final bmi = weight / (heightM * heightM);
    String category;
    if (bmi < 18.5) {
      category = 'Underweight';
    } else if (bmi < 25) {
      category = 'Normal';
    } else if (bmi < 30) {
      category = 'Overweight';
    } else {
      category = 'Obese';
    }
    setState(() {
      result = 'Your BMI is ${bmi.toStringAsFixed(1)}\nCategory: $category';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalcScaffold(
      title: 'BMI Calculator',
      color: color,
      children: [
        const SizedBox(height: 40),
        TextField(
          controller: heightController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: darkInput('Height (cm)', Icons.height, color),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: weightController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration:
          darkInput('Weight (kg)', Icons.monitor_weight_outlined, color),
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: calculateBmi,
          child: const Text('Calculate BMI',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        ResultCard(text: result, color: color),
      ],
    );
  }
}

// ---------------- EMI CALCULATOR ----------------
class EmiPage extends StatefulWidget {
  const EmiPage({super.key});
  @override
  State<EmiPage> createState() => _EmiPageState();
}

class _EmiPageState extends State<EmiPage> {
  final amountController = TextEditingController();
  final rateController = TextEditingController();
  final yearsController = TextEditingController();
  String result = '';
  final color = const Color(0xFF00E5FF);

  void calculateEmi() {
    final principal = double.tryParse(amountController.text);
    final annualRate = double.tryParse(rateController.text);
    final years = double.tryParse(yearsController.text);
    if (principal == null || annualRate == null || years == null ||
        principal <= 0 || annualRate <= 0 || years <= 0) {
      setState(() => result = 'Please enter valid values.');
      return;
    }
    final monthlyRate = annualRate / 12 / 100;
    final months = years * 12;
    final emi = (principal * monthlyRate * _pow(1 + monthlyRate, months)) /
        (_pow(1 + monthlyRate, months) - 1);
    final totalPayment = emi * months;
    final totalInterest = totalPayment - principal;
    setState(() {
      result = 'Monthly EMI: ${emi.toStringAsFixed(2)}\n'
          'Total Interest: ${totalInterest.toStringAsFixed(2)}\n'
          'Total Payment: ${totalPayment.toStringAsFixed(2)}';
    });
  }

  double _pow(double base, double exp) {
    double res = 1;
    for (int i = 0; i < exp.round(); i++) {
      res *= base;
    }
    return res;
  }

  @override
  Widget build(BuildContext context) {
    return CalcScaffold(
      title: 'EMI Calculator',
      color: color,
      children: [
        const SizedBox(height: 40),
        TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: darkInput('Loan Amount', Icons.money, color),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: rateController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration:
          darkInput('Interest Rate (% per year)', Icons.percent, color),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: yearsController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration:
          darkInput('Duration (years)', Icons.calendar_month, color),
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: calculateEmi,
          child: const Text('Calculate EMI',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        ResultCard(text: result, color: color),
      ],
    );
  }
}

// ---------------- AGE CALCULATOR ----------------
class AgePage extends StatefulWidget {
  const AgePage({super.key});
  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  DateTime? birthDate;
  String result = '';
  final color = const Color(0xFFFF4D9D);

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => birthDate = picked);
    }
  }

  void calculateAge() {
    if (birthDate == null) {
      setState(() => result = 'Please select your date of birth.');
      return;
    }
    final now = DateTime.now();
    int years = now.year - birthDate!.year;
    int months = now.month - birthDate!.month;
    int days = now.day - birthDate!.day;
    if (days < 0) {
      months--;
      days += DateTime(now.year, now.month, 0).day;
    }
    if (months < 0) {
      years--;
      months += 12;
    }
    setState(() {
      result = 'Your age is:\n$years years, $months months, $days days';
    });
  }

  @override
  Widget build(BuildContext context) {
    final dateText = birthDate == null
        ? 'No date selected'
        : '${birthDate!.day}/${birthDate!.month}/${birthDate!.year}';
    return CalcScaffold(
      title: 'Age Calculator',
      color: color,
      children: [
        const SizedBox(height: 40),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: color,
            side: BorderSide(color: color),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: pickDate,
          icon: const Icon(Icons.calendar_today),
          label: const Text('Select Date of Birth'),
        ),
        const SizedBox(height: 14),
        Text(
          'Selected: $dateText',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: calculateAge,
          child: const Text('Calculate Age',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        ResultCard(text: result, color: color),
      ],
    );
  }
}