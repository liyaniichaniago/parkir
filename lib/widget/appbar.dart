import 'package:flutter/material.dart';
import 'package:parkir/providers/get_token.dart';
import 'package:provider/provider.dart';

import '../util/dimensions.dart';
import '../util/styles.dart';

class AppbarDash extends StatelessWidget {
  const AppbarDash({super.key});

  @override
  Widget build(BuildContext context) {
    final name = Provider.of<TokenProvider>(context).name;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const CircleAvatar(
          backgroundColor: Colors.black,
          child: Icon(
            Icons.location_on,
            color: Colors.white,
          ),
        ),
        Flexible(
          flex: 1,
          child: Text(
            ' Hello $name',
            style: robotoMedium.copyWith(
              fontSize: Dimensions.FONT_SIZE_LARGE,
              color: Colors.black,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
          ),
        ),
      ],
    );
  }
}
