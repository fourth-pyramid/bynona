
import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';


class InformationCard extends StatefulWidget {
  const InformationCard({super.key});

  @override
  State<InformationCard> createState() => _InformationCardState();
}

class _InformationCardState extends State<InformationCard> {
  


  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(  horizontal: 16),
      child: Column(
         
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('رقم البطاقة', style: AppTextStyles().bodyLarge.copyWith(
            color: Colors.black
          ),
          
         ),
         const SizedBox(height: 10,),
        CustomFormField(
          
          
          hint: 'ادخل رقم البطاقة', theme:ThemeData() ,
          
        
        ),
       const SizedBox(height: 20,),
           Text('اسم صاحب البطاقة  ', 
           style: AppTextStyles().bodyLarge.copyWith(
            color: Colors.black
          ),
        ),
        const SizedBox(height: 10,),
        CustomFormField(
          
         
          hint: 'ادخل اسم صاحب البطاقة', theme: ThemeData(),
        
        ),
        const SizedBox(height: 20,),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text('كود الأمان(CVV)' , 
                   style: AppTextStyles().bodyLarge.copyWith(
            color: Colors.black
          ),
                  ),
              const SizedBox(height: 10,),
                  CustomFormField(
                  
                  theme:ThemeData(),
                    hint: 'MM/YY ',
                  ),
                  const SizedBox(height: 20,),
                ],
              ),
            ),
          const  SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text('تاريخ ',  style: AppTextStyles().bodyLarge.copyWith(
            color: Colors.black
          ),),
             const SizedBox(height: 10,),
                  CustomFormField(
                    theme:ThemeData(
                      
                    ),
                    
                    hint: '  MM/YY',
                  ),
                   const  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: CustomButton(text:  'ادفع الان',  onPressed: () {
            
          },),
        ),
        
        ]
      
        
        ),
    );
  }
}
