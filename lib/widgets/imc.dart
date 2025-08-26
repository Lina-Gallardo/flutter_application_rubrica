import 'dart:math';
import 'package:flutter/material.dart';
import 'cajas.dart';

class IMCApp extends StatefulWidget {
  const IMCApp({super.key});

  @override
  State<IMCApp> createState() => _IMCAppState();
}

class _IMCAppState extends State<IMCApp> {
  double _ValuePeso = 30;
  double _ValueAltura = 1.3;
  TextEditingController contAltura = TextEditingController();
  double result = 0;
  String info = "";
  Icon icono = Icon(null);
  void Calcular() {
    setState(() {
      double peso = _ValuePeso;
      double altura = _ValueAltura;
      result = peso / pow(altura, 2);
      // result = result.round()
      if (result < 18.5) {
        info = "tiene Bajo Peso";
        icono = const Icon(
          Icons.directions_walk_rounded,
          color: Colors.red,
          size: 50,
        );
      } else if (result >= 18.5 && result <= 24.9) {
        icono = const Icon(
          Icons.health_and_safety_rounded,
          color: Colors.green,
          size: 50,
        );
        info = "esta Saludable";
      } else if (result >= 25 && result <= 29.9) {
        icono = const Icon(
          Icons.accessibility_new_outlined,
          color: Color.fromRGBO(243, 229, 107, 1),
          size: 50,
        );
        info = "tiene Sobrepeso";
      } else if (result >= 30) {
        icono = const Icon(
          Icons.settings_accessibility_outlined,
          color: Colors.orange,
          size: 50,
        );
        info = "sufre de Obesidad";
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
              top: MediaQuery.of(context).size.height * 0.07,
              child: Container(
                width: MediaQuery.of(context).size.width - 40,
                height: 500,
                margin: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                    color: Color.fromRGBO(238, 186, 169, 1),
                    borderRadius: BorderRadius.all(
                      Radius.circular(60),
                    )),
              )),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.1,
            child: Container(
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.only(top: 10),
              width: MediaQuery.of(context).size.width - 30,
              height: 100,
              child: const Center(
                child: Text(
                  "Calculadora IMC",
                  style: TextStyle(
                      fontFamily: 'FiraSans',
                      fontSize: 40,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          Positioned(
            top: 170,
            child: Container(
                width: MediaQuery.of(context).size.width - 30,
                height: 400,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(15),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Contenedor("Peso (kg)", context, _ValuePeso),
                      Slider(
                        value: _ValuePeso,
                        min: 30,
                        max: 100,
                        divisions: 70,
                        label: _ValuePeso.round().toString(),
                        onChanged: (double value) {
                          setState(() {
                            _ValuePeso = value;
                          });
                        },
                      ),
                      Contenedor("Altura (Mt)", context, _ValueAltura),
                      Slider(
                        value: _ValueAltura,
                        min: 1.3,
                        max: 2,
                        divisions: 70,
                        label: _ValueAltura.toStringAsPrecision(3),
                        onChanged: (double value) {
                          setState(() {
                            _ValueAltura = value;
                          });
                        },
                      ),
                      ElevatedButton(
                          onPressed: () {
                            Calcular();
                            showAlertDialog(
                                context,
                                icono,
                                "Tu IMC es: ${result.toStringAsPrecision(3)}",
                                "indica que $info");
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
                    ])),
          ),
        ],
      ),
    );
  }
}
