import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  late Future<List<Appointment>> _appointmentsFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadAppointments();
  }

  void _loadAppointments() {
    _appointmentsFuture = ServiceScope.of(context).store.getAll();
  }

  Future<void> _deleteAppointment(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Appointment'),
        content: const Text('Are you sure you want to delete this appointment?'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ServiceScope.of(context).store.delete(id);
      setState(() {
        _loadAppointments();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Appointments')),
      body: FutureBuilder<List<Appointment>>(
        future: _appointmentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final appointments = snapshot.data ?? [];
          if (appointments.isEmpty) {
            return const Center(
              child: Text(
                'No bookings yet.',
                key: K.emptyAppointments,
                style: TextStyle(fontSize: 16, color: Color(0xFF757575)),
              ),
            );
          }

          return ListView.builder(
            itemCount: appointments.length,
            itemBuilder: (context, index) {
              final appt = appointments[index];
              final id = appt.id ?? index;
              return Card(
                key: K.appointmentCard(id),
                child: ListTile(
                  title: Text(
                    appt.doctorName,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Patient: ${appt.patientName}\nDate: ${appt.date} at ${appt.time}\nPhone: ${appt.phone}',
                    style: const TextStyle(fontSize: 14, color: Color(0xFF757575)),
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    key: K.appointmentDelete(id),
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: appt.id != null ? () => _deleteAppointment(appt.id!) : null,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

