import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrBarangScreen extends StatelessWidget {
  final Map<String, dynamic> dataBarang = {
    "id": "BRG001",
    "nama": "Laptop Lenovo",
    "kategori": "Elektronik",
    "lokasi": "Gudang A",
  };

  @override
  Widget build(BuildContext context) {
    String qrData = jsonEncode(dataBarang);

    return Scaffold(
      appBar: AppBar(title: Text('QR Code Barang'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            QrImageView(data: qrData, size: 250, version: QrVersions.auto),
            SizedBox(height: 20),
            Text('ID: ${dataBarang["id"]}', style: TextStyle(fontSize: 16)),
            Text('Nama: ${dataBarang["nama"]}', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
