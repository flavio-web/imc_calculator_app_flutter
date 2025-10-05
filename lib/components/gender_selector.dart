import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_color.dart';
import 'package:imc_calculator_app/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? selecterGender;


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //hombre
        Expanded(
          child: GestureDetector(
            onTap: (){
              setState(() {
                selecterGender = 'hombre';
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 16, right: 8, bottom: 16, left: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: selecterGender == 'hombre' ? AppColors.primary : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Image.asset('assets/images/male.png', height: 100),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0), 
                      child: Text('Hombre'.toUpperCase(), style: TextStyles.bodyText),
                    )
                    
                  ],
                ),
              ),
            ),
          ),
        ),
        
        // mujer
        Expanded(
          child: GestureDetector(
            onTap: (){
              setState(() {
                selecterGender = 'mujer';
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 16, right: 16, bottom: 16, left: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: selecterGender == 'mujer'
                      ? AppColors.primary
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Image.asset('assets/images/female.png', height: 100),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'mujer'.toUpperCase(),
                        style: TextStyles.bodyText,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}