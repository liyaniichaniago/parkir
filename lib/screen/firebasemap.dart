// import 'dart:async';

// import 'package:custom_info_window/custom_info_window.dart';
// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
// import 'package:lottie/lottie.dart';

// class CekScreen extends StatefulWidget {
//   const CekScreen({Key? key}) : super(key: key);

//   @override
//   State<CekScreen> createState() => _CekScreenState();
// }

// class _CekScreenState extends State<CekScreen> {
//   //dapatkan Control peta untuk mengakses peta

//   late maps.GoogleMapController _mapController;
//   Map<String, maps.Marker> _markers = {};
//   Completer<maps.GoogleMapController> _googleMapController = Completer();
//   maps.CameraPosition? _cameraPosition;
//   late maps.LatLng _draggedLatlng;
//   late maps.LatLng _defaultLatLng;
//   String _draggedAddress = "";
//   CustomInfoWindowController _customInfoWindowController =
//       CustomInfoWindowController();

//   @override
//   void initState() {
//     _init();
//     super.initState();
//   }

//   _init() {
//     //set default latlng for camera position
//     _defaultLatLng = const maps.LatLng(11, 104);
//     _draggedLatlng = _defaultLatLng;
//     _cameraPosition = maps.CameraPosition(
//       target: _defaultLatLng,
//       zoom: 17.5, //nomor view map
//     );
//     //peta akan dialihkan ke lokasi saya saat ini saat dimuat
//     _gotoUserCurrentPosition();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _buildBody(),
//       //dapatkan tombol float untuk mengklik dan pergi ke lokasi saat ini
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: FloatingActionButton(
//           backgroundColor: const Color.fromARGB(255, 236, 32, 40),
//           onPressed: () {
//             _gotoUserCurrentPosition();
//           },
//           child: const Icon(Icons.location_on),
//         ),
//       ),
//     );
//   }

//   Widget _buildBody() {
//     return Stack(
//       children: [
//         _getmap(),
//         _getCustomPin(),
//         CustomInfoWindow(
//           controller: _customInfoWindowController,
//           height: 200,
//           width: 300,
//           offset: 35,
//         ),
//       ],
//     );
//   }

//   //google map mengharuskan kita menginisialisasi posisi kamera
//   Widget _getmap() {
//     return maps.GoogleMap(
//       initialCameraPosition: _cameraPosition!,
//       mapType: maps.MapType.normal,
//       onCameraIdle: () {
//         //fungsi ini akan aktif saat pengguna berhenti menyeret peta
//         //setiap kali pengguna menarik dan menghentikannya akan menampilkan alamat
//         _getAddress(_draggedLatlng);
//       },
//       onCameraMove: (cameraPosition) {
//         //fungsi ini akan terpicu ketika pengguna terus menyeret peta
//         //setiap kali pengguna menyeret ini akan mendapatkan nilai latlng
//         _draggedLatlng = cameraPosition.target;
//         _customInfoWindowController.onCameraMove;
//       },
//       onTap: (Position) {
//         _customInfoWindowController.hideInfoWindow!();
//       },
//       onMapCreated: (maps.GoogleMapController controller) {
//         _mapController = controller;

//         addMarker('test222', const maps.LatLng(25.11, 55.37));
//         //fungsi ini akan terpicu saat peta terisi penuh
//         if (!_googleMapController.isCompleted) {
//           //atur pengontrol ke peta google saat sudah terisi penuh
//           _googleMapController.complete(controller);
//         }
//         _customInfoWindowController.googleMapController = controller;
//       },
//       markers: _markers.values.toSet(),
//     ); //menginisialisasi posisi kamera untuk peta
//   }

//   Widget _getCustomPin() {
//     return Center(
//       child: SizedBox(
//         width: 150,
//         child: Lottie.asset("assets/anim/pin.json"),
//       ),
//     );
//   }

//   //dapatkan alamat dari pin yang diseret
//   Future _getAddress(maps.LatLng position) async {
//     try {
//       List<Placemark> placemarks =
//           await placemarkFromCoordinates(position.latitude, position.longitude);
//       if (placemarks.isNotEmpty) {
//         Placemark address = placemarks[0];
//         String addresStr =
//             "${address.street}, ${address.locality}, ${address.administrativeArea}, ${address.country}";
//         setState(() {
//           _draggedAddress = addresStr;
//         });
//       } else {
//         setState(() {
//           _draggedAddress = "No address found";
//         });
//       }
//     } catch (e) {
//       print("Error retrieving address: $e");
//       setState(() {
//         _draggedAddress = "Error retrieving address";
//       });
//     }
//   }

//   //dapatkan lokasi pengguna saat ini dan atur kamera peta ke lokasi itu
//   Future _gotoUserCurrentPosition() async {
//     Position currentPosition = await _determineUserCurrentPosition();
//     _gotoSpecificPosition(
//         maps.LatLng(currentPosition.latitude, currentPosition.longitude));
//   }

//   //pergi ke posisi tertentu dengan latlng
//   Future _gotoSpecificPosition(maps.LatLng position) async {
//     maps.GoogleMapController mapController = await _googleMapController.future;
//     mapController.animateCamera(
//       maps.CameraUpdate.newCameraPosition(
//         maps.CameraPosition(
//           target: position,
//           zoom: 17.5,
//         ),
//       ),
//     );
//     //setiap kali kami menyeret pin , itu akan mencantumkan alamat di sini
//     await _getAddress(position);
//   }

//   Future _determineUserCurrentPosition() async {
//     LocationPermission locationPermission;
//     bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
//     //periksa apakah pengguna mengaktifkan layanan untuk izin lokasi
//     if (!isLocationServiceEnabled) {
//       print("user don't enable location permission");
//     }

//     locationPermission = await Geolocator.checkPermission();

//     //periksa apakah pengguna menolak lokasi dan coba lagi meminta izin
//     if (locationPermission == LocationPermission.denied) {
//       locationPermission = await Geolocator.requestPermission();
//       if (locationPermission == LocationPermission.denied) {
//         print("user denied location permission");
//       }
//     }

//     //periksa apakah pengguna menolak izin selamanya
//     if (locationPermission == LocationPermission.deniedForever) {
//       print("user denied permission forever");
//     }

//     return await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.best);
//   }

//   addMarker(String id, maps.LatLng location) async {
//     var markerIcon = await maps.BitmapDescriptor.fromAssetImage(
//         const ImageConfiguration(), "assets/images/logo.png");
//     var marker = maps.Marker(
//       markerId: maps.MarkerId(id),
//       position: location,
//       icon: markerIcon,
//       onTap: () {
//         _customInfoWindowController.addInfoWindow!(
//           Container(
//             height: 300,
//             width: 200,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Column(
//               children: [
//                 Container(
//                   width: 300,
//                   height: 100,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                         image: NetworkImage(
//                             'https://blue.kumparan.com/image/upload/c_fill,f_jpg,h_1200,q_auto,w_1200/g_south,l_og_kumparan_zscykb/co_rgb:ffffff,g_south_west,l_text:Heebo_20_bold:Konten%20Redaksi%20kumparan%0DkumparanOTO,x_140,y_26/ppzpdhjpib0pbft1cwml.jpg'),
//                         fit: BoxFit.fitWidth,
//                         filterQuality: FilterQuality.high),
//                     color: Colors.grey,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//                     children: const [
//                       SizedBox(
//                         width: 100,
//                         child: Text(
//                           "text",
//                           maxLines: 1,
//                           overflow: TextOverflow.fade,
//                           softWrap: false,
//                         ),
//                       ),
//                       Spacer(),
//                       CircleAvatar(
//                         backgroundColor: Colors.blue,
//                         child: Icon(
//                           Icons.car_rental_outlined,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Text(
//                     "ini informasi untuk lebih lengkapnyaa yaa",
//                     maxLines: 2,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           location,
//         );
//       },
//     );

//     _markers[id] = marker;
//     setState(() {});
//   }
// }
