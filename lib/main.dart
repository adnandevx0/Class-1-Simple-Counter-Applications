import 'package:flutter/material.dart';

void main(){
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homeapp(),
    );
  }
}

class Homeapp extends StatefulWidget {
  const Homeapp({super.key});

  @override
  State<Homeapp> createState() => _HomeappState();
}

class _HomeappState extends State<Homeapp> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple,
      appBar: AppBar(
        leading: Icon(Icons.all_inclusive_outlined),
        title: Text("Counter Applications"),
        actions: [
          IconButton(onPressed: () {
            setState(() {
              count = 0;
            });
          } , icon: Icon(
            Icons.cleaning_services_rounded
          ),color: Colors.black,)
        ],
      ),
      body:
      Center(
        child:
      Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("${count}",style: TextStyle(
            fontSize: 40,
            color: Colors.white
          ),),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    count++;
                  });
                } ,

                child: Icon(Icons.add,size: 50,color: Colors.white,) ,
              ),
              IconButton(onPressed: () {
                setState(() {
                  count--;
                });
              } , icon: Icon(Icons.remove,size: 50,color: Colors.white,))
            ],
          )
        ],
      ),
      )
    );
  }
}
