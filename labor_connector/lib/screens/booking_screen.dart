import 'package:flutter/material.dart';

class BookingScreen extends StatefulWidget {
  final Map worker;

  const BookingScreen({super.key, required this.worker});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<void> pickDate() async {

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> pickTime() async {

    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirm Booking"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Booking with ${widget.worker["name"]}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text("Service charge: ₹${widget.worker["price"]}"),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: pickDate,
              child: const Text("Select Date"),
            ),

            const SizedBox(height: 10),

            Text(
              selectedDate == null
                  ? "No date selected"
                  : "Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: pickTime,
              child: const Text("Select Time"),
            ),

            const SizedBox(height: 10),

            Text(
              selectedTime == null
                  ? "No time selected"
                  : "Time: ${selectedTime!.format(context)}",
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Confirm Booking"),
                onPressed: () {

                  if (selectedDate == null || selectedTime == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select date and time"),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Booking Confirmed!"),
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