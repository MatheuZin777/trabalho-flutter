import 'package:flutter/material.dart';
import 'package:flut/home.dart';
import 'package:flut/doacoes.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flut/instituicaoDetalhes.dart';
import 'package:flut/perfil.dart';


class Institution {
  final String name;
  final String address;
  final String description;
  final double distanceKm;
  final String category;

  Institution({
    required this.name,
    required this.address,
    required this.description,
    required this.distanceKm,
    required this.category,
  });
}

class InstitutionsScreen extends StatefulWidget {
  const InstitutionsScreen({super.key});

  @override
  State<InstitutionsScreen> createState() => _InstitutionsScreenState();
}

class _InstitutionsScreenState extends State<InstitutionsScreen> {
  int _selectedIndex = 1;
  String _selectedFilter = 'Todos'; // Estado para o filtro selecionado
  final TextEditingController _searchController = TextEditingController();

  // Lista completa de dados (simulada)
  final List<Institution> allInstitutions = [
    Institution(
      name: 'ONG Patas e Patas',
      address: 'QNJ 32, Conjunto F – Taguatinga Norte',
      description: 'Abrigo para cães e gatos resgatados',
      distanceKm: 12.1,
      category: 'Animais',
    ),
    Institution(
      name: 'Hospital da Criança',
      address: 'Via W5 Norte, Lote 23 – Asa Norte',
      description: 'Atendimento pediátrico',
      distanceKm: 4.7,
      category: 'Crianças',
    ),
    Institution(
      name: 'Hospital Brasília',
      address: 'SHIS QI 15 Lago Sul',
      description: 'Hospital geral',
      distanceKm: 9.8,
      category: 'Hospital',
    ),
    Institution(
      name: 'Abrigo do Cerrado',
      address: 'SCES Trecho 2, Conjunto 2',
      description: 'Abrigo para animais silvestres',
      distanceKm: 15.0,
      category: 'Animais',
    ),
    Institution(
      name: 'Clínica Pediátrica Anjos',
      address: 'Asa Norte, Brasília - DF',
      description: 'Clínica de atendimento infantil',
      distanceKm: 5.5,
      category: 'Crianças',
    ),
  ];

  List<Institution> filteredInstitutions = [];

  @override
  void initState() {
    super.initState();
    filteredInstitutions = allInstitutions;
    _searchController.addListener(_filterInstitutions);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterInstitutions);
    _searchController.dispose();
    super.dispose();
  }

  // Função para filtrar a lista com base na pesquisa e nos chips
  void _filterInstitutions() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredInstitutions = allInstitutions.where((institution) {
        final matchesQuery =
            institution.name.toLowerCase().contains(query) ||
            institution.address.toLowerCase().contains(query) ||
            institution.description.toLowerCase().contains(query);
        final matchesCategory =
            _selectedFilter == 'Todos' ||
            institution.category == _selectedFilter;
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  // Função para abrir o mapa com a localização de UMA instituição
  void _openMap(Institution institution) async {
    final String query = Uri.encodeComponent(institution.address);
    final Uri uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$query',
    );

    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Não foi possível abrir o mapa para a instituição: ${institution.name}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao tentar abrir o mapa: $e')),
      );
    }
  }

  void _openAllOnMap() async {
    if (filteredInstitutions.isEmpty) {
      return;
    }

    final Uri uri = Uri.parse(
      'https://maps.google.com/?cid=10488456190720312034&g_mp=Cidnb29nbGUubWFwcy5wbGFjZXMudjEuUGxhY2VzLlNlYXJjaFRleHQ8',
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Não foi possível abrir o mapa.';
    }
  }
  // Mapa para controlar o estado expandido de cada card
  final Map<int, bool> _expandedCards = {};

  // Widget auxiliar para criar os cards de instituição com expansão de detalhes
  Widget _buildInstitutionCard(
    String title,
    String address,
    String description,
    double distance,
    VoidCallback onMapPressed, {
    String? cnpj,
    String? telefone,
    String? email,
    int? index,
  }) {
    final isExpanded = _expandedCards[index ?? 0] ?? false;
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0xFF60A5FA).withOpacity(0.2),
                  child: const Icon(
                    Icons.home_outlined,
                    color: Color(0xFF60A5FA),
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(address, style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text(description, style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${distance.toStringAsFixed(1)} km de você',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _expandedCards[index ?? 0] = !(isExpanded);
                              });
                            },
                            child: Text(
                              isExpanded ? 'Ocultar' : 'Detalhes',
                              style: const TextStyle(color: Color(0xFF3B82F6)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 50, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (cnpj != null)
                      Text('CNPJ: $cnpj', style: const TextStyle(color: Colors.black87)),
                    if (telefone != null)
                      Text('Telefone: $telefone', style: const TextStyle(color: Colors.black87)),
                    if (email != null)
                      Text('Email: $email', style: const TextStyle(color: Colors.black87)),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: onMapPressed,
                      icon: const Icon(Icons.map),
                      label: const Text('Ver no mapa'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF60A5FA),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
              crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 240),
            ),
          ],
        ),
      ),
    );
  }
  // toque no card
  void _onCardTap(Institution institution) {
    if (institution.name == 'ONG Patas e Patas') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Instituicaodetalhes(),
        ),
      );
    }
  }

  final List<Map<String, String>> institutionDetails = [
    {
      'cnpj': '12.345.678/0001-90',
      'telefone': '(61) 99999-0001',
      'email': 'contato@patas.com',
    },
    {
      'cnpj': '98.765.432/0001-12',
      'telefone': '(61) 99999-0002',
      'email': 'contato@hospital',
    },
    {
      'cnpj': '11.222.333/0001-44',
      'telefone': '(61) 99999-0003',
      'email': 'contato@hospitalbr',
    },
    {
      'cnpj': '55.666.777/0001-88',
      'telefone': '(61) 99999-0004',
      'email': 'contato@abrig',
    },
    {
      'cnpj': '99.888.777/0001-55',
      'telefone': '(61) 99999-0005',
      'email': 'contato@anjos.com',
    },
  ];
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
    if (index == 2) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DoacaoScreen()),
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
          'Instituicoes',
          style: TextStyle(
            color: Color.fromARGB(255, 12, 12, 12),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                          hintText: 'Buscar por nome, bairro ou tipo',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search, color: Colors.white),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF60A5FA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        _filterInstitutions();
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Chips de filtro
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildFilterChip('Crianças'),
                  _buildFilterChip('Hospital'),
                  _buildFilterChip('Animais'),
                ],
              ),
              const SizedBox(height: 20),

              // Lista dinâmica de instituições
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredInstitutions.length,
                itemBuilder: (context, index) {
                  final institution = filteredInstitutions[index];
                  // Busca os detalhes correspondentes pelo índice original na lista allInstitutions
                  final originalIndex = allInstitutions.indexOf(institution);
                  final details = (originalIndex >= 0 && originalIndex < institutionDetails.length)
                      ? institutionDetails[originalIndex]
                      : {};
                  return GestureDetector(
                    onTap: () => _onCardTap(institution),
                    child: _buildInstitutionCard(
                      institution.name,
                      institution.address,
                      institution.description,
                      institution.distanceKm,
                      () => _openMap(institution),
                      cnpj: details['cnpj'],
                      telefone: details['telefone'],
                      email: details['email'],
                      index: index,
                    ),
                  );
                },
              ),
              if (filteredInstitutions.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text(
                      'Nenhuma instituição encontrada.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ),

              const SizedBox(height: 30),

              // Botão "Ver no Mapa"
              ElevatedButton.icon(
                onPressed: _openAllOnMap,
                icon: const Icon(Icons.location_on),
                label: const Text('Ver no Mapa'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF60A5FA),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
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

  // Widget auxiliar para os chips de filtro
  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: OutlinedButton(
        onPressed: () {
          setState(() {
            _selectedFilter = isSelected ? 'Todos' : label;
            _filterInstitutions();
          });
        },
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          side: BorderSide(
            color: isSelected ? const Color(0xFF60A5FA) : Colors.grey.shade300,
          ),
          backgroundColor: isSelected ? const Color(0xFF60A5FA) : Colors.white,
        ),
        child: Text(
          label,
          style: TextStyle(color: isSelected ? Colors.white : Colors.black54),
        ),
      ),
    );
  }

}
