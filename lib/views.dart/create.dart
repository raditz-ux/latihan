import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/api.dart';

class CreateSiswa extends StatefulWidget {
  const CreateSiswa({super.key});

  @override
  State<CreateSiswa> createState() => _CreateSiswaState();
}

class _CreateSiswaState extends State<CreateSiswa> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nisController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController tplahirController = TextEditingController();
  final TextEditingController tglahirController = TextEditingController();
  final TextEditingController kelaminController = TextEditingController();
  final TextEditingController agamaController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  bool isLoading = false;

  Future<void> createSiswa() async {
    setState(() => isLoading = true);

    final response = await http.post(
      Uri.parse(BaseUrl.tambah),
      body: {
        "nis": nisController.text,
        "nama": namaController.text,
        "tplahir": tplahirController.text,
        "tglahir": tglahirController.text,
        "kelamin": kelaminController.text,
        "agama": agamaController.text,
        "alamat": alamatController.text,
      },
    );

    setState(() => isLoading = false);

    final data = json.decode(response.body);

    if (data['status'] == true) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'] ?? "Gagal menambahkan data")),
      );
    }
  }

  @override
  void dispose() {
    nisController.dispose();
    namaController.dispose();
    tplahirController.dispose();
    tglahirController.dispose();
    kelaminController.dispose();
    agamaController.dispose();
    alamatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Siswa"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.all(16),
          ),
          onPressed: isLoading
              ? null
              : () {
                  if (formKey.currentState!.validate()) {
                    createSiswa();
                  }
                },
          child: isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  "SIMPAN",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _input(nisController, "NIS"),
                _input(namaController, "Nama"),
                _input(tplahirController, "Tempat Lahir"),
                _input(tglahirController, "Tanggal Lahir (YYYY-MM-DD)"),
                _input(kelaminController, "Jenis Kelamin"),
                _input(agamaController, "Agama"),
                _input(alamatController, "Alamat", maxLines: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? "$label tidak boleh kosong" : null,
      ),
    );
  }
}
