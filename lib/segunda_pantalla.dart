import 'package:flutter/material.dart';
import 'package:tarea_entregable_formularios/segunda_pantalla.dart';
import 'package:tarea_entregable_formularios/tercera_pantalla.dart';

// Nos creamos un enumerado para definir los radiobuttons
enum TheColors { red, blue }

class SegundaPantalla extends StatefulWidget {
  const SegundaPantalla({super.key});

  @override
  State<SegundaPantalla> createState() => PantallaSecundariaForm();
}

class PantallaSecundariaForm extends State<SegundaPantalla> {
  final _formKey = GlobalKey<FormState>();

  String _tituloTrabajo = '';

  // Controlador del campo de entrada
  final TextEditingController textCtrl = TextEditingController();

  // SWITCH
  bool _is_active = false;

  // CHECKBOX
  bool _flutter = false;
  bool _android = false;
  bool _ios = false;

  // Range Slider
  RangeValues _currentRangeValues = const RangeValues(20, 80);

  @override
  void initState() {
    super.initState();
    textCtrl.addListener(_printLatestValue);
  }

  @override
  void dispose() {
    textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          "Oportunidades de trabajo",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // TÍTULO DEL TRABAJO
                  TextFormField(
                    controller: textCtrl,
                    keyboardType: TextInputType.name,

                    decoration: const InputDecoration(
                      labelText: 'Título de Trabajo',
                      hintText: 'Inserta tu título de trabajo',
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Try again!!';
                      }
                      return null;
                    },

                    onChanged: (value) {
                      print("El valor del campo ha sido modificado a $value");
                    },

                    onSaved: (newValue) {
                      print(
                        'Este método se invoca cuando lanzo un save de formulario',
                      );

                      _tituloTrabajo = newValue!.trim();
                    },
                  ),

                  // SWITCH
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const Text("Remoto"),

                      Switch(
                        value: _is_active,
                        onChanged: (value) {
                          setState(() {
                            _is_active = value;
                          });
                        },
                      ),
                    ],
                  ),

                  // SEPARADOR
                  const Divider(color: Colors.grey, thickness: 1, height: 1),

                  // CHECKBOX
                  Padding(
                    padding: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: const Text("Experiencia en Código"),
                  ),

                  CheckboxListTile(
                    title: const Text("Flutter"),
                    value: _flutter,
                    onChanged: (value) {
                      setState(() {
                        _flutter = value ?? false;
                      });
                    },
                  ),

                  CheckboxListTile(
                    title: const Text("Android"),
                    value: _android,
                    onChanged: (value) {
                      setState(() {
                        _android = value ?? false;
                      });
                    },
                  ),

                  CheckboxListTile(
                    title: const Text("iOS"),
                    value: _ios,
                    onChanged: (value) {
                      setState(() {
                        _ios = value ?? false;
                      });
                    },
                  ),

                  // RANGE SLIDER
                  const Text("Salario"),

                  RangeSlider(
                    min: 0,
                    max: 100,
                    divisions: 10,

                    labels: RangeLabels(
                      _currentRangeValues.start.round().toString(),

                      _currentRangeValues.end.round().toString(),
                    ),

                    values: _currentRangeValues,

                    onChanged: (RangeValues values) {
                      setState(() {
                        _currentRangeValues = values;
                      });
                    },
                  ),

                  // BOTÓN VER DETALLES
                  Padding(
                    padding: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.05,
                    ),

                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Guardamos los datos del formulario
                          _formKey.currentState!.save();

                          // Guardamos los checkbox seleccionados
                          List<String> tecnologias = [];

                          if (_flutter) {
                            tecnologias.add("Flutter");
                          }

                          if (_android) {
                            tecnologias.add("Android");
                          }

                          if (_ios) {
                            tecnologias.add("iOS");
                          }

                          // Guardamos el salario
                          double salarioMinimo = _currentRangeValues.start;
                          double salarioMaximo = _currentRangeValues.end;

                          // Navegamos a la tercera pantalla
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PantallaTerciaria(
                                titulo: _tituloTrabajo,
                                remoto: _is_active,
                                tecnologias: tecnologias,
                                salarioMinimo: salarioMinimo,
                                salarioMaximo: salarioMaximo,
                              ),
                            ),
                          );
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                      ),

                      child: const Text('Ver Detalles'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Método para escuchar los cambios del controlador
  void _printLatestValue() {
    print("Estamos haciendo uso de TEXTEDITINGCONTROLLER: ${textCtrl.text}");
  }
}
