import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/msiswa.dart';
import '../models/api.dart';
import 'edit.dart';
import 'create.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<SiswaModel>> sw;

  @override
  void initState() {
    super.initState();
    sw = getSwList();
  }

  Future<List<SiswaModel>> getSwList() async {
  final response = await http.get(Uri.parse(BaseUrl.data));

  if (response.statusCode == 200) {
    final result = json.decode(response.body);

    if (result['status'] == true) {
      return SiswaModel.fromJsonList(result['data']);
    } else {
      return [];
    }
  } else {
    throw Exception('Gagal mengambil data');
  }
}

  Future<void> deleteSiswa(int id) async {
    final response = await http.post(
      Uri.parse(BaseUrl.hapus),
      body: {'id': id.toString()},
    );

    final result = json.decode(response.body);

    if (result['status'] == true) {
      setState(() {
        sw = getSwList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Data Siswa'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: FutureBuilder<List<SiswaModel>>(
        future: sw,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Data kosong'));
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final siswa = data[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.person),

                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditSiswa(siswa: siswa),
                      ),
                    );

                    if (result == true) {
                      setState(() {
                        sw = getSwList();
                      });
                    }
                  },

                  title: Text(
                    siswa.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('NIS : ${siswa.nis}'),
                      Text('TTL : ${siswa.tplahir}, ${siswa.tglahir}'),
                      Text('Kelamin : ${siswa.kelamin}'),
                      Text('Agama : ${siswa.agama}'),
                      Text('Alamat : ${siswa.alamat}'),
                    ],
                  ),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Hapus Data'),
                          content: const Text('Yakin ingin menghapus data ini?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Batal'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                deleteSiswa(siswa.id);
                              },
                              child: const Text(
                                'Hapus',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CreateSiswa()),
          );

          if (result == true) {
            setState(() {
              sw = getSwList();
            });
          }
        },
      ),
    );
  }
}
