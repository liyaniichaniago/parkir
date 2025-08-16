// ignore_for_file: camel_case_types, prefer_typing_uninitialized_variables, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:parkir/model/history_model.dart';
import 'package:parkir/model/location_model.dart';
import 'package:parkir/screen/login_screen.dart';
import 'package:parkir/services/history_service.dart';
import 'package:parkir/services/location_service.dart';
import 'package:parkir/util/images.dart';
import 'package:parkir/widget/custom_category_car.dart';
import '../widget/appbar.dart';
import '../widget/custom_category.dart';
import '../widget/lokasi_card.dart';
import '../widget/riwayat_cart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Widget _listParkir() {
    return FutureBuilder<List<LocationModel>>(
      future: LocationService().getLocation(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final locationData = snapshot.data;
          return SizedBox(
            height: 230,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: snapshot.data!.length, //jumlah item dari api
              itemBuilder: (context, index) {
                return LokasiCard(
                  id: locationData![index].id,
                  imageUrl: locationData[index].imageUrl,
                  title: locationData[index].name,
                  lokasi: locationData[index].location,
                  onAdd: () {
                    print('Tombol tambah diklik');
                  },
                );
              },
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _listRiwayat() {
    return FutureBuilder<List<HistoryModel>>(
      future: HistoryService(context).getHistory(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final locationData = snapshot.data;
          return SizedBox(
            width: 400,
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: snapshot.data!.length, //jumlah item dari api
              itemBuilder: (context, index) {
                return RiwayatCard(
                  lokasi: locationData![index].date,
                  onAdd: () {
                    print('Tombol tambah diklik');
                  },
                  lamaparkir: locationData[index].duration,
                  nama: locationData[index].location.name,
                  plat: locationData[index].numberPlate,
                );
              },
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _categoryButton() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: ScrollController(),
      child: Row(
        children: [
          IconCar(
            icon: Icons.car_crash_outlined,
            text: 'Mobil',
            onTap: () {},
          ),
          IconTextCard(
            icon: Icons.motorcycle_outlined,
            text: 'Motor',
            onTap: () {},
          ),
          IconTextCard(
            icon: Icons.pedal_bike_outlined,
            text: 'Sepedah',
            onTap: () {},
          ),
          IconTextCard(
            icon: Icons.fire_truck_outlined,
            text: 'Truck',
            onTap: () {},
          ),
          IconTextCard(
            icon: Icons.bus_alert_outlined,
            text: 'Tranpotasi',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        title: const AppbarDash(),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return LoginScreen();
              }));
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.logout,
                  color: Theme.of(context).splashColor,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 150,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          Images.bg,
                        ),
                        fit: BoxFit.cover,
                      ),
                      color: Colors.black,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          " Selamat Datang User",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              _categoryButton(),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Semua Parkir",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text("Lihat Semua"),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              _listParkir(),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Riwayat Parkir",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text("Lihat Semua"),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              _listRiwayat()
            ],
          ),
        ),
      ),
    );
  }
}
