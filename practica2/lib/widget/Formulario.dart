
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Formulario extends StatefulWidget{
const Formulario({super.key});

  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

class Disenio extends State<Formulario>{

final TextEditingController nom1 = TextEditingController();
final TextEditingController nom2 = TextEditingController();
final _formkey = GlobalKey<FormState>();

String? aplicarValidacion(String? valor){
  if(valor == null || valor.isEmpty){//valor es nulo o esta vacio
    return 'Ingresa un dato'; //string para poder retornar valores
  } 

  final exp = RegExp(r'^[a-z,A-Z]*$');
  if(!exp.hasMatch(valor)){ //SI no se cumple la expresion
    return 'Ingresa solo letras';
  } 
  return null;

}
void ValidarDatos(){
  if(_formkey.currentState?.validate()?? false ){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Dato correcto')),
    );
  }else{
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error')),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formulario'),
        backgroundColor: const Color.fromARGB(255, 115, 1, 138),
      ),
      body: Padding(
        padding:EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nom1,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^[a-z,A-Z]*$')),
                ],
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Escribe un nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: nom2,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Escribe otro nombre',
                  border: OutlineInputBorder(),
                ),
                validator: aplicarValidacion,
              ),
              SizedBox(height: 10,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: ValidarDatos,
                  label: Text('Validar'),
                  icon: Icon(Icons.window),
                  ),
                  ),
                ],
              ),
             ),
          ),
      );
  }
}