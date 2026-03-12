import 'package:flutter/material.dart';
import 'worker_profile_screen.dart';

class WorkerListScreen extends StatelessWidget {
  final String serviceName;

  const WorkerListScreen({super.key, required this.serviceName});

  // Workers grouped by service
  static final Map<String, List<Map<String, dynamic>>> workersByService = {
    "Electrician": [
      {"name": "Ravi Kumar", "rating": 4.8, "jobs": 120, "price": 199},
      {"name": "Suresh", "rating": 4.6, "jobs": 90, "price": 179},
    ],

    "Plumber": [
      {"name": "Mahesh", "rating": 4.9, "jobs": 200, "price": 220},
      {"name": "Ajay", "rating": 4.5, "jobs": 80, "price": 180},
    ],

    "Cleaning": [
      {"name": "Anita", "rating": 4.7, "jobs": 140, "price": 150},
      {"name": "Ramesh", "rating": 4.4, "jobs": 60, "price": 130},
    ],

    "AC Repair": [
      {"name": "Farhan", "rating": 4.8, "jobs": 110, "price": 250},
      {"name": "Deepak", "rating": 4.6, "jobs": 95, "price": 220},
    ],

    "Carpenter": [
      {"name": "Kiran", "rating": 4.9, "jobs": 210, "price": 260},
      {"name": "Santosh", "rating": 4.7, "jobs": 150, "price": 240},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final workers = workersByService[serviceName] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(serviceName),
      ),

      body: workers.isEmpty
          ? const Center(child: Text("No workers available"))
          : ListView.builder(
              itemCount: workers.length,
              itemBuilder: (context, index) {
                final worker = workers[index];

                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),

                    title: Text(worker["name"]),

                    subtitle: Text(
                        "⭐ ${worker["rating"]} | ${worker["jobs"]} jobs completed"),

                    trailing: ElevatedButton(
                      child: const Text("View"),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                WorkerProfileScreen(worker: worker),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}