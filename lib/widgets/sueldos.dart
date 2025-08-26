import 'package:flutter/material.dart';
import 'cajas.dart';

class SueldosApp extends StatefulWidget {
  const SueldosApp({super.key});

  @override
  State<SueldosApp> createState() => _SueldosAppState();
}

class _SueldosAppState extends State<SueldosApp> {
  TextEditingController contNombre = TextEditingController();
  TextEditingController contHoras = TextEditingController();
  TextEditingController contValor = TextEditingController();
  String nombre = "";
  double total = 0;
  String info = "";
  void Calcular() {
    setState(() {
      if (contHoras.text.isNotEmpty &&
          contValor.text.isNotEmpty &&
          contNombre.text.isNotEmpty) {
        double horas = double.parse(contHoras.text);
        double valor = double.parse(contValor.text);
        total = horas * valor;
        nombre = contNombre.text;
        info = "El sueldo de $nombre es de: ";
      } else {
        info = "Por favor complete los campos";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadoras"),
      ),
      body: Stack(
        children: [
          Positioned(
              top: MediaQuery.of(context).size.height * 0.1,
              child: Container(
                height: 450,
                width: MediaQuery.of(context).size.width - 35,
                margin: const EdgeInsets.all(20),
                padding: EdgeInsets.all(20),
                decoration: const BoxDecoration(
                    color: Color.fromRGBO(238, 186, 169, 1),
                    borderRadius: BorderRadius.all(Radius.circular(50))),
              )),
          Positioned(
              top: MediaQuery.of(context).size.height * 0.11,
              child: Container(
                margin: const EdgeInsets.all(15),
                padding: const EdgeInsets.only(top: 10),
                width: MediaQuery.of(context).size.width - 30,
                height: 100,
                child: const Center(
                  child: Text(
                    "Calculadora de sueldo",
                    style: TextStyle(
                        fontFamily: 'FiraSans',
                        fontSize: 35,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              )),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.26,
            child: Container(
              padding: const EdgeInsets.only(right: 20, left: 20),
              width: MediaQuery.of(context).size.width - 30,
              height: 300,
              margin: const EdgeInsets.all(15),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Elemento("Nombre del empleado", context, contNombre,
                        TextInputType.text),
                    Elemento("Horas trabajadas", context, contHoras,
                        TextInputType.number),
                    Elemento(
                        "Valor hora", context, contValor, TextInputType.number),
                    ElevatedButton(
                        onPressed: () {
                          Calcular();
                          showAlertDialog(
                              context,
                              const Icon(
                                Icons.monetization_on_outlined,
                                color: Colors.amber,
                                size: 50,
                              ),
                              info,
                              "${total.round()}");
                        },
                        style: const ButtonStyle(
                            backgroundColor: MaterialStatePropertyAll(
                                Color.fromRGBO(127, 103, 246, 1)),
                            minimumSize:
                                MaterialStatePropertyAll(Size(200, 60)),
                            side: MaterialStatePropertyAll(BorderSide(
                                color: Color.fromRGBO(41, 0, 176, 0937),
                                width: 2))),
                        child: const Text(
                          "Calcular",
                          style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w700,
                              color: Colors.white),
                        )),
                  ]),
            ),
          ),
        ],
      ),
    );
  }
}
