import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';
import '../utils/validators.dart';
import 'appointments_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.city,
  });

  final int doctorId;
  final String doctorName;
  final String city;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
final _formKey = GlobalKey<FormState>();
final _patientNameController = TextEditingController();
final _phoneController = TextEditingController();
final _dateController = TextEditingController();
final _timeController = TextEditingController();

@override
void dispose() {
_patientNameController.dispose();
_phoneController.dispose();
_dateController.dispose();
_timeController.dispose();
super.dispose();
}

Future<void> _pickDate() async {
final picked = await showDatePicker(
context: context,
initialDate: DateTime.now(),
firstDate: DateTime(2020),
lastDate: DateTime(2030),
);
if (picked != null) {
setState(() {
_dateController.text = picked.toIso8601String().split('T')[0];
});
}
}

Future<void> _pickTime() async {
final picked = await showTimePicker(
context: context,
initialTime: TimeOfDay.now(),
);
if (picked != null) {
if (!mounted) return;
final hours = picked.hour.toString().padLeft(2, '0');
final minutes = picked.minute.toString().padLeft(2, '0');
setState(() {
_timeController.text = '$hours:$minutes';
});
}
}

Future<void> _confirmBooking() async {
if (_formKey.currentState?.validate() ?? false) {
final store = ServiceScope.of(context).store;
final auth = ServiceScope.of(context).auth;

final appointment = Appointment(
doctorId: widget.doctorId,
doctorName: widget.doctorName,
patientName: _patientNameController.text.trim(),
phone: _phoneController.text.trim(),
date: _dateController.text.trim(),
time: _timeController.text.trim(),
userEmail: auth.currentEmail ?? '',
);

await store.insert(appointment);

if (!mounted) return;
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text('Booking saved')),
);

Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
);
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Book Appointment')),
body: Padding(
padding: const EdgeInsets.all(16.0),
child: Form(
  key: _formKey,
  child: ListView(
    children: [
      Card(
        key: K.bookingDoctorCard,
        color: const Color(0xFFE0F2F1),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.doctorName,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                widget.city,
                style: const TextStyle(fontSize: 14, color: Color(0xFF757575)),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      TextFormField(
        key: K.patientName,
        controller: _patientNameController,
        decoration: const InputDecoration(labelText: 'Patient Name', border: OutlineInputBorder()),
        validator: validatePatientName,
      ),
      const SizedBox(height: 16),
      TextFormField(
        key: K.phone,
        controller: _phoneController,
        decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder()),
        keyboardType: TextInputType.phone,
        validator: validatePhone,
      ),
      const SizedBox(height: 16),
      TextFormField(
        key: K.date,
        controller: _dateController,
        readOnly: true,
        decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder()),
        onTap: _pickDate,
        validator: validateDate,
      ),
      const SizedBox(height: 16),
      TextFormField(
        key: K.time,
        controller: _timeController,
        readOnly: true,
        decoration: const InputDecoration(labelText: 'Time', border: OutlineInputBorder()),
        onTap: _pickTime,
        validator: validateTime,
      ),
      const SizedBox(height: 24),
      ElevatedButton(
        key: K.confirm,
        onPressed: _confirmBooking,
        child: const Text('Confirm booking'),
      ),
    ],
  ),
),
),
);
}
}

