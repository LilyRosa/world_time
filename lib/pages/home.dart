import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  Map data = {};

  @override
  Widget build(BuildContext context) {

    if (data.isEmpty) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Map) {
        data = Map<String, dynamic>.from(args);
      }
    }
    print(data);

    //set background
    String bgImage = data['isDaytime'] ? 'day.jpg' : 'night.jpg';
    Color bgColor = data['isDaytime'] ? Colors.blue.shade100 : Colors.blueGrey.shade900;
    Color colorText = data['isDaytime'] ? Colors.grey.shade800 : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/$bgImage'),
                fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0,120.0,0,0),
            child: Column(
              children: [
                TextButton.icon(
                    onPressed: () async{
                      dynamic result = await Navigator.pushNamed(context, '/location');
                      setState(() {
                        data = {
                          'time': result['time'],
                          'flag': result['flag'],
                          'location': result['location'],
                          'isDaytime': result['isDaytime']
                        };
                      });
                    },
                    icon: Icon(
                        Icons.edit_location,
                        color: Colors.white,
                        size: 30.0,
                    ),
                    label: Text(
                        'Edit Location',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.0
                        ),
                    )
                ),
                SizedBox(height: 20.0,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data['location'],
                      style: TextStyle(
                        fontSize: 20.0,
                        letterSpacing: 2.0,
                        color: colorText
                      ),
                    )
                  ],
                ),
                SizedBox(height: 20.0,),
                Text(
                  data['time'],
                  style: TextStyle(
                    fontSize: 66.0,
                    color: colorText
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

