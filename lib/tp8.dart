import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IN401 - Drawer + BottomNav',
      theme: ThemeData(useMaterial3: true),
      home: const HomeShell(),
    );
  }
}

/// Home contains:
/// - Drawer: BMI, Ideal Weight
/// - BottomNavigationBar: Car, Converter
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _bottomIndex = 0;

  final List<Widget> _bottomPages = const [
    NameCarPage(),
    ConverterPage(),
  ];

  void _openDrawerPage(Widget page) {
    Navigator.pop(context); // close drawer
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      drawer: Drawer(
        child: ListView(
         
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Align(
                alignment: Alignment.center,
                child: Text('Menu',
                   ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.monitor_weight),
              title: const Text('BMI'),
              onTap: () => _openDrawerPage(const BmiPage()),
            ),
            ListTile(
              leading: const Icon(Icons.fitness_center),
              title: const Text('Ideal Weight'),
              onTap: () => _openDrawerPage(const IdealWeightPage()),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _bottomIndex,
        children: _bottomPages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomIndex,
        onTap: (i) => setState(() => _bottomIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: 'Car'),
          BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Converter'),
        ],
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   A) BMI                                   */
/* -------------------------------------------------------------------------- */

enum HeightUnit { meter, centimeter }

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final TextEditingController _weightCtrl = TextEditingController();
  final TextEditingController _heightCtrl = TextEditingController();

  HeightUnit _unit = HeightUnit.meter;

  double? _bmi;
  String? _categoryLine;

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _calculate() {
    final wText = _weightCtrl.text.trim();
    final hText = _heightCtrl.text.trim();

    final weight = double.tryParse(wText);
    final heightInput = double.tryParse(hText);

    // If empty OR <= 0 => toast "Your measure is invalid"
    if (weight == null || heightInput == null || weight <= 0 || heightInput <= 0) {
      _toast("Your measure is invalid");
      setState(() {
        _bmi = null;
        _categoryLine = null;
      });
      return;
    }

    double height = heightInput;

    // If centimeter checked: height = height/100
    if (_unit == HeightUnit.centimeter) {
      height = height / 100.0;
    }

    // bmi = weight / (height * height)
    final bmi = weight / (height * height);

    // Category rules (exactly as required)
    String category;
    if (bmi < 18.5) {
      category = "BMI category: Underweight";
    } else if (bmi >= 18.5 && bmi < 20) {
      category = "BMI category: Normal";
    } else if (bmi >= 20 && bmi < 30) {
      category = "BMI category: Overweight";
    } else {
      category = "BMI category: Obese";
    }

    setState(() {
      _bmi = bmi;
      _categoryLine = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text("Weight",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _weightCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter the weight',
              ),
            ),
            const SizedBox(height: 16),
            const Text("Height",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _heightCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter the height',
              ),
            ),
            const SizedBox(height: 16),
            Row(children: [
               Radio<HeightUnit>(
              value: HeightUnit.meter,
              groupValue: _unit,
              onChanged: (v) => setState(() => _unit = v!),
            ),
            const Text("Meter"),
           Radio<HeightUnit>(
              value: HeightUnit.centimeter,
              groupValue: _unit,
              onChanged: (v) => setState(() => _unit = v!),
            ),
            const Text("Centimeter"),

            ],)
            // Radio buttons: Meter / Centimeter
           
           ,
            ElevatedButton(
              onPressed: _calculate,
              child: const Text("Calculate"),
            ),

            const SizedBox(height: 24),
            if (_bmi != null) ...[
              Text(
                "Your BMI is: ${_bmi!.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(_categoryLine ?? "", style: const TextStyle(fontSize: 16)),
            ],
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                              B) IDEAL WEIGHT                               */
/* -------------------------------------------------------------------------- */

enum Gender { male, female }

class IdealWeightPage extends StatefulWidget {
  const IdealWeightPage({super.key});

  @override
  State<IdealWeightPage> createState() => _IdealWeightPageState();
}

class _IdealWeightPageState extends State<IdealWeightPage> {
  final TextEditingController _heightCtrl = TextEditingController();
  Gender? _gender;

  double? _idealWeight;

  @override
  void dispose() {
    _heightCtrl.dispose();
    super.dispose();
  }

  Future<void> _showAlert(String message) async {
    return showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Alert"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Future<void> _calculate() async {
    if (_gender == null) {
      await _showAlert("Select your gender");
      return;
    }

    final hText = _heightCtrl.text.trim();
    final height = double.tryParse(hText);

    if (height == null || height <= 0) {
      await _showAlert("Your height is invalid");
      return;
    }

    // Formulas exactly as required:
    // Male: Ideal = height - 100 – ((height - 150)/4)
    // Female: Ideal = height - 100 – ((height - 150)/2)
    double ideal;
    if (_gender == Gender.male) {
      ideal = height - 100 - ((height - 150) / 4.0);
    } else {
      ideal = height - 100 - ((height - 150) / 2.0);
    }

    setState(() => _idealWeight = ideal);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ideal Weight')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text("Gender",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            RadioListTile<Gender>(
              title: const Text("Male"),
              value: Gender.male,
              groupValue: _gender,
              onChanged: (v) => setState(() => _gender = v),
            ),
            RadioListTile<Gender>(
              title: const Text("Female"),
              value: Gender.female,
              groupValue: _gender,
              onChanged: (v) => setState(() => _gender = v),
            ),
            const SizedBox(height: 12),
            const Text("Height",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _heightCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter height',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text("Calculate"),
            ),
            const SizedBox(height: 24),
            if (_idealWeight != null)
              Text(
                "Your ideal weight: ${_idealWeight!.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                 C) CAR FLOW                                */
/* -------------------------------------------------------------------------- */

class CarInfo {
  final String name;
  final String color;
  final String model;

  CarInfo({required this.name, required this.color, required this.model});
}

class NameCarPage extends StatefulWidget {
  const NameCarPage({super.key});

  @override
  State<NameCarPage> createState() => _NameCarPageState();
}

class _NameCarPageState extends State<NameCarPage> {
  final TextEditingController _nameCtrl = TextEditingController();
  String? _finalSentence;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _goToColor() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      _toast("Enter a name first");
      return;
    }

    final result = await Navigator.push<CarInfo?>(
      context,
      MaterialPageRoute(builder: (_) => ColorCarPage(name: name)),
    );

    if (result != null) {
      setState(() {
        _finalSentence =
            "Your car is ${result.name} the color is ${result.color} the model is ${result.model}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Text("NameCar",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          const Text("Enter the name of your car:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Car name",
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _goToColor,
            child: const Text("Add Color"),
          ),
          const SizedBox(height: 24),
          if (_finalSentence != null)
            Text(
              _finalSentence!,
              style: const TextStyle(fontSize: 16),
            ),
        ],
      ),
    );
  }
}

class ColorCarPage extends StatefulWidget {
  final String name;
  const ColorCarPage({super.key, required this.name});

  @override
  State<ColorCarPage> createState() => _ColorCarPageState();
}

class _ColorCarPageState extends State<ColorCarPage> {
  final TextEditingController _colorCtrl = TextEditingController();

  @override
  void dispose() {
    _colorCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _goToModel() async {
    final color = _colorCtrl.text.trim();
    if (color.isEmpty) {
      _toast("Enter a color first");
      return;
    }

    final result = await Navigator.push<CarInfo?>(
      context,
      MaterialPageRoute(
        builder: (_) => ModelCarPage(name: widget.name, color: color),
      ),
    );

    if (result != null) {
      Navigator.pop(context, result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ColorCar")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Enter the color of your car: ${widget.name}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _colorCtrl,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Color",
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _goToModel,
              child: const Text("Add Model"),
            ),
          ],
        ),
      ),
    );
  }
}

class ModelCarPage extends StatefulWidget {
  final String name;
  final String color;

  const ModelCarPage({super.key, required this.name, required this.color});

  @override
  State<ModelCarPage> createState() => _ModelCarPageState();
}

class _ModelCarPageState extends State<ModelCarPage> {
  final TextEditingController _modelCtrl = TextEditingController();

  @override
  void dispose() {
    _modelCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _finish() {
    final model = _modelCtrl.text.trim();
    if (model.isEmpty) {
      _toast("Enter a model first");
      return;
    }

    final info = CarInfo(name: widget.name, color: widget.color, model: model);
    Navigator.pop(context, info);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ModelCar")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Enter the model of your ${widget.color} ${widget.name} car",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _modelCtrl,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Model",
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _finish,
              child: const Text("OK"),
            ),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                D) CONVERTER                                */
/* -------------------------------------------------------------------------- */

enum ConvertKind { temperature, currency }
enum ConvertDirection { radio1, radio2 }

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  ConvertKind _kind = ConvertKind.temperature;
  ConvertDirection _dir = ConvertDirection.radio1;

  String _radio1Label = "C-F";
  String _radio2Label = "F-C";

  final TextEditingController _valueCtrl = TextEditingController();
  String _resultText = "Result: ";

  @override
  void dispose() {
    _valueCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _setKind(ConvertKind kind) {
    setState(() {
      _kind = kind;

      // When clicking Temperature:
      // Radio 1 = C-F (checked), Radio 2 = F-C
      // When clicking Currency:
      // Radio 1 = Dollar-Euro (checked), Radio 2 = Euro-Dollar
      _dir = ConvertDirection.radio1;

      if (_kind == ConvertKind.temperature) {
        _radio1Label = "C-F";
        _radio2Label = "F-C";
      } else {
        _radio1Label = "Dollar-Euro";
        _radio2Label = "Euro-Dollar";
      }

      _resultText = "Result: ";
    });
  }

  void _convert() {
    final valueText = _valueCtrl.text.trim();
    final value = double.tryParse(valueText);

    if (value == null) {
      _toast("Enter a valid value");
      return;
    }

    double result;

    if (_kind == ConvertKind.temperature) {
      // F = 9/5*C + 32
      // C = (F-32)*5/9
      if (_dir == ConvertDirection.radio1) {
        result = (9.0 / 5.0) * value + 32.0; // C -> F
      } else {
        result = (value - 32.0) * (5.0 / 9.0); // F -> C
      }
    } else {
      // $ = 0.9 euro  => euro = dollar * 0.9
      // Euro = 1.05 $ => dollar = euro * 1.05
      if (_dir == ConvertDirection.radio1) {
        result = value * 0.9; // Dollar -> Euro
      } else {
        result = value * 1.05; // Euro -> Dollar
      }
    }

    setState(() {
      _resultText = "Result: ${result.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Text("Converter",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),

          const Text("Select type:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),

          RadioListTile<ConvertKind>(
            title: const Text("Temperature"),
            value: ConvertKind.temperature,
            groupValue: _kind,
            onChanged: (v) => _setKind(v!),
          ),
          RadioListTile<ConvertKind>(
            title: const Text("Currency"),
            value: ConvertKind.currency,
            groupValue: _kind,
            onChanged: (v) => _setKind(v!),
          ),

          const SizedBox(height: 10),

          RadioListTile<ConvertDirection>(
            title: Text(_radio1Label),
            value: ConvertDirection.radio1,
            groupValue: _dir,
            onChanged: (v) => setState(() => _dir = v!),
          ),
          RadioListTile<ConvertDirection>(
            title: Text(_radio2Label),
            value: ConvertDirection.radio2,
            groupValue: _dir,
            onChanged: (v) => setState(() => _dir = v!),
          ),

          const SizedBox(height: 16),

          const Text("Value:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: _valueCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Enter the value to be converted",
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: _convert,
            child: const Text("Convert"),
          ),

          const SizedBox(height: 24),

          const Text("Result:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(_resultText, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
