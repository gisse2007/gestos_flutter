// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
//       home: const GestureExpo(),
//     );
//   }
// }

// class GestureExpo extends StatefulWidget {
//   const GestureExpo({super.key});

//   @override
//   State<GestureExpo> createState() => _GestureExpoState();
// }

// class _GestureExpoState extends State<GestureExpo> {
//   // Variables para la zona de Taps
//   String _tapText = "Zona de Taps";
//   Color _tapColor = Colors.grey[300]!;

//   // Variables para la zona de Drags
//   Offset _dragPosition = const Offset(150, 50);
//   String _dragStatus = "Arrastra el círculo";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Exposición de Gestos')),
//       body: Column(
//         children: [
//           // SECCIÓN 1: TAPS (Gestos Discretos)
//           Expanded(
//             child: Container(
//               width: double.infinity,
//               color: Colors.blue[50],
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text(
//                     "1. GESTOS DE TOQUE (TAPS)",
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                   ),
//                   const SizedBox(height: 20),

//                   GestureDetector(
//                     onTap: () => setState(() {
//                       _tapText = "¡Tap Simple!";
//                       _tapColor = Colors.green;
//                     }),
//                     onDoubleTap: () => setState(() {
//                       _tapText = "¡Doble Tap!";
//                       _tapColor = Colors.orange;
//                     }),
//                     onLongPress: () => setState(() {
//                       _tapText = "¡Presión Larga!";
//                       _tapColor = Colors.red;
//                     }),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 300),
//                       width: 200,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         color: _tapColor,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Center(
//                         child: Text(
//                           _tapText,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text(
//                       "Prueba: Un toque, doble toque o deja presionado",
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           const Divider(height: 2, thickness: 5),

//           // SECCIÓN 2: DRAGS (Gestos Continuos)
//           Expanded(
//             child: Container(
//               width: double.infinity,
//               color: Colors.green[50],
//               child: Stack(
//                 // Stack para poder mover el círculo con coordenadas
//                 children: [
//                   const Positioned(
//                     top: 20,
//                     left: 20,
//                     child: Text(
//                       "2. GESTOS DE ARRASTRE (DRAGS)",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),
//                     ),
//                   ),
//                   Positioned(top: 50, left: 20, child: Text(_dragStatus)),
//                   Positioned(
//                     left: _dragPosition.dx,
//                     top: _dragPosition.dy,
//                     child: GestureDetector(
//                       // onPanUpdate detecta movimiento en cualquier dirección (X y Y)
//                       onPanUpdate: (details) {
//                         setState(() {
//                           _dragPosition += details.delta;
//                           _dragStatus =
//                               "Moviendo a: ${_dragPosition.dx.toInt()}, ${_dragPosition.dy.toInt()}";
//                         });
//                       },
//                       onPanEnd: (_) =>
//                           setState(() => _dragStatus = "¡Soltado!"),
//                       child: Container(
//                         width: 80,
//                         height: 80,
//                         decoration: const BoxDecoration(
//                           color: Colors.green,
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(blurRadius: 10, color: Colors.black26),
//                           ],
//                         ),
//                         child: const Icon(Icons.touch_app, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const GestureExpo(),
    );
  }
}

class GestureExpo extends StatefulWidget {
  const GestureExpo({super.key});

  @override
  State<GestureExpo> createState() => _GestureExpoState();
}

class _GestureExpoState extends State<GestureExpo> {
  Offset _position = const Offset(150, 300);

  double _size = 100;

  Color _color = Colors.pinkAccent;

  final Random _random = Random();

  Color _randomColor() {
    return Color.fromARGB(
      255,
      _random.nextInt(256),
      _random.nextInt(256),
      _random.nextInt(256),
    );
  }


  void _doubleTapAnimation() async {

    // se agranda
    setState(() {
      _size = 200;
    });
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() {
      _size = 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'El Cuadrado Nervioso',
          style: TextStyle(backgroundColor: Color.fromARGB(255, 242, 116, 158), color: Colors.white,),
        ),
      ),
      body: Stack(
        children: [
          const Positioned(
            top: 40,
            left: 20,
            child: Text(
              "Reto: Tap = color aleatorio, Double Tap = aumenta el tamaño y vuelve, Arrastrar = mover",
              style: TextStyle(fontSize: 16),
            ),
          ),

          Positioned(
            left: _position.dx,
            top: _position.dy,
            child: GestureDetector(
              // Cambiar color
              onTap: () {
                setState(() {
                  _color = _randomColor();
                });
              },

              // DOUBLE TAP
              onDoubleTap: _doubleTapAnimation,

              // PAN
              onPanUpdate: (details) {
                setState(() {
                  _position += details.delta;
                });
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _size,
                height: _size,
                decoration: BoxDecoration(
                  color: _color,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(blurRadius: 10, color: Colors.black26),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
