import 'package:flutter/material.dart';

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text("Відновлення паролю")),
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
                const Icon(Icons.lock_reset, size: 120),
              ),
              const SizedBox(height: 20),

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

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    showDialog(
                      context: context,
                      builder: (ctx) => const AlertDialog(
                        title: Text("Успіх"),
                        content: Text("Інструкції надіслано на пошту"),
                      ),
                    );
                  }
                },
                child: const Text("Скинути пароль"),
              ),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Назад"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}