import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class AppForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController nisController;
  final TextEditingController namaController;
  final TextEditingController tempatController;
  final TextEditingController tgController;
  final TextEditingController kelaminController;
  final TextEditingController agamaController;
  final TextEditingController alamatController;

  const AppForm({
    super.key,
    required this.formKey,
    required this.nisController,
    required this.namaController,
    required this.tempatController,
    required this.tgController,
    required this.kelaminController,
    required this.agamaController,
    required this.alamatController,
  });

  @override
  State<AppForm> createState() => AppFormState();
}

class AppFormState extends State<AppForm> {
  String? _kelamin;
  String? _agama;

  final List<String> itemsAgama = [
    'Islam',
    'Katolik',
    'Protestan',
    'Hindu',
    'Budha',
    'Khonghucu',
    'Kepercayaan',
  ];

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          txtNis(),
          const SizedBox(height: 12),
          txtNama(),
          const SizedBox(height: 12),
          txtTempat(),
          const SizedBox(height: 12),
          txtTanggal(),
          const SizedBox(height: 12),
          txtKelamin(),
          const SizedBox(height: 12),
          txtAgama(),
          const SizedBox(height: 12),
          txtAlamat(),
        ],
      ),
    );
  }


  Widget txtNis() {
    return TextFormField(
      controller: widget.nisController,
      decoration: _decoration("NIS", Icons.badge),
      validator: (value) =>
          value == null || value.isEmpty ? "Masukkan NIS Anda" : null,
    );
  }

  Widget txtNama() {
    return TextFormField(
      controller: widget.namaController,
      decoration: _decoration("Nama", Icons.person),
      validator: (value) =>
          value == null || value.isEmpty ? "Masukkan Nama Anda" : null,
    );
  }

  Widget txtTempat() {
    return TextFormField(
      controller: widget.tempatController,
      decoration: _decoration("Tempat Lahir", Icons.location_city),
      validator: (value) =>
          value == null || value.isEmpty ? "Masukkan Tempat Lahir Anda" : null,
    );
  }

  Widget txtTanggal() {
    return TextFormField(
      controller: widget.tgController,
      readOnly: true,
      decoration: _decoration("Tanggal Lahir", Icons.calendar_today),
      onTap: () async {
        DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );

        if (picked != null) {
          widget.tgController.text =
              DateFormat('yyyy-MM-dd').format(picked);
        }
      },
      validator: (value) => value == null || value.isEmpty
          ? "Masukkan Tanggal Lahir Anda"
          : null,
    );
  }


  Widget txtKelamin() {
    return DropdownButtonFormField2<String>(
      value: _kelamin,
      decoration: _decoration("Jenis Kelamin", Icons.wc),
      hint: const Text("Pilih Jenis Kelamin"),
      items: const [
        DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
        DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
      ],
      onChanged: (value) {
        setState(() {
          _kelamin = value;
          widget.kelaminController.text = value ?? '';
        });
      },
      validator: (value) =>
          value == null ? "Silakan Pilih Jenis Kelamin" : null,
    );
  }

  Widget txtAgama() {
    return DropdownButtonFormField2<String>(
      value: _agama,
      decoration: _decoration("Agama", Icons.menu_book),
      hint: const Text("Pilih Agama"),
      items: itemsAgama
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            ),
          )
          .toList(),
      onChanged: (value) {
        setState(() {
          _agama = value;
          widget.agamaController.text = value ?? '';
        });
      },
      validator: (value) =>
          value == null ? "Silakan Pilih Agama" : null,
    );
  }

  Widget txtAlamat() {
    return TextFormField(
      controller: widget.alamatController,
      maxLines: 2,
      decoration: _decoration("Alamat", Icons.location_on),
      validator: (value) =>
          value == null || value.isEmpty ? "Masukkan Alamat Anda" : null,
    );
  }


  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
}
