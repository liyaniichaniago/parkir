import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:parkir/model/riwayatfull_model.dart';
import 'package:parkir/widget/riwayat_full.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({Key? key}) : super(key: key);

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  Widget _listRiwayat(BoxConstraints constraints) {
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: FirebaseFirestore.instance
          .collection("riwayat")
          // .orderBy("time", descending: true)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          QuerySnapshot<Map<String, dynamic>> querySnapshot = snapshot.data!;
          List<QueryDocumentSnapshot<Map<String, dynamic>>> documents =
              querySnapshot.docs;

          // ubah data menjadi objek Riwayatfull
          List<Riwayatfull> riwayatfulls = documents
              .map((document) => Riwayatfull.fromJson(document.data()))
              .toList();

          return ListView.builder(
            shrinkWrap: true,
            physics: const AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: riwayatfulls.length, // jumlah item dari API
            itemBuilder: (context, index) {
              Riwayatfull riwayatfull = riwayatfulls[index];
              return RiwayatFullCard(
                lokasi: riwayatfull.lokasi,
                onAdd: () {
                  // ignore: avoid_print
                  print('Tombol tambah diklik');
                },
                lamaparkir: riwayatfull.lamaparkir,
                nama: riwayatfull.nama,
                plat: riwayatfull.plat,
                nometel: riwayatfull.nometel,
                tanggal: riwayatfull.tanggal,
                time: riwayatfull.time,
              );
            },
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text("Riwayat Screen"),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: _listRiwayat(constraints),
          );
        },
      ),
    );
  }
}
