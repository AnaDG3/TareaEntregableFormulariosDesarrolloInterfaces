import 'package:flutter/material.dart';
import 'package:tarea_entregable_formularios/segunda_pantalla.dart';

//Nos creamos un enumerado para definir los radiobuttons
enum TheColors { red, blue }

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaForm();
}

class _PrimeraPantallaForm extends State<PrimeraPantalla> {
  final _formKey = GlobalKey<FormState>();

  //1. Nos creamos el controllador del campo de entrada.
  TextEditingController textCtrl = TextEditingController();

  //Crear una variable para usarlla en groupValue
  TheColors _choice = TheColors.red;

  //CHECKBOX
  bool? _is_active = false;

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
                children: [
                  Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.50,
                      //le estamos diciendo que ocupe siempre el 45% de la pantalla
                      child: Image.asset("assets/images/gato.jpg"),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.02,
                    ),
                    child: TextFormField(
                      keyboardType: TextInputType.name,
                      decoration: const InputDecoration(
                        labelText: 'Usuario',
                        hintText: 'Inserta tu usuario',
                      ),
                      validator: (value) {
                        if (value != 'usuario') {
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
                  ),
                  Padding(
                    padding: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.02,
                    ),
                    child: TextFormField(
                      keyboardType: TextInputType.name,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                        hintText: 'Inserta tu contraseña',
                      ),
                      validator: (value) {
                        if (value != "usuario") {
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
                              builder: (context) => SegundaPantalla(),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Entrar'),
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
