import 'package:flutter/material.dart';
import 'validated_form_field.dart';
import 'form_utils.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Centralized Validation',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyFormPage(),
    );
  }
}

class MyFormPage extends StatefulWidget {
  @override
  _MyFormPageState createState() => _MyFormPageState();
}

class _MyFormPageState extends State<MyFormPage> {
  final _formKey = GlobalKey<FormState>();

  // GlobalKeys for each field
  final _emailKey = GlobalKey<FormFieldState>();
  final _dropdownKey = GlobalKey<FormFieldState>();
  final _checkboxKey = GlobalKey<FormFieldState>();
  final _numberFieldKey = GlobalKey<FormFieldState>();
  final _sliderKey = GlobalKey<FormFieldState>();
  final _radioKey = GlobalKey<FormFieldState>();
  final _switchKey = GlobalKey<FormFieldState>();
  final _dateKey = GlobalKey<FormFieldState>();

  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Centralized Validation")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Email
              ValidatedFormField<String>(
                key: _emailKey,
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter your email' : null,
                builder: (state) => TextField(
                  onChanged: (val) {
                    state.didChange(val);
                    state.validate();
                  },
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
              ),
              const SizedBox(height: 25),

              /// Country Dropdown
              ValidatedFormField<String>(
                key: _dropdownKey,
                validator: (val) => val == null ? 'Select a country' : null,
                builder: (state) => DropdownButton<String>(
                  value: state.value,
                  hint: const Text('Select Country'),
                  items: ['India', 'USA', 'UK']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) {
                    state.didChange(val);
                    state.validate();
                  },
                ),
              ),
              const SizedBox(height: 25),

              /// Terms Checkbox
              ValidatedFormField<bool>(
                key: _checkboxKey,
                initialValue: false,
                validator: (val) =>
                    val == true ? null : 'You must accept terms',
                builder: (state) => Row(
                  children: [
                    Checkbox(
                      value: state.value,
                      onChanged: (val) {
                        state.didChange(val);
                        state.validate();
                      },
                    ),
                    const Text("Accept Terms & Conditions"),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              /// Number Input
              ValidatedFormField<String>(
                key: _numberFieldKey,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Enter a number';
                  final num = double.tryParse(val);
                  return num == null ? 'Invalid number' : null;
                },
                builder: (state) => TextField(
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    state.didChange(val);
                    state.validate();
                  },
                  decoration: const InputDecoration(
                    labelText: 'Your Age (Number)',
                  ),
                ),
              ),
              const SizedBox(height: 25),

              /// Slider
              ValidatedFormField<double>(
                key: _sliderKey,
                initialValue: 0,
                validator: (val) => (val ?? 0) < 5 ? 'Select at least 5' : null,
                builder: (state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Slider(
                      value: state.value ?? 0,
                      min: 0,
                      max: 10,
                      divisions: 10,
                      label: "${state.value?.round()}",
                      onChanged: (val) {
                        state.didChange(val);
                        state.validate();
                      },
                    ),
                    Text('Selected: ${state.value?.round() ?? 0}'),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              /// Radio Buttons
              ValidatedFormField<String>(
                key: _radioKey,
                validator: (val) => val == null ? 'Pick a color' : null,
                builder: (state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: ['Red', 'Green', 'Blue']
                      .map(
                        (color) => RadioListTile<String>(
                          title: Text(color),
                          value: color,
                          groupValue: state.value,
                          onChanged: (val) {
                            state.didChange(val);
                            state.validate();
                          },
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 25),

              /// Switch
              ValidatedFormField<bool>(
                key: _switchKey,
                initialValue: false,
                validator: (val) => val == true ? null : 'Enable this switch',
                builder: (state) => SwitchListTile(
                  title: const Text('Enable Notifications'),
                  value: state.value ?? false,
                  onChanged: (val) {
                    state.didChange(val);
                    state.validate();
                  },
                ),
              ),
              const SizedBox(height: 25),

              /// Date Picker
              ValidatedFormField<DateTime>(
                key: _dateKey,
                validator: (val) => val == null ? 'Pick a date' : null,
                builder: (state) => GestureDetector(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() {
                        _selectedDate = picked;
                      });
                      state.didChange(picked);
                      state.validate();
                    }
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Select Date',
                      border: OutlineInputBorder(),
                    ),
                    child: Text(
                      _selectedDate != null
                          ? _selectedDate.toString().split(' ').first
                          : 'Tap to pick a date',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              /// Submit button
              ElevatedButton(
                onPressed: () async {
                  await validateAndScrollToError(
                    formKey: _formKey,
                    fieldKeys: [
                      _emailKey,
                      _dropdownKey,
                      _checkboxKey,
                      _numberFieldKey,
                      _sliderKey,
                      _radioKey,
                      _switchKey,
                      _dateKey,
                    ],
                  );

                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("All inputs are valid ✅")),
                    );
                  }
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
