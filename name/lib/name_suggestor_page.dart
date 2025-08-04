import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NameSuggestorPage extends StatefulWidget {
  const NameSuggestorPage({super.key});

  @override
  State<NameSuggestorPage> createState() => _NameSuggestorPageState();
}

class _NameSuggestorPageState extends State<NameSuggestorPage> {
  String selectedGender = 'Male';
  String selectedNameType = 'Modern';
  DateTime? selectedDate;
  List<String> suggestedNames = [];

  // Updated name database with Indian names
  final Map<String, List<String>> nameDatabase = {
    'Modern_Male': [
      'Aarav', 'Vihaan', 'Arjun', 'Reyansh', 'Advait',
      'Vivaan', 'Aditya', 'Kabir', 'Dhruv', 'Ishaan',
      'Virat', 'Zain', 'Ayan', 'Rudra', 'Kiaan'
    ],
    'Modern_Female': [
      'Aadhya', 'Ananya', 'Diya', 'Kiara', 'Myra',
      'Zara', 'Ira', 'Kyra', 'Tara', 'Pari',
      'Amaira', 'Navya', 'Riya', 'Saanvi', 'Aanya'
    ],
    'Classic_Male': [
      'Ram', 'Krishna', 'Shiva', 'Aryan', 'Rohan',
      'Rahul', 'Mohan', 'Raj', 'Arun', 'Karthik',
      'Vishnu', 'Pranav', 'Gopal', 'Madhav', 'Suresh'
    ],
    'Classic_Female': [
      'Radha', 'Sita', 'Lakshmi', 'Parvati', 'Saraswati',
      'Meera', 'Gita', 'Priya', 'Pooja', 'Anjali',
      'Savitri', 'Gayatri', 'Kaushalya', 'Durga', 'Uma'
    ],
  };

  // Optional: Add name meanings
  final Map<String, String> nameMeanings = {
    'Aarav': 'Peaceful',
    'Ananya': 'Unique',
    'Ram': 'The one who is pleasing',
    'Radha': 'Success, Lightning, Prosperity',
    // Add more meanings as needed
  };

  void _generateNames() {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a birth date')),
      );
      return;
    }

    setState(() {
      String key = '${selectedNameType}_$selectedGender';
      List<String> baseNames = nameDatabase[key] ?? [];
      // Shuffle the names and take first 5
      suggestedNames = (baseNames..shuffle()).take(5).toList();
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // Modify the ListTile in the ListView.builder to show name meanings
  Widget _buildNameTile(String name) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 4,
      ),
      child: ListTile(
        title: Text(
          name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: nameMeanings.containsKey(name)
            ? Text(
                'Meaning: ${nameMeanings[name]}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              )
            : null,
        trailing: IconButton(
          icon: const Icon(Icons.copy),
          onPressed: () {
            Clipboard.setData(
              ClipboardData(text: name),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$name copied to clipboard'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Name Suggestor'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Customize Your Name Search',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Gender Selection
                    Row(
                      children: [
                        const Text('Gender: '),
                        Radio<String>(
                          value: 'Male',
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                        const Text('Male'),
                        Radio<String>(
                          value: 'Female',
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                        const Text('Female'),
                      ],
                    ),
                    // Name Type Selection
                    Row(
                      children: [
                        const Text('Name Type: '),
                        Radio<String>(
                          value: 'Modern',
                          groupValue: selectedNameType,
                          onChanged: (value) {
                            setState(() {
                              selectedNameType = value!;
                            });
                          },
                        ),
                        const Text('Modern'),
                        Radio<String>(
                          value: 'Classic',
                          groupValue: selectedNameType,
                          onChanged: (value) {
                            setState(() {
                              selectedNameType = value!;
                            });
                          },
                        ),
                        const Text('Classic'),
                      ],
                    ),
                    // Birth Date Selection
                    Row(
                      children: [
                        const Text('Birth Date: '),
                        TextButton(
                          onPressed: () => _selectDate(context),
                          child: Text(
                            selectedDate == null
                                ? 'Select Date'
                                : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generateNames,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Generate Names',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: suggestedNames.length,
                itemBuilder: (context, index) {
                  return _buildNameTile(suggestedNames[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
} 