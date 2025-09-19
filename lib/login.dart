import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _isLoginView = true;
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _usuarioController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _nomeFantasiaController = TextEditingController();
  final _cpfCnpjController = TextEditingController();
  String? selectedValue;
  final List<String> options = ['PJ', 'PF'];

  @override
  void dispose() {
    _emailController.dispose();
    _usuarioController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();
    _telefoneController.dispose();
    _nomeFantasiaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 255, 255, 255),
              Color.fromARGB(255, 255, 255, 255),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/Logo.png',
                      height: 150,
                      width: 300,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          _isLoginView ? 'Login' : 'Cadastro',
                          style: const TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.w500,
                            color: Color.fromARGB(255, 6, 207, 197),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Card(
                          child: DropdownButton<String>(
                            value: selectedValue,
                            hint: Text('Selecione uma opção'),
                            items: options.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (String? newValue){
                              setState(() {
                                selectedValue =  newValue;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    
                      const SizedBox(height: 15),
                    // --- CAMPO DE USUÁRIO/EMAIL (PARA LOGIN) ---
                    if (_isLoginView)
                      TextFormField(
                        controller: _usuarioController,
                        decoration: _buildInputDecoration(
                          'Email ou Usuário',
                          Icons.person,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, digite seu usuário ou email';
                          }
                          return null;
                        },
                      ),

                    // --- CAMPOS DE CADASTRO -
                    if (!_isLoginView) ...[
                      TextFormField(
                        controller: _usuarioController,
                        decoration: _buildInputDecoration(
                          'Nome de Usuário',
                          Icons.person,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, digite um nome de usuário';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _buildInputDecoration(
                          'Email',
                          Icons.mail_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, digite seu Email';
                          }
                          if (!value.contains('@')) {
                            return 'Digite um email válido';
                          }
                          return null;
                        },
                      ),
                    ],
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: _senhaController,
                      obscureText: true,
                      decoration: _buildInputDecoration(
                        'Senha',
                        Icons.password,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, digite sua senha';
                        }
                        return null;
                      },
                    ),

                    if (!_isLoginView) ...[
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _confirmarSenhaController,
                        obscureText: true,
                        decoration: _buildInputDecoration(
                          'Confirmar Senha',
                          Icons.password,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, confirme sua senha';
                          }
                          if (value != _senhaController.text) {
                            return 'As senhas não coincidem';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _telefoneController,
                        keyboardType: TextInputType.phone,
                        decoration: _buildInputDecoration(
                          'Telefone',
                          Icons.phone,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, cadastre seu telefone';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _cpfCnpjController,
                        keyboardType: TextInputType.phone,
                        decoration: _buildInputDecoration(
                          'CPF / CNPJ',
                          Icons.account_box_outlined,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, cadastre CPF ou CNPJ';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                      TextFormField(
                        controller: _nomeFantasiaController,
                        decoration: _buildInputDecoration(
                          'Nome Fantasia',
                          Icons.business,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor, cadastre seu nome fantasia';
                          }
                          return null;
                        },
                      ),
                    ],

                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 15, 12, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isLoginView = !_isLoginView;
                            });
                          },
                          child: Text(
                            _isLoginView
                                ? 'Criar uma conta'
                                : 'Já tenho uma conta',
                            style: const TextStyle(
                              color: Color.fromARGB(255, 0, 0, 0),
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          if (_isLoginView) {
                            //login com API
                            final usuario = _usuarioController.text;
                            final senha = _senhaController.text;

                            final url = Uri.parse(
                              'http://10.0.2.2:8080/api/login_usuario.php',
                              //10.0.2.2
                            );

                            try {
                              final response = await http.post(
                                url,
                                headers: {'Content-Type': 'application/json'},
                                body: json.encode({
                                  'usuario': usuario,
                                  'senha': senha,
                                }),
                              );
                              final responseData = json.decode(response.body);
                              final status = responseData['status'];
                              if (mounted) {
                                if (status == 'sucesso') {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/home',
                                    arguments: usuario,
                                  );
                                } else {
                                  final mensagem = responseData['mensagem'];
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(mensagem),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Erro de conexao: $e'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            }
                          } else {
                            final usuario = _usuarioController.text;
                            final email = _emailController.text;
                            final senha = _senhaController.text;
                            final telefone = _telefoneController.text;
                            final nomeFantasia = _nomeFantasiaController.text;

                            final url = Uri.parse(
                              'http://10.0.2.2:8080/api/cadastrar_usuario.php',
                            );

                            try {
                              final response = await http.post(
                                url,
                                headers: {'Content-Type': 'application/json'},
                                body: json.encode({
                                  'usuario': usuario,
                                  'email': email,
                                  'senha': senha,
                                  'telefone': telefone,
                                  'nome_fantasia': nomeFantasia,
                                }),
                              );

                              final responseData = json.decode(response.body);
                              final mensagem = responseData['mensagem'];
                              final status = responseData['status'];

                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(mensagem),
                                    backgroundColor: status == 'sucesso'
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Erro de conexão: $e'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            }
                          }
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Colors.blue[400],
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        _isLoginView ? 'Entrar' : 'Cadastrar',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hintText, IconData icon) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(icon),
      filled: false,
      fillColor: Colors.white.withOpacity(0.9),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 15.0,
        horizontal: 20.0,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.black, width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.blue, width: 2.0),
        borderRadius: BorderRadius.circular(20),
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
