import 'package:app_nascimento/details.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de cliente',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'Cadastro de cliente'),
        '/detalhes': (context) => const Details(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String? _selectedValue;
  TextEditingController name = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController birth = TextEditingController();
  TextEditingController code = TextEditingController();
  int? age;

  final List<String> _options = [
    'AC',
    'AL',
    'AM',
    'AP',
    'BA',
    'CE',
    'DF',
    'ES',
    'GO',
    'MA',
    'MG',
    'MS',
    'MT',
    'PA',
    'PB',
    'PE',
    'PI',
    'PR',
    'RJ',
    'RN',
    'RO',
    'RR',
    'RS',
    'SC',
    'SE',
    'SP',
    'TO',
  ];

  @override
  void initState() {
    super.initState();
    _selectedValue = _options.first;
  }

  void _calculateAge(String value) {
    try {
      final parts = value.split('/');
      if (parts.length == 3) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);

        final birthDate = DateTime(year, month, day);
        final today = DateTime.now();

        int calculatedAge = today.year - birthDate.year;
        if (today.month < birthDate.month ||
            (today.month == birthDate.month && today.day < birthDate.day)) {
          calculatedAge--;
        }

        setState(() {
          age = calculatedAge;
        });
      }
    } catch (e) {
      setState(() {
        age = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final styledField = InputDecoration(
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('Cadastro de Cliente'),
              const SizedBox(height: 64),
              TextFormField(
                controller: code,
                decoration: styledField.copyWith(labelText: 'Código'),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: name,
                decoration: styledField.copyWith(labelText: 'Nome'),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: city,
                decoration: styledField.copyWith(labelText: 'Cidade'),
              ),
              const SizedBox(height: 32),
              DropdownButtonFormField<String>(
                value: _options.contains(_selectedValue)
                    ? _selectedValue
                    : null,
                decoration: styledField.copyWith(labelText: 'Estado'),
                items: _options.map((value) {
                  return DropdownMenuItem(value: value, child: Text(value));
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedValue = newValue;
                  });
                },
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: birth,
                      decoration: styledField.copyWith(
                        border: UnderlineInputBorder(),
                        labelText: 'Data de Nascimento',
                        hintText: 'dd/mm/aaaa',
                      ),
                      onChanged: _calculateAge,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const SizedBox(width: 12),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                age != null ? "Idade: $age" : "Idade: -",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () async {
                  bool? confirm = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Confirmar'),
                        content: const Text('Deseja realmente salvar?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('Não'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text('Sim'),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirm == true) {
                    Navigator.pushNamed(
                      context,
                      '/detalhes',
                      arguments: {
                        'code': code.text,
                        'name': name.text,
                        'city': city.text,
                        'state': _selectedValue ?? '',
                        'birth': birth.text,
                        'age': age ?? 0,
                      },
                    );
                  }
                },
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
