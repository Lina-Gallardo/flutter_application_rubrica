import 'package:flutter/material.dart';
import 'package:flutter_application_rubrica/widgets/cajas.dart';
import 'widgets/imc.dart';
import 'widgets/sueldos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        fontFamily: 'FiraSans',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home: const Calculadoras(),
      initialRoute: '/',
      routes: {
        '/': (context) => const Initial(),
        '/IMC': (context) => const IMCApp(),
        '/Sueldos': (context) => const SueldosApp(),
      },
    );
  }
}

class Initial extends StatefulWidget {
  const Initial({super.key});

  @override
  State<Initial> createState() => _InitialState();
}

class _InitialState extends State<Initial> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // appBar: AppBar(title: const Text("Calculadoras")),
        body: Stack(
      children: [
        Positioned(
          top: MediaQuery.of(context).size.height * 0.1,
          child: Container(
            margin: const EdgeInsets.all(15),
            width: MediaQuery.of(context).size.width - 30,
            height: 190,
            child: const Column(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Calculadoras",
                    style: TextStyle(
                        fontFamily: 'Dancing',
                        fontSize: 70,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(41, 37, 34, 1)),
                  ),
                  Icon(
                    Icons.keyboard_double_arrow_down_rounded,
                    size: 75,
                    color: Color.fromRGBO(41, 37, 34, 1),
                  )
                ]),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * 0.3,
          child: Container(
            margin: const EdgeInsets.all(25),
            // padding: const EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 80),
            width: MediaQuery.of(context).size.width - 50,
            height: MediaQuery.of(context).size.height * 0.55,
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
                borderRadius: const BorderRadius.all(Radius.circular(25)),
                border: Border.all(
                  color: const Color.fromRGBO(6, 0, 57, 1),
                  width: 4,
                )),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(
                  Icons.calculate_rounded,
                  color: const Color.fromRGBO(255, 192, 172, 1),
                  size: MediaQuery.of(context).size.height * 0.28,
                ),
                Botones('Calculadora de IMC', '/IMC', context),
                Botones('Calculadora de sueldo', '/Sueldos', context),
              ],
            ),
          ),
        ),
        Positioned(
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width,
              alignment: Alignment.bottomCenter,
              child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Lina Gallardo Corrales"),
                    Text("Yulianis Delgado Barros")
                  ]),
            ))
      ],
    ));
  }
}
