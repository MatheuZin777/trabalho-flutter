import 'package:flutter/material.dart';
import 'package:flut/home.dart';
import 'package:flut/instituacao.dart';
import 'package:flut/doacoes.dart';

class Perfil extends StatefulWidget {
  const Perfil({super.key});

  @override
  State<Perfil> createState() => _PerfilState();
}

class _PerfilState extends State<Perfil> {
  int _selectedIndex = 3;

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
    if (index == 2) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DoacaoScreen()),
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
          'Perfil',
          style: TextStyle(
            color: Color.fromARGB(255, 12, 12, 12),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            
            CircleAvatar(radius: 80,backgroundColor: Colors.blue[200],
             child: Icon(Icons.person,
             size: 80),
             ),
            const SizedBox(height: 15),

            // GestureDetector(
            //   onTap: _pickImage,
            //   child: CircleAvatar(
            //     radius: 50,
            //     backgroundImage: _imageFile != null
            //         ? FileImage(_imageFile!)
            //         : null,
            //     child: _imageFile == null
            //         ? const Icon(Icons.person, size: 50)
            //         : null,
            //   ),
            // ),
            const SizedBox(height: 20),
            Text(
              'Mataw',style: TextStyle(fontSize: 23,fontWeight: FontWeight.bold),
              //widget.userName,
              //style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Divider(color: const Color.fromARGB(255, 0, 0, 0)),
            const SizedBox(height: 10),
            const Text(
              'Email: usuario@exemplo.com',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text(
              'Telefone: (00) 99999-9999',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text(
              'Endereço: Rua Exemplo, 123, Cidade, Estado',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            Divider(color: const Color.fromARGB(255, 0, 0, 0)),

            Column(
              children: [
                Center(
                  child: Text(
                    ' Conquistas ',
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),
                  child: Row(
                    children: [
                      Icon(Icons.star, size: 30, color: Colors.amber[700]),
                      Text(
                        'Doador Ativo',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.emoji_events,
                        size: 30,
                        color: const Color.fromARGB(255, 218, 204, 7),
                      ),
                      Text(
                        'Ajudante',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),

            Divider(color: const Color.fromARGB(255, 0, 0, 0)),

            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: InkWell(
                      onTap: () {
                        print('cliquei');
                      },
                      child: Text(
                        'Mudar senha',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
            const Spacer(),
            Container(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Text(
                  'Versao 1.2.2',
                  style: TextStyle(
                    fontSize: 16,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
              ),
            ),
          ],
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
}
