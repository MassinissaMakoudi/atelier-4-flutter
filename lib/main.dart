import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Atelier 4 - StatefulWidget"),
              Text("La valeur du compteur est : $compteur"),

              SizedBox(height: 20),

              // 👉 Les 3 boutons dans un Row (Étape 4)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Bouton décrémenter
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    icon: Icon(Icons.remove),
                  ),

                  SizedBox(width: 10),

                  // Bouton réinitialiser
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    icon: Icon(Icons.refresh),
                  ),

                  SizedBox(width: 10),

                  // Bouton incrémenter
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur++;
                      });
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
