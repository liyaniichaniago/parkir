import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:parkir/navigator/navigator_screen.dart';
import 'package:parkir/providers/get_token.dart';
import 'package:parkir/services/history_service.dart';
import 'package:parkir/widget/custom_textfiled.dart';
import 'package:provider/provider.dart';

class PesanScreen extends StatefulWidget {
  final int locationId;
  final String imageUrl;
  final String title;
  final String lokasi;
  final String name;
  final int userId;
  final String noHp;

  const PesanScreen({
    Key? key,
    required this.locationId,
    required this.imageUrl,
    required this.title,
    required this.lokasi,
    required this.name,
    required this.userId,
    required this.noHp,
  }) : super(key: key);

  @override
  State<PesanScreen> createState() => _PesanScreenState();
}

class _PesanScreenState extends State<PesanScreen> {
  late String namaValue;
  late String lokasiValue;
  late String nameUserValue;
  late String noHpValue;

  TextEditingController lamaParkirController = TextEditingController();
  TextEditingController tanggalController = TextEditingController();
  TextEditingController nomerYController = TextEditingController();
  TextEditingController warnaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    namaValue = widget.title;
    lokasiValue = widget.lokasi;
    nameUserValue = widget.name;
    noHpValue = widget.noHp;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text("Pesan Tiket ${widget.userId}"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              CustomTextFil(
                readOnly: true,
                initialValue: namaValue,
                hintText: "Lokasi1",
                labelText: "Lokasi1",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                readOnly: true,
                initialValue: lokasiValue,
                hintText: "Lokasi1",
                labelText: "Lokasi1",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                readOnly: true,
                initialValue: nameUserValue,
                hintText: "Nama",
                labelText: "Nama",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                controller: lamaParkirController,
                hintText: "Lama Parkir",
                labelText: "Lama Parkir",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                controller: tanggalController,
                hintText: "Tanggal",
                labelText: "Tanggal",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                controller: nomerYController,
                hintText: "Plat Nomor",
                labelText: "Plat Nomor",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                readOnly: true,
                initialValue: noHpValue,
                hintText: "Nomor Hp",
                labelText: "Nomor Hp",
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFil(
                controller: warnaController,
                hintText: "Warna Kendaraan",
                labelText: "Warna Kendaraan",
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  await HistoryService(context).createHistory(
                    widget.userId,
                    widget.locationId,
                    int.parse(lamaParkirController.text),
                    tanggalController.text,
                    warnaController.text,
                    nomerYController.text,
                  );
                  navigator.push(
                    MaterialPageRoute(
                      builder: (context) {
                        return NavigatorScreen();
                      },
                    ),
                  );
                  // ignore: use_build_context_synchronously
                },
                child: const Text('Berhasil Memesan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
