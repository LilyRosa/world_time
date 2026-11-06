import 'package:http/http.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class WorldTime {

  String location;
  String? time;
  String flag;
  String url;
  bool? isDaytime;

  WorldTime({required this.location, required this.flag, required this.url});


  Future<void> getTime() async {
    try {
      // 1. Usa la ruta compatible con la estructura antigua (evita codificar la barra)
      final response = await get(
        Uri.parse('https://time.now/developer/api/timezone/$url'),
      );

      // 2. Verifica que la respuesta sea exitosa antes de parsear
      if (response.statusCode != 200) {
        print('Error HTTP: ${response.statusCode}');
        print('Cuerpo: ${response.body}');
        time = 'Error al obtener hora';
        return;
      }

      final data = jsonDecode(response.body);

      // 3. El campo correcto es 'datetime', NO 'time'
      final String dateTime = data['datetime'];
      final String offset = data['utc_offset'].substring(1, 3);

      DateTime now = DateTime.parse(dateTime);
      if (url.contains('Havana')) {
        // La API probablemente te da la hora en UTC o con offset -5.
        // Ajusta según lo que veas en el print. Si el datetime ya viene en UTC:
        now = now.add(Duration(hours: -4)); // o la corrección que corresponda
      }else {
        now = now.add(Duration(hours: int.parse(offset)));
      }

      isDaytime = now.hour > 6 && now.hour < 20 ? true : false;
      time = DateFormat.jm().format(now);
    } catch (e) {
      print('Excepción: $e');
      time = 'Error de red';
    }
  }


}