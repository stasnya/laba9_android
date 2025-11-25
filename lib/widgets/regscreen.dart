import 'package:flutter/material.dart';
import 'logscreen.dart';

class RegScreen extends StatelessWidget {
  const RegScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text("Реєстрація")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://placehold.co/150x150/fdd835/000000?text=Logo',
                height: 120,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person_add, size: 120),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: nameController,
                decoration:
                const InputDecoration(labelText: "Ім'я користувача"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введіть ім'я";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введіть Email';
                  }
                  if (!value.contains('@')) {
                    return 'Введіть коректний Email';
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
                        content: Text("Реєстрація успішна"),
                      ),
                    );
                  }
                },
                child: const Text("Зареєструватися"),
              ),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LogScreen()),
                  );
                },
                child: const Text("Назад до входу"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}