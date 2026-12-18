import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/doctor.dart';
import 'appointments_screen.dart';
import 'booking_screen.dart';
import 'login_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
late Future<List<Doctor>> _doctorsFuture;

@override
void didChangeDependencies() {
super.didChangeDependencies();
_loadDoctors();
}

void _loadDoctors() {
_doctorsFuture = ServiceScope.of(context).api.fetchDoctors();
}

@override
Widget build(BuildContext context) {
final auth = ServiceScope.of(context).auth;
final email = auth.currentEmail ?? '';

return Scaffold(
appBar: AppBar(
title: const Text('Doctors'),
actions: [
IconButton(
key: K.openAppointments,
icon: const Icon(Icons.calendar_today),
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
);
},
),
IconButton(
key: K.logout,
icon: const Icon(Icons.logout),
onPressed: () async {
await auth.signOut();
if (!context.mounted) return;
Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (_) => const LoginScreen()),
);
},
),
],
),
body: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(
padding: const EdgeInsets.all(16.0),
child: Text(
'Hello, $email',
key: K.greeting,
style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
),
),
Expanded(
child: FutureBuilder<List<Doctor>>(
future: _doctorsFuture,
builder: (context, snapshot) {
if (snapshot.connectionState == ConnectionState.waiting) {
return const Center(
child: CircularProgressIndicator(key: K.doctorsLoading),
);
} else if (snapshot.hasError) {
return Center(
child: Padding(
padding: const EdgeInsets.all(24.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
'Failed to load doctors.\n${snapshot.error}',
key: K.doctorsError,
textAlign: TextAlign.center,
style: const TextStyle(color: Colors.red),
),
const SizedBox(height: 16),
ElevatedButton(
onPressed: () {
setState(() {
_loadDoctors();
});
},
child: const Text('Retry'),
),
],
),
),
);
} else if (!snapshot.hasData || snapshot.data!.isEmpty) {
return const Center(child: Text('No doctors found.'));
}

final doctors = snapshot.data!;
return ListView.builder(
itemCount: doctors.length,
itemBuilder: (context, index) {
final doctor = doctors[index];
return Card(
key: K.doctorCard(doctor.id),
child: ListTile(
title: Text(
doctor.name,
style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
),
subtitle: Text(
  '${doctor.city}\n${doctor.phone}',
  style: const TextStyle(fontSize: 14, color: Color(0xFF757575)),
),
  isThreeLine: true,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingScreen(
          doctorId: doctor.id,
          doctorName: doctor.name,
          city: doctor.city,
        ),
      ),
    );
  },
),
);
},
);
},
),
),
],
),
);
}
}

