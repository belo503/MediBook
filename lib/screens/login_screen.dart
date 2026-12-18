import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../contract/services.dart';
import 'doctors_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
final _emailController = TextEditingController();
final _passwordController = TextEditingController();
String? _errorMessage;
bool _isLoading = false;

@override
void initState() {
super.initState();
WidgetsBinding.instance.addPostFrameCallback((_) {
_checkAutoLogin();
});
}

void _checkAutoLogin() {
if (!mounted) return;
final auth = ServiceScope.of(context).auth;
if (auth.currentEmail != null) {
Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (_) => const DoctorsScreen()),
);
}
}

@override
void dispose() {
_emailController.dispose();
_passwordController.dispose();
super.dispose();
}

Future<void> _handleAuth(bool isSignIn) async {
setState(() {
_isLoading = true;
_errorMessage = null;
});
try {
final auth = ServiceScope.of(context).auth;
final email = _emailController.text.trim();
final password = _passwordController.text.trim();
if (isSignIn) {
await auth.signIn(email, password);
} else {
await auth.register(email, password);
}
if (!mounted) return;
Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (_) => const DoctorsScreen()),
);
} on AuthFailure catch (e) {
setState(() {
_errorMessage = e.message;
});
} catch (e) {
setState(() {
_errorMessage = e.toString();
});
} finally {
if (mounted) {
setState(() {
_isLoading = false;
});
}
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('MediBook')),
body: Center(
child: SingleChildScrollView(
padding: const EdgeInsets.all(24.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Icon(Icons.local_hospital, size: 64, color: Color(0xFF00897B)),
const SizedBox(height: 12),
const Text(
'MediBook',
style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF00897B)),
),
const SizedBox(height: 8),
const Text(
'Student ID: 2101775',
style: TextStyle(fontSize: 14, color: Colors.grey),
),
const SizedBox(height: 24),
if (_errorMessage != null)
Padding(
padding: const EdgeInsets.only(bottom: 16.0),
child: Text(
  _errorMessage!,
  key: K.loginError,
  style: const TextStyle(color: Colors.red),
  textAlign: TextAlign.center,
),
),
  TextField(
    key: K.email,
    controller: _emailController,
    decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
    keyboardType: TextInputType.emailAddress,
  ),
  const SizedBox(height: 16),
  TextField(
    key: K.password,
    controller: _passwordController,
    obscureText: true,
    decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
  ),
  const SizedBox(height: 24),
  if (_isLoading)
    const CircularProgressIndicator()
  else ...[
    ElevatedButton(
      key: K.signIn,
      onPressed: () => _handleAuth(true),
      child: const Text('Sign in'),
    ),
    const SizedBox(height: 12),
    OutlinedButton(
      key: K.register,
      onPressed: () => _handleAuth(false),
      child: const Text('Create account'),
    ),
  ],
],
),
),
),
);
}
}
