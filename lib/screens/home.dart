import 'package:flutter/material.dart';

import '../custom_search_delegate.dart';
import 'biblioteca.dart';
import 'inicio.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _indiceAtual = 0;
  String? _resultado = '';

  @override
  Widget build(BuildContext context) {

    List<Widget> telas = [
      Inicio(pesquisa: _resultado!),
      Biblioteca()
    ];


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 5,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [ Image.asset(
              'assets/logo.png'
          ),
            SizedBox(width: 5,),
            Text(
                "Flutter Academy",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF03A9F4)
              ),
            )
        ]
        ),
        actions: [
          IconButton(
              onPressed: () async {
                String? res = await showSearch(
                    context: context,
                    delegate:CustomSearchDelegate()
                );
                setState(() {
                  _resultado = res;
                });
              },
              icon: Icon(
                  Icons.search,
                color: Color(0xFF03A9F4),
              )
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: telas[_indiceAtual],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (indice){
          setState(() {
            _indiceAtual = indice;
          });
        },
        type: BottomNavigationBarType.fixed,
        fixedColor: Color(0xFF03A9F4),
          items: [
            BottomNavigationBarItem(
              label: "Inicío",
                icon: Icon(Icons.home)
            ),
            BottomNavigationBarItem(
                label: "Biblioteca",
                icon: Icon(Icons.folder)
            ),
          ]
      ),
    );
  }
}
