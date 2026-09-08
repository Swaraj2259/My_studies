import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PersonalIDCard(),
  ));
}

class PersonalIDCard extends StatelessWidget {
  const PersonalIDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal ID Card'),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.indigo),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Profile picture
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),

              const SizedBox(height: 12),

              // Name
              const Text(
                'Swaraj Wattamwar',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              // Profession
              const Text(
                'Software Developer',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 16),

              // Stats Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Age
                  const Column(
                    children: [
                      Icon(Icons.cake, color: Colors.indigo),
                      Text('21 Years'),
                      Text('Age', style: TextStyle(color: Colors.grey)),
                    ],
                  ),

                  // ID No.
                  const Column(
                    children: [
                      Icon(Icons.badge, color: Colors.indigo),
                      Text('ID2026001'),
                      Text('ID No.', style: TextStyle(color: Colors.grey)),
                    ],
                  ),

                  // Blood Group
                  const Column(
                    children: [
                      Icon(Icons.bloodtype, color: Colors.red),
                      Text('O+'),
                      Text('Blood Group', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Email at bottom
              Container(
                padding: const EdgeInsets.all(10),
                color: Colors.indigo.shade50,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.email, color: Colors.indigo),
                    SizedBox(width: 8),
                    Text('your@email.com'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
