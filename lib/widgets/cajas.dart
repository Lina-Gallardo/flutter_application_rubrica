import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
Widget Elemento(String nombre, BuildContext context, TextEditingController cont,
    TextInputType tipo) {
  return Container(
    width: MediaQuery.of(context).size.width - 100,
    height: 50,
    padding: const EdgeInsets.only(left: 10),
    decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: const BorderRadius.all(Radius.circular(15))),
    child: TextField(
      controller: cont,
      keyboardType: tipo,
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: nombre,
        hintStyle: const TextStyle(fontSize: 20),
      ),
      style: const TextStyle(fontSize: 22),
    ),
  );
}

// ignore: non_constant_identifier_names
Widget Botones(String nombre, String rut, contt) {
  return ElevatedButton(
    onPressed: () {
      Navigator.pushNamed(contt, rut);
    },
    style: const ButtonStyle(
        backgroundColor:
            MaterialStatePropertyAll(Color.fromRGBO(127, 103, 246, 1)),
        minimumSize: MaterialStatePropertyAll(Size(300, 64)),
        maximumSize: MaterialStatePropertyAll(Size(500, 80)),
        side: MaterialStatePropertyAll(
            BorderSide(color: Color.fromRGBO(41, 0, 176, 0.937), width: 2))),
    child: Text(
      nombre,
      style: const TextStyle(
          fontFamily: 'FiraSans',
          fontWeight: FontWeight.w700,
          color: Color.fromARGB(255, 255, 255, 255),
          fontSize: 25),
    ),
  );
}

// ignore: non_constant_identifier_names
Widget Contenedor(String nombre, BuildContext context, double dato) {
  return Container(
    padding: const EdgeInsets.only(
      left: 15,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          nombre,
          style: const TextStyle(
              fontFamily: 'FireSans',
              fontWeight: FontWeight.w700,
              fontSize: 25),
        ),
        const SizedBox(
          width: 30,
        ),
        Container(
          width: 100,
          height: 40,
          padding: const EdgeInsets.only(left: 20, top: 7),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              border: Border.all(
                color: Colors.grey,
              )),
          child: Text(
            dato.toStringAsPrecision(3),
            style: const TextStyle(fontSize: 20, fontFamily: 'Dancing'),
          ),
        )
      ],
    ),
  );
}

showAlertDialog(
    BuildContext context, Icon icono, String title, String message) {
  Widget okButton = TextButton(
    child: const Text("Volver a calcular"),
    onPressed: () => Navigator.pop(context, 'Cancel'),
  );

  // set up the AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text(
      title,
      style:
          const TextStyle(fontFamily: 'FiraSans', fontWeight: FontWeight.bold),
    ),
    content: Row(children: [
      icono,
      Text(
        message,
        style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.04),
      )
    ]),
    actions: [
      okButton,
    ],
  );

  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
