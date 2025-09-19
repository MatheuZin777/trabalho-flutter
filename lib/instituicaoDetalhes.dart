import 'package:flutter/material.dart';

class Instituicaodetalhes extends StatefulWidget {
  const Instituicaodetalhes({super.key});

  @override
  State<Instituicaodetalhes> createState() => _InstituicaodetalhesState();
}

class _InstituicaodetalhesState extends State<Instituicaodetalhes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 10, 181, 248),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'instituição',
          style: TextStyle(
            color: Color.fromARGB(255, 12, 12, 12),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Infos
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "ONG Patas e Patas",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "12,1 km de você",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.verified, color: Colors.green, size: 18),
                        SizedBox(width: 4),
                        Text(
                          "Instituição verificada",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 12),

                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  child: Image.asset(
                    "assets/images/mapa.avif",
                    width: 180,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 130),

            const Text(
              "Necessidades atuais",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Abrigo dedicado ao resgate e cuidado de cães e gatos",
                      style: TextStyle(
                        color: Colors.blue.shade900,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      "assets/images/caes.jpg",
                      width: 150,
                      height: 100,
                      fit: BoxFit.fill,
                      
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text("Cobertores",
             style: TextStyle(fontSize: 17),
             ),
            const Text("Ração para cães e gatos",
              style: TextStyle(fontSize: 17),
            ),
            const Text("Brinquedos", 
            style: TextStyle(fontSize: 17),
            ),
            const Text("Produtos de higiene", 
            style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Doar para esta instituição",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
