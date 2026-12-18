import 'package:flutter/material.dart';

import 'contract/service_scope.dart';
import 'contract/services.dart';
import 'screens/login_screen.dart';
import 'theme.dart';

class MediBookApp extends StatelessWidget {
  const MediBookApp({
    super.key,
    required this.auth,
    required this.api,
    required this.store,
  });

  final AuthService auth;
  final DoctorApi api;
  final AppointmentStore store;

  @override
  Widget build(BuildContext context) {
    return ServiceScope(
      auth: auth,
      api: api,
      store: store,
      child: MaterialApp(
        title: 'MediBook',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const LoginScreen(),
      ),
    );
  }
}
