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

