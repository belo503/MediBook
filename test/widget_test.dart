import 'package:flutter_test/flutter_test.dart';
import 'package:medibook/app.dart';
import 'package:medibook/services/firebase_auth_service.dart';
import 'package:medibook/services/http_doctor_api.dart';
import 'package:medibook/data/sqflite_appointment_store.dart';

void main() {
  testWidgets('MediBookApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MediBookApp(
        auth: FirebaseAuthService(),
        api: HttpDoctorApi(),
        store: SqfliteAppointmentStore(),
      ),
    );
    expect(find.byType(MediBookApp), findsOneWidget);
  });
}
