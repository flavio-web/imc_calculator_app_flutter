import 'package:flutter/material.dart';
import 'package:imc_calculator_app/components/gender_selector.dart';
import 'package:imc_calculator_app/components/height_selector.dart';
import 'package:imc_calculator_app/components/numer_selector.dart';
import 'package:imc_calculator_app/core/app_color.dart';
import 'package:imc_calculator_app/core/text_styles.dart';
import 'package:imc_calculator_app/screens/imc_resolve_screen.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  int selectedAge = 20;
  int selectedWeight = 70;
  double selectedHeight = 170;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          GenderSelector(),
          HeightSelector(
            height: selectedHeight,
            onHandleHeight: (value) {
              setState(() {
                selectedHeight = value;
              });
            }
          ),
          Row(
            children: [
              Expanded(child: NumberSelector(
                title: 'PESO',
                value: selectedWeight, 
                onIncrement: (){
                  setState(() {
                    selectedWeight -= 1;
                  });
                },
                onDecrement: (){
                  setState(() {
                    selectedWeight += 1;
                  });
                }),
              ),
              Expanded(child: NumberSelector(
                title: 'EDAD',
                value: selectedAge, 
                onIncrement: (){
                  setState(() {
                    selectedAge -= 1;
                  });
                },
                onDecrement: (){
                  setState(() {
                    selectedAge += 1;
                  });
                }),
              ),
            ],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){
                  Navigator.push(context, 
                    MaterialPageRoute(builder: (context) => ImcResolveScreen(
                      age: selectedAge, 
                      height: selectedHeight, 
                      weight: selectedWeight
                    ))
                  );
                }, 
                style: ButtonStyle(
                  shape: WidgetStateProperty.all(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  )),
                  backgroundColor:  WidgetStateProperty.all(AppColors.primary),
                ),
                child: Text('Calcular', style: TextStyles.bodyText),
              ),
            ),
          )
        ],
      ),
    );
  }
}