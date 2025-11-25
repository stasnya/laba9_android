import 'package:flutter/material.dart';
import 'regscreen.dart';
import 'forgotscreen.dart';

class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text("Авторизація")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://placehold.co/150x150/fdd835/000000?text=Logo',
                height: 150,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.lock, size: 150),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: loginController,
                decoration: const InputDecoration(labelText: "Логін"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введіть логін';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Пароль"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введіть пароль';
                  }
                  if (value.length < 7) {
                    return 'Пароль має бути не менше 7 символів';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    showDialog(
                      context: context,
                      builder: (ctx) => const AlertDialog(
                        title: Text("Успіх"),
                        content: Text("Дані валідовані, вхід виконується..."),
                      ),
                    );
                  }
                },
                child: const Text("Увійти"),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegScreen()),
                  );
                },
                child: const Text("Створити акаунт"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ForgotScreen()),
                  );
                },
                child: const Text("Забули пароль?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}