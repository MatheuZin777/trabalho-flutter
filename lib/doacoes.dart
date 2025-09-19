import 'package:flut/perfil.dart';
import 'package:flutter/material.dart';
import 'package:flut/home.dart';
import 'package:flut/instituacao.dart';


class DoacaoScreen extends StatefulWidget {
  const DoacaoScreen({super.key});

  @override
  State<DoacaoScreen> createState() => _DoacaoScreenState();
}

class _DoacaoScreenState extends State<DoacaoScreen> {
  int _selectedIndex = 2;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (Route<dynamic> route) => false,
      );
    }
    if (index == 1) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const InstitutionsScreen()),
        (Route<dynamic> route) => false,
      );
    }
    if(index == 3){
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const Perfil()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 10, 181, 248),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Doacoes',
          style: TextStyle(
            color: Color.fromARGB(255, 12, 12, 12),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 15),
              Text(
                'Doar um item',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
              ),

              SizedBox(height: 50),

              Container(
                height: 240,
                width: 400,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 60, 104, 141),
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                ),
                child: Center(
                  child: Icon(
                    Icons.add_a_photo_rounded,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height: 20),

              

              SizedBox(
                width: 350,
                child: Column(
                  children: [
                    TextField(decoration: _decoracaoInput('Nome do item')),
                    const SizedBox(height: 16),
                    TextField(decoration: _decoracaoInput('Descrição do item')),
                    const SizedBox(height: 16),
                    TextField(decoration: _decoracaoInput('Nome do item')),
                    const SizedBox(height: 16),
                    TextField(decoration: _decoracaoInput('Descrição do item')),
                  ],
                ),
              ),
                SizedBox(height:100,),
              ElevatedButton(
                onPressed: () {},
                child: Text('Doar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                ),
              ),
            ],
          ),
        ),
      ),




      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: 'Instituições',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Doações'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF3B82F6),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
      ),
    );
  }

  InputDecoration _decoracaoInput(String hintText) {
    return InputDecoration(
      label: Text(hintText),
      labelStyle: TextStyle(
        color: const Color.fromARGB(255, 0, 0, 0),
        fontWeight: FontWeight.w600,
      ),

      filled: false,
      fillColor: Colors.white.withOpacity(0.9),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 15.0,
        horizontal: 20.0,
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(50),
        borderSide: BorderSide(
          color: const Color.fromARGB(255, 0, 0, 0),
          width: 1.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(50),
        borderSide: BorderSide(
          color: const Color.fromARGB(255, 0, 195, 255),
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
        borderRadius: BorderRadius.circular(20),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
