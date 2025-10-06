import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lovedate/constants/colors.dart';
import 'package:lovedate/controller/choice_controller.dart';
import 'package:lovedate/screens/detail_screen.dart';
import 'package:lovedate/screens/map_screen.dart';
import 'package:lovedate/utils/screen_size.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = Get.put(ChoiceController());

  Widget _buildGenderBtn(String label){
    return Obx((){
      bool isSelected = controller.isSelected(label);
      return GestureDetector(
        onTap: (){
          controller.toggleChoice(label);
        },
        child: Container(
          height: AppMedia.height(context) * 0.05,
          width: AppMedia.width(context) * 7/10,
          decoration: BoxDecoration(
              color: isSelected? Colors.black : Colors.transparent,
              gradient: isSelected? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    red1,
                    red2
                  ]
              ) : null,
              border: Border.all(
                color: isSelected? red1 : Colors.grey
              ),
              borderRadius: BorderRadius.circular(10)
          ),
          child: Center(child: Text(label, style: TextStyle(color: isSelected? Colors.white : Colors.black, fontSize: 17),),),
        ),
      );
    });
  }
  Widget _buildChoiceCont(String label){
    return Obx((){
      bool isSelected = controller.isSelected(label);
      return GestureDetector(
        onTap: (){
          controller.toggleChoice(label);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: AppMedia.width(context) * 0.04),
          height: AppMedia.height(context) * 0.053,
          decoration: BoxDecoration(
              color: isSelected? Colors.black :Colors.transparent,
              border: Border.all(
                  color: isSelected? red1 :Colors.grey
              ),
              borderRadius: BorderRadius.circular(15),
              gradient: isSelected? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    red1,
                    red2
                  ]
              ) : null
          ),
          child: Center(
            child: Text(label,
              style: TextStyle(color: isSelected? Colors.white : Colors.black, fontSize: 18),
            ),
          ),
        ),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppMedia.height(context) * 0.07,),
            Text("Sélectionnez vos centres", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            Text("d'intérêt", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            SizedBox(height: AppMedia.height(context) * 0.01,),
            Text("Choisissez quelques-uns de vos centres d’intérêt pour "
                "être mis en relation avec des utilisateurs qui partagent "
                "les mêmes choses en commun.",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            SizedBox(height: AppMedia.height(context) * 0.03,),
            // Choice 1st row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChoiceCont("Films"),
                _buildChoiceCont("Fumeur"),
                Flexible(child: Container(width: AppMedia.width(context) * 0.3,))
              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.02,),

            // Choice 2nd row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChoiceCont("Fan de lecture"),
                _buildChoiceCont("Natation"),
                Flexible(child: Container(width: AppMedia.width(context) * 0.1,))
              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.02,),

            // Choice 3rd row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChoiceCont("Design"),
                _buildChoiceCont("Photographie"),
                Flexible(child: Container(width: AppMedia.width(context) * 0.1,))
              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.02,),

            // Choice 4th row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChoiceCont("Musique"),
                _buildChoiceCont("Shopping"),
                Flexible(child: Container(width: AppMedia.width(context) * 0.1,))
              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.02,),

            // Choice 5th row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChoiceCont("Cuisine"),
                _buildChoiceCont("Art"),
                Flexible(child: Container(width: AppMedia.width(context) * 0.4,))

              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.02,),

            Center(
              child: Column(
                children: [
                  Text("Qui voulez-vous rencontrer ?", style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),),
                  SizedBox(height: AppMedia.height(context) * 0.01,),
                  Text("On vous aide à trouver des connexions qui vous correspondent", style: TextStyle(color: Colors.grey),),
                  SizedBox(height: AppMedia.height(context) * 0.02,),

                  // man button
                  _buildGenderBtn("Homme"),
                  SizedBox(height: AppMedia.height(context) * 0.01,),
                  // woman button
                  _buildGenderBtn("Femme"),
                  SizedBox(height: AppMedia.height(context) * 0.04,),

                  // next button
                  Container(
                    height: AppMedia.height(context) * 0.08,
                    width: AppMedia.width(context) * 8.5/10,
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: ElevatedButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => MapScreen()));
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black
                        ),
                        child: Text("Suivant", style: TextStyle(color: Colors.white, fontSize: 20),)
                    ),
                  )

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
