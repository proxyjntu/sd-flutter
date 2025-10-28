// A simple Flutter app demonstrating a validated form with various input fields.
import 'package:flutter/material.dart';

void main() => runApp(SimpleFormApp());

class SimpleFormApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Validated Form Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ValidatedFormScreen(),
    );
  }
}

class ValidatedFormScreen extends StatefulWidget {
  @override
  _ValidatedFormScreenState createState() => _ValidatedFormScreenState();
}

class _ValidatedFormScreenState extends State<ValidatedFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _marksController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String _gender = 'Male'; // Default
  String _submittedData = '';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _submittedData =
            '''
Name: ${_nameController.text}
Email: ${_emailController.text}
Phone: ${_phoneController.text}
Address: ${_addressController.text}
ID: ${_idController.text}
Gender: $_gender
Age: ${_ageController.text}
Marks: ${_marksController.text}
Message: ${_messageController.text}
''';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Validated Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Name
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Name'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter name' : null,
              ),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  } else if (!value.contains('@')) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),

              // Phone
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  } else if (value.length < 10) {
                    return 'Phone must be at least 10 digits';
                  }
                  return null;
                },
              ),

              // Address
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(labelText: 'Address'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter address'
                    : null,
              ),

              // ID
              TextFormField(
                controller: _idController,
                decoration: InputDecoration(labelText: 'ID'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter ID' : null,
              ),

              // Gender Dropdown
              DropdownButtonFormField<String>(
                value: _gender,
                decoration: InputDecoration(labelText: 'Gender'),
                items: ['Male', 'Female', 'Other'].map((String gender) {
                  return DropdownMenuItem(value: gender, child: Text(gender));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _gender = value!;
                  });
                },
              ),

              // Age with updated validation
              TextFormField(
                controller: _ageController,
                decoration: InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter age';
                  }
                  final age = int.tryParse(value);
                  if (age == null) {
                    return 'Age must be a number';
                  }
                  if (age <= 18 || age >= 65) {
                    return 'Age must be > 18 and < 65';
                  }
                  return null;
                },
              ),

              // Marks with updated validation
              TextFormField(
                controller: _marksController,
                decoration: InputDecoration(labelText: 'Marks'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter marks';
                  }
                  final marks = double.tryParse(value);
                  if (marks == null) {
                    return 'Marks must be a number';
                  }
                  if (marks >= 100) {
                    return 'Marks must be less than 100';
                  }
                  return null;
                },
              ),

              // Message (optional)
              TextFormField(
                controller: _messageController,
                decoration: InputDecoration(labelText: 'Message (optional)'),
                maxLines: 3,
              ),

              SizedBox(height: 20),

              ElevatedButton(onPressed: _submitForm, child: Text('Submit')),

              SizedBox(height: 30),

              if (_submittedData.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Submitted Data:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(_submittedData),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
