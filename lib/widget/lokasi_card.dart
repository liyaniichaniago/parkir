import 'package:flutter/material.dart';
import 'package:parkir/providers/get_token.dart';
import 'package:parkir/screen/pesan_screen.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class LokasiCard extends StatefulWidget {
  final int id;
  final String imageUrl;
  final String title;
  final String lokasi;
  String? deskripsi;
  final VoidCallback? onAdd;

  LokasiCard({
    Key? key,
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.lokasi,
    this.onAdd,
    this.deskripsi,
  }) : super(key: key);

  @override
  State<LokasiCard> createState() => _LokasiCardState();
}

class _LokasiCardState extends State<LokasiCard> {
  @override
  Widget build(BuildContext context) {
    final name = Provider.of<TokenProvider>(context).name;
    final userId = Provider.of<TokenProvider>(context).userId;
    final noHp = Provider.of<TokenProvider>(context).noHp;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        child: Stack(
          children: [
            Card(
              color: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
              elevation: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 300,
                    height: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(widget.imageUrl),
                        fit: BoxFit.fitWidth,
                        filterQuality: FilterQuality.high,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(20),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 250,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              widget.lokasi,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color.fromARGB(255, 59, 59, 59),
                              ),
                              maxLines: 100,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context, rootNavigator: true).push(
                    MaterialPageRoute(
                      fullscreenDialog: true,
                      builder: (context) => PesanScreen(
                        imageUrl: widget.imageUrl,
                        locationId: widget.id,
                        title: widget.title,
                        lokasi: widget.lokasi,
                        name: name!,
                        noHp: noHp!,
                        userId: userId!,
                      ),
                    ),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Icon(
                      Icons.car_crash_outlined,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
