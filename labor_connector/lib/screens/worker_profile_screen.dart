import 'package:flutter/material.dart';
import 'booking_screen.dart';

class WorkerProfileScreen extends StatelessWidget {
  final Map worker;

  const WorkerProfileScreen({super.key, required this.worker});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(worker["name"]),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 60,
              child: Icon(Icons.person, size: 50),
            ),

            const SizedBox(height: 20),

            Text(
              worker["name"],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text("⭐ Rating: ${worker["rating"]}"),

            const SizedBox(height: 10),

            Text("Jobs completed: ${worker["jobs"]}"),

            const SizedBox(height: 10),

            Text(
              "Service Price: ₹${worker["price"]}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Book Now"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingScreen(worker: worker),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}