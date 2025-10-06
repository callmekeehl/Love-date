import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lovedate/screens/home_screen.dart';
import 'package:lovedate/utils/screen_size.dart';
import 'package:get/get.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          IconButton(
              onPressed: (){}, 
              icon: Icon(CupertinoIcons.moon, size: 30,))
        ],
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: AppMedia.height(context) * 0.03,),

              // Image container
              Container(
                height: AppMedia.height(context) * 0.4,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/images/screen.png"), fit: BoxFit.cover),
                  borderRadius: BorderRadius.circular(20)
                ),
              ),
              SizedBox(
                height: AppMedia.height(context) * 0.05,
              ),
              
              Text("Trouvez votre", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
              Text("partenaire", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Text("Glissez, découvrez et laissez la magie des", style: TextStyle(color: Colors.grey, fontSize: 15),),
              Text("rencontres opérer.", style: TextStyle(color: Colors.grey, fontSize: 15),),
              SizedBox(
                height: AppMedia.height(context) * 0.08,
              ),
              Container(
                height: AppMedia.height(context) * 0.08,
                width: AppMedia.width(context) * 8/10,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15)
                ),
                child: ElevatedButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black
                    ),
                    child: Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 20),)
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
