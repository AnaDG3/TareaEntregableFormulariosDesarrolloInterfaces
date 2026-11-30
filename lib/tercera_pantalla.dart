import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PantallaTerciaria extends StatelessWidget {

  const PantallaTerciaria({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "Oportunidades de trabajo",
            style: TextStyle(color: Colors.white),
          ),
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Colors.purple,
          centerTitle: true,
        ),
        body: Column(

        )
    );
  }
}