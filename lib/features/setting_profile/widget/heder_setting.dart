import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

class HederSetting extends StatefulWidget {
  const HederSetting({super.key});

  @override
  State<HederSetting> createState() => _HederSettingState();
}

class _HederSettingState extends State<HederSetting> {
  @override
  // ignore: prefer_expression_function_bodies
  Widget build(BuildContext context) {
    return  Container(
     //  color: Colors.white,
     padding: const EdgeInsets.symmetric(horizontal: 16),
     child: Row(
      children: [
         GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          
          child: const Icon(Icons.arrow_back_ios_new_outlined , size: 18,)),
         const SizedBox(width: 100,),
        Center(
          child: Text(
            textAlign: TextAlign.center
            ,'تعديل الملف الشخصي' , style: AppTextStyles().titleSmall.copyWith(
            color: Colors.black
          ),),
        ),
        
       
      ],
     ),
     
      );
  }
}