
import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: Home(),
  ));
}


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int number = 0;

  List<String> rasmlar = [
    "https://www.gazeta.uz/media/img/2025/01/sj4bx717364293001753_l.jpg",
    "https://img.championat.com/s/1350x900/news/big/b/w/uzbekistan-vyshel-v-1-4-finala-kubka-azii-ne-bez-truda-obygrav-tailand_1706621376397610306.jpg",
    "https://static.sports.uz/gallery/667/uzb_mtj_mashgulot_SPORTS%20UZ_50.jpg",
    "https://photobooth.cdn.sports.ru/preset/post/e/02/ac849e7d046ecbc0586ef46e06bcf.jpeg?f=webp&q=90&s=2x&w=730",
    "https://avatars.mds.yandex.net/i?id=57d1de329380ce578a2bb3a65d3d91da-5147407-images-thumbs&ref=rim&n=33&w=480&h=328"
  ];

  List<String> ismlar = [
    "Abdukodir Khusanov",
    "Abbos Fayzullayev",
    "Eldor Shomurodov",
    "Jaloliddin Masharipov",
    "Igor Sergeyev"
  ];

  List<String> pozitsiyalar = [
    "CB",
    "RW",
    "CF",
    "LW",
    "CF"
  ];

  List<String> clublar = [
    "Man. City",
    "Başakşehir",
    "Başakşehir",
    "Isdiqlol",
    "Paxtakor"
  ];

  List<String> sanalar = [
    "29.02.2004",
    "03.10.2003",
    "29.06.1995",
    "01.09.1993",
    "30.04.1993",
  ];

  List<String> raqamlar = [
    "45",
    "22",
    "14",
    "10",
    "21"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Uzb Milliy Terma Jamoasi",
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
      ),
      body: Container(
        margin: EdgeInsets.fromLTRB(12.0, 0, 0, 20.0),
        width: 370,
        child: Center(
          child: Card(
            elevation: 15,
            shadowColor: Colors.lightBlue,
            color: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  CircleAvatar(
                    radius: 120,
                    backgroundImage: NetworkImage("${rasmlar[number]}"),
                  ),
                  SizedBox(height: 20.0),
                  Text("${ismlar[number]}",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.lightBlue
                    ),
                  ),
                  SizedBox(height: 30.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Icon(
                        Icons.sports_soccer,
                        color: Colors.lightBlue,
                        size: 25,
                      ),
                      SizedBox(width: 10.0),
                      Text("${pozitsiyalar[number]}",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.lightBlue,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      SizedBox(width: 30),
                      Icon(
                        Icons.stadium_outlined,
                        color: Colors.lightBlue,
                        size: 25,
                      ),
                      SizedBox(width: 10.0),
                      Text("${clublar[number]}",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.lightBlue,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Icon(
                        Icons.calendar_month_outlined,
                        color: Colors.lightBlue,
                        size: 25,
                      ),
                      SizedBox(width: 10.0),
                      Text("${sanalar[number]}",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.lightBlue,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      SizedBox(width: 20),
                      Icon(
                        Icons.numbers_outlined,
                        color: Colors.lightBlue,
                        size: 25,
                      ),
                      SizedBox(width: 10.0),
                      Text("${raqamlar[number]}",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.lightBlue,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          setState(() {
            if(number < rasmlar.length - 1){
              number += 1;
            } else{
              number = 0;
            }
          });
        },
        child: Icon(
          Icons.refresh_sharp,
          size: 30,
          color: Colors.white,
        ),
        backgroundColor: Colors.lightBlue,
      ),
    );
  }
}
