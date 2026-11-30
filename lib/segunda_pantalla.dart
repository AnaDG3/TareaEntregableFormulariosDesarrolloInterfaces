import 'package:flutter/material.dart';
import 'package:tarea_entregable_formularios/segunda_pantalla.dart';
import 'package:tarea_entregable_formularios/tercera_pantalla.dart';

//Nos creamos un enumerado para definir los radiobuttons
enum TheColors { red, blue }

class SegundaPantalla extends StatefulWidget {
  const SegundaPantalla({super.key});

  @override
  State<SegundaPantalla> createState() => PantallaSecundariaForm();
}

class PantallaSecundariaForm extends State<SegundaPantalla> {
  final _formKey = GlobalKey<FormState>();

  //1. Nos creamos el controllador del campo de entrada.
  TextEditingController textCtrl = TextEditingController();

  //Crear una variable para usarlla en groupValue
  TheColors _choice = TheColors.red;

  //CHECKBOX
  bool? _is_active = false;
  bool? _flutter=false;
  bool? _android=false;
  bool? _ios =false;

  //Slider
  double _currentSliderValue = 0.0;

  //Range Slider
  RangeValues _currentRangeValues = RangeValues(20, 80);

  @override
  void initState() {
    super.initState();
    textCtrl.addListener(_printLatestValue); //3. Añadimos escuchas
  }

  @override
  void dispose() {
    super.dispose();
    textCtrl.dispose(); //4. Eliminar el controllador
  }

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    keyboardType: TextInputType.name,
                    decoration: const InputDecoration(
                      labelText: 'Título de Trabajo',
                      hintText: 'Inserta tu título de trabajo',
                    ),
                    validator: (value) {
                      if (value!.trim().isEmpty) {
                        return 'Try again!!';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      print(
                        "***************************************************************El valor del campo ha sido modificado a $value",
                      );
                    },
                    onSaved: (newValue) {
                      print(
                        'Este método se invoca cuando lanzo un save de formulario',
                      );
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Remoto"),
                      Switch(
                        value: _is_active!,
                        onChanged: (value) {
                          setState(() {
                            _is_active = value;
                          });
                        },
                      ),
                    ],
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 1,
                    height: 1,
                  ),
              Padding(
                padding: EdgeInsets.all(
                  MediaQuery.of(context).size.height * 0.03,
                ),
                  child: Text("Experiencia en Código"),
              ),
                  CheckboxListTile(
                    title: Text("Flutter"),
                    value: _flutter,
                    onChanged: (value) {
                      setState(() {
                        _flutter = value!;
                      });
                    },
                  ),

                  CheckboxListTile(
                    title: Text("Android"),
                    value: _android,
                    onChanged: (value) {
                      setState(() {
                        _android = value!;
                      });
                    },
                  ),

                  CheckboxListTile(
                    title: Text("iOS"),
                    value: _ios,
                    onChanged: (value) {
                      setState(() {
                        _ios = value!;
                      });
                    },
                  ),
                  Text("Salario"),
                  RangeSlider(
                    min: 0,
                    max: 100,
                    divisions: 10,
                    labels: RangeLabels(
                        _currentRangeValues.start.round().toString(),
                        _currentRangeValues.end.round().toString()),
                    values: _currentRangeValues,
                    onChanged: (RangeValues values) {
                      setState(() {
                        _currentRangeValues = values;
                      });
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.05,
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          print("We are right!");
                          _formKey.currentState!.save();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PantallaTerciaria(),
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

  void _printLatestValue() {
    print("Estamos haciendo uso de TEXTEDITINGCONTROLLER: ${textCtrl.text}");
  }
}
