import 'package:flutter/material.dart';
import 'package:lovedate/utils/screen_size.dart';

import '../constants/colors.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.name, required this.image, required this.job});
  final String name;
  final String image;
  final String job;


  @override
  Widget build(BuildContext context) {
    Widget _buildSpec(String label){
      return Container(
        padding: EdgeInsets.symmetric(horizontal: AppMedia.width(context) * 0.04),
        height: AppMedia.height(context) * 0.053,
        decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
                color: Colors.grey
            ),
            borderRadius: BorderRadius.circular(15),

        ),
        child: Center(
          child: Text(label,
            style: TextStyle(color: Colors.black, fontSize: 18),
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image container
          Container(
            height: AppMedia.height(context) * 0.5,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
            ),
          ),
          SizedBox(height: AppMedia.height(context) * 0.02,),
          Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Text(job, style: TextStyle(fontSize: 18, color: Colors.grey),),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Text("A propos", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Text("Je profite de la vie, tranquille et sans prise de tête.", style: TextStyle(fontSize: 18, color: Colors.grey),),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Text("Centres d’interets", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSpec("Fumeur"),
                    _buildSpec("Natation"),
                    Flexible(child: Container(width: AppMedia.width(context) * 0.1,))
                  ],
                ),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSpec("Fan de lecture"),
                    _buildSpec("Musique"),
                    Flexible(child: Container(width: AppMedia.width(context) * 0.1,))
                  ],
                ),
                SizedBox(height: AppMedia.height(context) * 0.01,),
                Container(
                  height: AppMedia.height(context) * 0.05,
                  width: AppMedia.width(context) * 8.5/10,
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        red1,
                        red2
                      ]
                  ),
                      borderRadius: BorderRadius.circular(15)
                  ),
                  child: ElevatedButton(
                      onPressed: (){
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.withOpacity(0.8)
                      ),
                      child: Text("Contacter", style: TextStyle(color: Colors.white, fontSize: 18),)
                  ),
                )

              ],
            ),
          )
        ],
      ),
    );
  }
}
