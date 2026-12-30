

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Smart Calculator'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.swap_horiz), text: 'Unit Converter'),
              Tab(icon: Icon(Icons.calculate), text: 'CGPA Calculator'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            UnitConverter(),
            const CgpaCalculator(),
          ],
        ),
      ),
    );
  }
}

class UnitConverter extends StatefulWidget {
  const UnitConverter({super.key});

  @override
  State<UnitConverter> createState() => _UnitConverterState();
}

class _UnitConverterState extends State<UnitConverter> {
  final TextEditingController valueController = TextEditingController();

  String category = 'Temperature';
  String fromUnit = 'Celsius';
  String toUnit = 'Fahrenheit';
  String result = 'Enter a value to convert';

  final Map<String, List<String>> units = {
    'Temperature': ['Celsius', 'Fahrenheit'],
    'Length': ['Metres', 'Centimetres', 'Feet'],
    'Weight': ['Kilograms', 'Pounds'],
  };

  void convert() {
    double? value = double.tryParse(valueController.text);

    if (value == null) {
      setState(() {
        result = 'Please enter a valid number';
      });
      return;
    }

    double answer = value;

    if (fromUnit == toUnit) {
      answer = value;
    } else if (category == 'Temperature') {
      if (fromUnit == 'Celsius') {
        answer = (value * 9 / 5) + 32;
      } else {
        answer = (value - 32) * 5 / 9;
      }
    } else if (category == 'Length') {
      double metres = value;

      if (fromUnit == 'Centimetres') metres = value / 100;
      if (fromUnit == 'Feet') metres = value / 3.281;

      answer = metres;
      if (toUnit == 'Centimetres') answer = metres * 100;
      if (toUnit == 'Feet') answer = metres * 3.281;
    } else if (category == 'Weight') {
      if (fromUnit == 'Kilograms') {
        answer = value * 2.20462;
      } else {
        answer = value / 2.20462;
      }
    }

    setState(() {
      result = '${answer.toStringAsFixed(2)} $toUnit';
    });
  }

  @override
  void dispose() {
    valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> availableUnits = units[category]!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Unit Converter',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Convert different units easily.',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 25),

          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Conversion Category'),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: category,
                    isExpanded: true,
                    items: units.keys.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        category = value!;
                        fromUnit = units[category]![0];
                        toUnit = units[category]![1];
                        result = 'Enter a value to convert';
                      });
                    },
                  ),

                  const SizedBox(height: 20),
                  const Text('Enter Value'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: valueController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter a number',
                    ),
                    onChanged: (value) => convert(),
                  ),

                  const SizedBox(height: 20),
                  const Text('From'),
                  DropdownButtonFormField<String>(
                    value: fromUnit,
                    isExpanded: true,
                    items: availableUnits.map((unit) {
                      return DropdownMenuItem(
                        value: unit,
                        child: Text(unit),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        fromUnit = value!;
                      });
                      convert();
                    },
                  ),

                  const SizedBox(height: 15),
                  const Text('To'),
                  DropdownButtonFormField<String>(
                    value: toUnit,
                    isExpanded: true,
                    items: availableUnits.map((unit) {
                      return DropdownMenuItem(
                        value: unit,
                        child: Text(unit),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        toUnit = value!;
                      });
                      convert();
                    },
                  ),

                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: convert,
                      child: const Text('Convert'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Card(
            color: Colors.blue[50],
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Conversion Result',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      result,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}




class CgpaCalculator extends StatefulWidget {
  const CgpaCalculator({super.key});

  @override
  State<CgpaCalculator> createState() => _CgpaCalculatorState();
}

class _CgpaCalculatorState extends State<CgpaCalculator> {
  final TextEditingController courseController = TextEditingController();
  final TextEditingController unitController = TextEditingController();

  String selectedGrade = 'A';
  double cgpa = 0;
  int totalUnits = 0;

  final Map<String, int> gradePoints = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  List<Map<String, dynamic>> courses = [];

  void addCourse() {
    String name = courseController.text.trim();
    int? units = int.tryParse(unitController.text);

    if (name.isEmpty || units == null || units <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid course and credit unit')),
      );
      return;
    }

    setState(() {
      courses.add({
        'name': name,
        'units': units,
        'grade': selectedGrade,
      });

      courseController.clear();
      unitController.clear();
      calculateCgpa();
    });
  }

  void calculateCgpa() {
    int totalPoints = 0;
    totalUnits = 0;

    for (var course in courses) {
      int units = course['units'];
      int points = gradePoints[course['grade']]!;

      totalPoints += units * points;
      totalUnits += units;
    }

    cgpa = totalUnits == 0 ? 0 : totalPoints / totalUnits;
  }

  void removeCourse(int index) {
    setState(() {
      courses.removeAt(index);
      calculateCgpa();
    });
  }

  @override
  void dispose() {
    courseController.dispose();
    unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CGPA Calculator',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Add your courses and calculate your GPA.',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 20),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: courseController,
                    decoration: const InputDecoration(
                      labelText: 'Course Name',
                      border: OutlineInputBorder(),
                      hintText: 'e.g. CSC 301',
                    ),
                  ),
                  const SizedBox(height: 15),

                  TextField(
                    controller: unitController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Credit Unit',
                      border: OutlineInputBorder(),
                      hintText: 'e.g. 3',
                    ),
                  ),
                  const SizedBox(height: 15),

                  DropdownButtonFormField<String>(
                    value: selectedGrade,
                    decoration: const InputDecoration(
                      labelText: 'Select Grade',
                      border: OutlineInputBorder(),
                    ),
                    items: gradePoints.keys.map((grade) {
                      return DropdownMenuItem(
                        value: grade,
                        child: Text(grade),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedGrade = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addCourse,
                      child: const Text('Add Course'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'Added Courses',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          if (courses.isEmpty)
            const Center(child: Text('No courses added yet')),

          ...courses.asMap().entries.map((entry) {
            int index = entry.key;
            var course = entry.value;

            return Card(
              child: ListTile(
                title: Text(course['name']),
                subtitle: Text(
                  '${course['units']} Credit Unit(s) • Grade ${course['grade']}',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => removeCourse(index),
                ),
              ),
            );
          }),

          const SizedBox(height: 20),
          Card(
            color: Colors.blue[50],
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text('Your GPA'),
                  const SizedBox(height: 8),
                  Text(
                    cgpa.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Text('Total Credit Units: $totalUnits'),
                  const Text('Maximum GPA: 5.00'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

