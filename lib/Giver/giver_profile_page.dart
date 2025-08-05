import 'package:flutter/material.dart';

class GiverProfilePage extends StatefulWidget {
  const GiverProfilePage({super.key});

  @override
  State<GiverProfilePage> createState() => _GiverProfilePageState();
}

class _GiverProfilePageState extends State<GiverProfilePage> {
  final TextEditingController _amountController = TextEditingController();

  // Property options
  final List<String> properties = [
    "Gold", "Bike", "Car", "Auto",
    "Laptop", "Mobile", "Vehicles",
    "Electronics", "Land Docs", "Others"
  ];

  // Store selected property
  String? selectedProperty;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.08),

              // Title
              Text(
                "Loan Details",
                style: TextStyle(
                  fontSize: width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: height * 0.005),

              Text(
                "Enter loan details to continue",
                style: TextStyle(
                  fontSize: width * 0.035,
                  color: Colors.grey,
                ),
              ),

              SizedBox(height: height * 0.01),

              // Image
              Image.asset(
                'assets/images/loan_details.png', // replace with your actual asset path
                height: height * 0.20,
              ),

              SizedBox(height: height * 0.04),

              // Amount input
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Amount range",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.04,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Ex: 10,000",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),

              SizedBox(height: height * 0.03),

              // Property required
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Property required",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.04,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Chips with animation
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: properties.map((property) {
                  final isSelected = selectedProperty == property;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.blue),
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selectedProperty = property;
                        });
                      },
                      child: Text(
                        property,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: height * 0.06),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Save action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Save",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}
