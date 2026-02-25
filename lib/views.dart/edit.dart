import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

import '../models/api.dart';
import '../models/msiswa.dart';

class EditSiswa extends StatefulWidget {
  final SiswaModel siswa;

  const EditSiswa({super.key, required this.siswa});

  @override
  State<EditSiswa> createState() => _EditSiswaState();
}

class _EditSiswaState extends State<EditSiswa> {
  late TextEditingController nisController;
  late TextEditingController namaController;
  late TextEditingController tplahirController;
  late TextEditingController tglahirController;
  late TextEditingController kelaminController;
  late TextEditingController agamaController;
  late TextEditingController alamatController;

  @override
  void initState() {
    super.initState();
    nisController = TextEditingController(text: widget.siswa.nis);
    namaController = TextEditingController(text: widget.siswa.nama);
    tplahirController = TextEditingController(text: widget.siswa.tplahir);
    tglahirController = TextEditingController(text: widget.siswa.tglahir);
    kelaminController = TextEditingController(text: widget.siswa.kelamin);
    agamaController = TextEditingController(text: widget.siswa.agama);
    alamatController = TextEditingController(text: widget.siswa.alamat);
  }

  Future<void> updateSiswa() async {
    try {
      final response = await http.post(
        Uri.parse(BaseUrl.edit),
        body: {
          "id": widget.siswa.id.toString(),
          "nis": nisController.text,
          "nama": namaController.text,
          "tplahir": tplahirController.text,
          "tglahir": tglahirController.text,
          "kelamin": kelaminController.text,
          "agama": agamaController.text,
          "alamat": alamatController.text,
        },
      );

      print("RESPONSE EDIT: ${response.body}"); 

      final data = json.decode(response.body);

      if (data['status'] == true) {
        Fluttertoast.showToast(
          msg: "Data berhasil diperbarui",
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );
        Navigator.pop(context, true);
      } else {
        Fluttertoast.showToast(
          msg: data['message'] ?? "Gagal update data",
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      print("ERROR UPDATE: $e");
      Fluttertoast.showToast(
        msg: "Tidak bisa terhubung ke server",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Siswa")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nisController, decoration: const InputDecoration(labelText: "NIS")),
              TextField(controller: namaController, decoration: const InputDecoration(labelText: "Nama")),
              TextField(controller: tplahirController, decoration: const InputDecoration(labelText: "Tempat Lahir")),
              TextField(controller: tglahirController, decoration: const InputDecoration(labelText: "Tanggal Lahir")),
              TextField(controller: kelaminController, decoration: const InputDecoration(labelText: "Jenis Kelamin")),
              TextField(controller: agamaController, decoration: const InputDecoration(labelText: "Agama")),
              TextField(controller: alamatController, decoration: const InputDecoration(labelText: "Alamat"), maxLines: 3),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: updateSiswa,
                child: const Text("SIMPAN"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
