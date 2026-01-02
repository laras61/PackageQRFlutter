import 'package:flutter/material.dart';
import '../models/barang.dart';

class ModalTambahBarang extends StatefulWidget {
  final Function(Barang) onTambah;

  const ModalTambahBarang({super.key, required this.onTambah});

  @override
  State<ModalTambahBarang> createState() => _ModalTambahBarangState();
}

class _ModalTambahBarangState extends State<ModalTambahBarang> {
  final idC = TextEditingController();
  final namaC = TextEditingController();
  final kategoriC = TextEditingController();
  final hargaC = TextEditingController();
  final stokC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        20,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Tambah Barang",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _input(idC, "ID Barang"),
          _input(namaC, "Nama Barang"),
          _input(kategoriC, "Kategori"),
          _input(hargaC, "Harga", keyboard: TextInputType.number),
          _input(stokC, "Stok", keyboard: TextInputType.number),

          const SizedBox(height: 20),
          ElevatedButton.icon(
            icon: Icon(Icons.save),
            label: Text("Simpan"),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              widget.onTambah(
                Barang(
                  id: idC.text,
                  nama: namaC.text,
                  kategori: kategoriC.text,
                  harga: int.parse(hargaC.text),
                  stok: int.parse(stokC.text),
                ),
              );
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _input(
    TextEditingController c,
    String label, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
