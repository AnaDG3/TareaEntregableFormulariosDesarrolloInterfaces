import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PantallaTerciaria extends StatelessWidget {
  final double salarioMinimo;
  final double salarioMaximo;
  final String titulo;
  final bool remoto;
  final List<String> tecnologias;

  const PantallaTerciaria({
    super.key,
    required this.titulo,
    required this.remoto,
    required this.tecnologias,
    required this.salarioMinimo,
    required this.salarioMaximo,
  });

  @override
  Widget build(BuildContext context) {
    String experiencia = "";
    if (tecnologias.isNotEmpty) {
      if (tecnologias.length == 1) {
        experiencia = "Experiencia en ${tecnologias[0]}";
      } else {
        experiencia =
            "Experiencia en ${tecnologias.sublist(0, tecnologias.length - 1).join(", ")} "
            "y ${tecnologias.last}";
      }
    } else {
      experiencia = "Sin experiencia en tecnologías seleccionadas";
    }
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
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo),
            if (remoto) Text("Trabajo remoto") else Text("Trabajo presencial"),
            Text(experiencia),
            Text("Salario alrededor de ${salarioMinimo}K a ${salarioMaximo}K"),
          ],
        ),
      ),
    );
  }
}
