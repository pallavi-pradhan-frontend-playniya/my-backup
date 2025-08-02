import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SupportPage4(),
    );
  }
}

class SupportPage4 extends StatefulWidget {
  const SupportPage4({super.key});

  @override
  State<SupportPage4> createState() => _SupportPage4State();
}

class _SupportPage4State extends State<SupportPage4> {
  String? selectedOption;
  String? selectedLanguage;

  List<String> options = ["Query", "Complaint", "Feedback"];
  List<String> languages = ["English", "Hindi", "Urdu"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1C2D),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              dropdownField("Select Option", selectedOption, options, (value) {
                setState(() {
                  selectedOption = value;
                });
              }, color: const Color(0xFF0F111A),),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F111A),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  maxLines: 3, // Reduced lines
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Description...",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Please mention your request or complaint details above. A member of our support team will reach you as soon as possible",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 20),

              dropdownField("Select Preferred Language", selectedLanguage, languages, (value) {
                setState(() {
                  selectedLanguage = value;
                });
              }, color: const Color(0xFF418996)),
              const SizedBox(height: 20),
              const Text(
                "Your call will be recorded for training and quality purposes",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Attachments",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text(
                    "Add or Drop Your Files Here",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget dropdownField(String hint, String? selectedValue, List<String> items,
      Function(String?) onChanged,
      {required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: DropdownButton<String>(
        isExpanded: true,
        value: selectedValue,
        hint: Text(
          hint,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        dropdownColor: color,
        icon: const Icon(Icons.keyboard_arrow_down_sharp,size: 30, color: Colors.grey),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        underline: const SizedBox(),
        onChanged: onChanged,
        items: items.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
  }