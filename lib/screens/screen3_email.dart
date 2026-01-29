import 'package:flutter/material.dart';

class EmailScreen extends StatefulWidget {
  const EmailScreen({super.key});

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  String result = "";

  void checkEmail() {
    String email = _emailController.text;
    bool valid = RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);

    setState(() {
      result = valid ? "Email hợp lệ ✅" : "Email không hợp lệ ❌";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.email, size: 50, color: Colors.purple),
                const SizedBox(height: 10),
                const Text(
                  "Kiểm tra Email",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: "example@gmail.com",
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: checkEmail,
                    child: const Text("Kiểm tra"),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  result,
                  style: const TextStyle(fontSize: 18, color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
