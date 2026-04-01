// IMPORTS - material
import 'package:flutter/material.dart';

// ETAPA FINAL - ESTILIZAÇÃO

void main() => runApp(MaterialApp (
  home: ChurrascoApp(),
));

class ChurrascoApp extends StatefulWidget {
  @override
  _ChurrascoAppState createState() => _ChurrascoAppState();
}

class _ChurrascoAppState extends State<ChurrascoApp>{


  final TextEditingController _homensController = TextEditingController();

  final TextEditingController _mulheresController = TextEditingController();

  String _resultado = ' ';

  // PALETA DE CORES, COR DO FUNDO, COR DO CARD, COR DA BORDA, COR PRIMÁRIA
  static const Color corFundo = Color(0xFF1A0A00);
  static const Color corCard = Color.fromARGB(255, 59, 3, 44);
  static const Color corPrimaria = Color.fromARGB(255, 255, 0, 204);
  static const Color corSecundaria = Color.fromARGB(255, 250, 90, 218);
  static const Color corTexto = Color(0xFFFFF0E0);
  static const Color corTextoCinza = Color.fromARGB(255, 229, 142, 211);
  static const Color corBorda = Color.fromARGB(255, 162, 0, 130);



  void _calcular(){
    final int homens = int.tryParse(_homensController.text) ?? 0;
    final int  mulheres = int.tryParse(_mulheresController.text) ?? 0;

    if (homens < 0 && mulheres < 0){
      setState((){
        _resultado = "Informe ao menos uma pessoa";
      });
      return;
    }
    final double totalKg = (homens * 350 + mulheres * 300)/1000;
    setState((){
      _resultado = '$totalKg kg de carne 🥩🥩\n'
      '${(totalKg * 0.3).toStringAsFixed(1)} kg de acompanhamento 🍅🧅\n'
      '${homens * 3 + mulheres * 3} unidades de bebida 🥤🧋'; 
    });
    return;
  }

  @override
  Widget build(BuildContext context) {
    // Esqueleto visual da tela -como a tag <html>
    return Scaffold( 
      backgroundColor: corFundo,
      // local onde ficarão a maioria dos nossos elementos

      // semelhante ao header
      appBar: AppBar (
        backgroundColor: corCard,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "🔥Calculadora de Churras",
          style: TextStyle(
            color: corSecundaria,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1.2,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            //aqui é onde estarão nossos elementos/widgets
            Text(
              "Bem-vindo á Calculadora de Churrasco!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: corTextoCinza
              ),
            ),
            SizedBox(height: 30),
            //AQUI ESTARÃO OS NOSSOS ELEMENTOS/WIDGETS


            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: corCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: corBorda, width: 1),
              ),
              child: Text(
                "Informe o número de convidados:",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: corTextoCinza,
                  height: 1.5,
                ),
              ),
            ),
            SizedBox(height: 28),
            _buildCampo(
              controller: _mulheresController, 
              label: 'Quantidade de Mulheres', 
              icone: Icons.person,
            ),
            SizedBox(height: 16),
            _buildCampo(
              controller: _homensController, 
              label: 'Quantidade de Homens', 
              icone: Icons.person_outline,
            ),

            SizedBox(height: 16),

            ElevatedButton(
              onPressed: _calcular, 
              style: ElevatedButton.styleFrom(
                backgroundColor: corPrimaria, 
                foregroundColor: corTexto,
                padding: EdgeInsetsDirectional.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(14),
                ),
                elevation: 0,
                shadowColor: corPrimaria.withOpacity(0.5),
              ),
              child: Text(
                "Calcular",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),

            SizedBox(height: 16),

            if(_resultado.isNotEmpty)
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: corSecundaria,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: corBorda,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: corPrimaria.withOpacity(0.2),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ]
                ),

                child: Column(children: [
                  Text(
                    'Você vai precisar de:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: corCard,
                    ), 
                  ),
                  SizedBox(height: 12),
                  Text(
                    _resultado,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      height: 2.0,
                      color: corCard,
                    ),
                  ),
                ],),
              ),
              SizedBox(height: 16,),
              Text(
                '350gr por homem . 300gr por mulher',
                style: TextStyle(
                  fontSize: 12, 
                  color: corTextoCinza
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampo({
    required TextEditingController controller,
    required String label,
    required IconData icone,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(
        color: corTexto, 
        fontSize: 16
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: corTextoCinza
        ),
        prefixIcon: Icon(
          icone, 
          color: corPrimaria,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: corBorda, 
            width: 1.5
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: corPrimaria, 
            width: 2
          ),
        ),
        filled: true,
        fillColor: corCard,
      ),
    );
  }
}