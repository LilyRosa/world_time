import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';


class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {

  List<WorldTime> locations = [
    WorldTime(location: 'London', flag: 'inglaterra.png', url: 'Europe/London'),
    WorldTime(location: 'Berlin', flag: 'alemania.png', url: 'Europe/Berlin'),
    WorldTime(location: 'Cairo', flag: 'egipto.jpg', url: 'Africa/Cairo'),
    WorldTime(location: 'Nairobi', flag: 'kenia.png', url: 'Africa/Nairobi'),
    WorldTime(location: 'Chicago', flag: 'usa.png', url: 'America/Chicago'),
    WorldTime(location: 'Havana', flag: 'cuba.png', url: 'America/Havana'),
    WorldTime(location: 'Seoul', flag: 'corea.jpg', url: 'Asia/Seoul'),
    WorldTime(location: 'Yakarta', flag: 'indonesia.png', url: 'Asia/Yakarta'),
  ];

  void updateTime (index) async{
    WorldTime instance = locations[index];
    await instance.getTime();
    Navigator.pop(context, {
      'location': instance.location,
      'flag': instance.flag,
      'time': instance.time,
      'isDaytime': instance.isDaytime
    });
  }


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          'Choose Location',
          style: TextStyle(
            color: Colors.grey.shade200,
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
          ),
        ),
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: locations.length,
        itemBuilder: (context, index){
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 4.0),
            child: Card(
              child: ListTile(
                onTap: (){
                  updateTime(index);
                },
                title: Text(locations[index].location),
                leading: CircleAvatar(
                  backgroundImage: AssetImage('assets/${locations[index].flag}'),
                ),
              ),
            ),
          );
        },
      )
    );
  }
}
