import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

import '../models/api.dart';
import '../models/msiswa.dart';
import 'edit.dart';

class DetailSiswa extends StatefulWidget {
  final Map siswa;

  const DetailSiswa(this.siswa, {super.key});

  @override
  State<DetailSiswa> createState() => _DetailSiswaState();
}

class _DetailSiswaState extends State<DetailSiswa> {

  void deleteSiswa(BuildContext context) async {
    try {
      http.Response response = await http.post(
        Uri.parse(BaseUrl.hapus),
        body: {
          "id": widget.siswa['id'].toString(),
        },
      );

      print("RESPONSE DELETE: ${response.body}");

      final data = json.decode(response.body);

      if (data['status'] == true) {
        Fluttertoast.showToast(
          msg: "Data siswa berhasil dihapus",
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        Navigator.of(context)
            .pushNamedAndRemoveUntil('/', (route) => false);
      } else {
        Fluttertoast.showToast(
          msg: data['message'] ?? "Gagal menghapus data siswa",
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      print("ERROR DELETE: $e");
      Fluttertoast.showToast(
        msg: "Tidak bisa terhubung ke server",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  void confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Konfirmasi"),
          content: const Text("Apakah yakin ingin menghapus data siswa ini?"),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: const Text("Batal"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Hapus"),
              onPressed: () {
                Navigator.pop(context);
                deleteSiswa(this.context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    SiswaModel siswa = SiswaModel(
      id: int.parse(widget.siswa['id'].toString()),
      nis: widget.siswa['nis'],
      nama: widget.siswa['nama'],
      tplahir: widget.siswa['tplahir'],
      tglahir: widget.siswa['tglahir'],
      kelamin: widget.siswa['kelamin'],
      agama: widget.siswa['agama'],
      alamat: widget.siswa['alamat'],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Siswa"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => confirmDelete(context),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "NIS",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.nis,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),

              const Text(
                "Nama",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.nama,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),

              const Text(
                "Tempat Lahir",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.tplahir,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),

              const Text(
                "Tanggal Lahir",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.tglahir,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),

              const Text(
                "Jenis Kelamin",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.kelamin,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),

              const Text(
                "Agama",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.agama,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),

              const Text(
                "Alamat",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                siswa.alamat,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.edit),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) => EditSiswa(siswa: siswa),
            ),
          );
        },
      ),
    );
  }
}