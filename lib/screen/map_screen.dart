// ignore_for_file: unused_local_variable, avoid_print

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
import 'package:lottie/lottie.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  //dapatkan Control peta untuk mengakses peta
  final Map<String, maps.Marker> _markers = {};
  final Completer<maps.GoogleMapController> _googleMapController = Completer();
  maps.CameraPosition? _cameraPosition;
  late maps.LatLng _draggedLatlng;
  late maps.LatLng _defaultLatLng;

  @override
  void initState() {
    _init();
    super.initState();
  }

  _init() {
    //set default latlng for camera position
    _defaultLatLng = const maps.LatLng(11, 104);
    _draggedLatlng = _defaultLatLng;
    _cameraPosition = maps.CameraPosition(
      target: _defaultLatLng,
      zoom: 17.5, //nomor view map
    );
    //peta akan dialihkan ke lokasi saya saat ini saat dimuat
    _gotoUserCurrentPosition();
    // Tambahkan kode untuk mengambil data dari koleksi "letak"
    _fetchFirebaseData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      //dapatkan tombol float untuk mengklik dan pergi ke lokasi saat ini
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(15.0),
        child: FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 236, 32, 40),
          onPressed: () {
            _gotoUserCurrentPosition();
          },
          child: const Icon(Icons.location_on),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Stack(
      children: [
        _getmap(),
        _getCustomPin(),
      ],
    );
  }

  //google map mengharuskan kita menginisialisasi posisi kamera
  Widget _getmap() {
    return maps.GoogleMap(
      initialCameraPosition: _cameraPosition!,
      mapType: maps.MapType.normal,
      onCameraIdle: () {
        //fungsi ini akan aktif saat pengguna berhenti menyeret peta
        //setiap kali pengguna menarik dan menghentikannya akan menampilkan alamat
        _getAddress(_draggedLatlng);
      },
      onCameraMove: (cameraPosition) {
        //fungsi ini akan terpicu ketika pengguna terus menyeret peta
        //setiap kali pengguna menyeret ini akan mendapatkan nilai latlng
        _draggedLatlng = cameraPosition.target;
      },
      onMapCreated: (maps.GoogleMapController controller) {
        //fungsi ini akan terpicu saat peta terisi penuh
        if (!_googleMapController.isCompleted) {
          //atur pengontrol ke peta google saat sudah terisi penuh
          _googleMapController.complete(controller);
        }
      },
      markers: _markers.values.toSet(),
    ); //menginisialisasi posisi kamera untuk peta
  }

  Widget _getCustomPin() {
    return Center(
      child: SizedBox(
        width: 150,
        child: Lottie.asset("assets/anim/pin.json"),
      ),
    );
  }

  //dapatkan alamat dari pin yang diseret
  Future _getAddress(maps.LatLng position) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark address = placemarks[0];
        String addresStr =
            "${address.street}, ${address.locality}, ${address.administrativeArea}, ${address.country}";
        setState(() {});
      } else {
        setState(() {});
      }
    } catch (e) {
      print("Error retrieving address: $e");
      setState(() {});
    }
  }

  //dapatkan lokasi pengguna saat ini dan atur kamera peta ke lokasi itu
  Future _gotoUserCurrentPosition() async {
    Position currentPosition = await _determineUserCurrentPosition();
    _gotoSpecificPosition(
        maps.LatLng(currentPosition.latitude, currentPosition.longitude));
  }

  //pergi ke posisi tertentu dengan latlng
  Future _gotoSpecificPosition(maps.LatLng position) async {
    maps.GoogleMapController mapController = await _googleMapController.future;
    mapController.animateCamera(
      maps.CameraUpdate.newCameraPosition(
        maps.CameraPosition(
          target: position,
          zoom: 17.5,
        ),
      ),
    );
    //setiap kali kami menyeret pin, itu akan mencantumkan alamat di sini
    await _getAddress(position);
  }

  Future _determineUserCurrentPosition() async {
    LocationPermission locationPermission;
    bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    //periksa apakah pengguna mengaktifkan layanan untuk izin lokasi
    if (!isLocationServiceEnabled) {
      print("user don't enable location permission");
    }

    locationPermission = await Geolocator.checkPermission();

    //periksa apakah pengguna menolak lokasi dan coba lagi meminta izin
    if (locationPermission == LocationPermission.denied) {
      locationPermission = await Geolocator.requestPermission();
      if (locationPermission == LocationPermission.denied) {
        print("user denied location permission");
      }
    }

    //periksa apakah pengguna menolak izin selamanya
    if (locationPermission == LocationPermission.deniedForever) {
      print("user denied permission forever");
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best);
  }

  void _fetchFirebaseData() {
    FirebaseFirestore.instance.collection('letak').get().then((snapshot) {
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data();
        double latitude = data['latitude'];
        double longitude = data['longitude'];
        String markerId = doc.id;
        String title = data['nama'];
        String snippet = data['lokasi'];

        addMarker(markerId, maps.LatLng(latitude, longitude), title, snippet);
      }
    });
  }

  addMarker(
      String id, maps.LatLng location, String title, String snippet) async {
    var markerIcon = await maps.BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(),
      "assets/images/logo.png",
    );
    var marker = maps.Marker(
      markerId: maps.MarkerId(id),
      position: location,
      infoWindow: maps.InfoWindow(
        title: title,
        snippet: snippet,
      ),
      icon: markerIcon,
    );

    _markers[id] = marker;
    setState(() {});
  }
}
