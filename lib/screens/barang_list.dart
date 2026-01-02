import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/barang.dart';
import '../widgets/modal_tambah_barang.dart';

class BarangListScreen extends StatefulWidget {
  const BarangListScreen({super.key});

  @override
  State<BarangListScreen> createState() => _BarangListScreenState();
}

class _BarangListScreenState extends State<BarangListScreen> {
  final List<Barang> barangList = [];

  void tambahBarang(Barang barang) {
    setState(() => barangList.add(barang));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Inventaris Barang",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            builder: (_) => ModalTambahBarang(onTambah: tambahBarang),
          );
        },
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Tambah Barang",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: barangList.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 15),
              itemCount: barangList.length,
              itemBuilder: (context, index) {
                final b = barangList[index];
                final qrData = jsonEncode({
                  "id": b.id,
                  "nama": b.nama,
                  "stok": b.stok,
                });
                return _buildBarangCard(b, qrData);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(child: Text("Belum ada data barang"));
  }

  Widget _buildBarangCard(Barang b, String qrData) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: () => _showQRDetail(b, qrData),
        leading: SizedBox(
          // Mengunci ukuran preview
          width: 50,
          height: 50,
          child: QrImageView(data: qrData, version: QrVersions.auto),
        ),
        title: Text(
          b.nama,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Stok: ${b.stok} | ID: ${b.id}"),
        trailing: const Icon(Icons.qr_code_2),
      ),
    );
  }

  void _showQRDetail(Barang b, String qrData) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Column(
          mainAxisSize: MainAxisSize.min, // Mencegah error 'no size'
          children: [
            Text(
              b.nama,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Membungkus QrImageView dengan Container bertinggi/lebar tetap
            SizedBox(
              width: 220,
              height: 220,
              child: Center(
                child: QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 200.0,
                  errorCorrectionLevel: QrErrorCorrectLevel.H,
                  gapless: true,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text("Kode: ${b.id}", style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Tutup",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
