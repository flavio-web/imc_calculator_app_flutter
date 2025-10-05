import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_color.dart';
import 'package:imc_calculator_app/core/text_styles.dart';
import 'package:imc_calculator_app/screens/imc_home_screen.dart';

class ImcResolveScreen extends StatelessWidget {
  final double height;
  final int age;
  final int weight;

  const ImcResolveScreen({
    super.key,
    required this.height,
    required this.age,
    required this.weight
  });

  @override
  Widget build(BuildContext context) {
    double imcResult = weight / ((height / 100) * (height / 100));
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('IMC Resultado'.toUpperCase()),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Tu resultado', 
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                color: Colors.white
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 32.0, bottom: 32.0, left: 16.0, right: 16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundComponent,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Spacer(),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              getTitleByIMC(imcResult),
                              style: TextStyle(
                                fontSize: 30,
                                color: getColorByIMC(imcResult),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${imcResult.toStringAsFixed(2)} IMC',
                              style: TextStyle(
                                fontSize: 76,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              getDescriptionByIMC(imcResult),
                              style: TextStyles.bodyText,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                        Spacer(),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    Icon(Icons.cake, color: AppColors.primary, size: 30,),
                                    Text(
                                      '${age.toString()} años',
                                      style: TextStyles.bodyText,
                                    ),
                                  ],
                                ),
                                

                                Column(
                                  children: [
                                    Icon(
                                      Icons.accessibility_new,
                                      color: AppColors.primary,
                                      size: 30,
                                    ),
                                    Text(
                                      '${height.toInt().toString()} cm',
                                      style: TextStyles.bodyText,
                                    ),
                                  ],
                                ),
                                

                                Column(
                                  children: [
                                    Icon(
                                      Icons.fitness_center,
                                      color: AppColors.primary,
                                      size: 30,
                                    ),
                                    Text(
                                      '${weight.toInt().toString()} kg',
                                      style: TextStyles.bodyText,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ]
                        ),
                      ],
                    ),
                  
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (){
                    Navigator.pop(context);
                  }, 
                  style: ButtonStyle(
                      shape: WidgetStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      )),
                      backgroundColor:  WidgetStateProperty.all(AppColors.primary),
                    ),
                    child: Text('Finalizar', style: TextStyles.bodyText),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Color getColorByIMC(double imc) {
  if(imc < 18.5) {
    return Colors.yellow;
  } else if(imc >= 18.5 && imc < 24.9) {
    return Colors.green;
  } else if(imc >= 25 && imc < 29.9) {
    return Colors.orange;
  } else {
    return Colors.red;
  }
}

String getTitleByIMC(double imc) {
  if(imc < 18.5) {
    return 'Bajo peso';
  } else if(imc >= 18.5 && imc < 24.9) {
    return 'Normal';
  } else if(imc >= 25 && imc < 29.9) {
    return 'Sobrepeso';
  } else {
    return 'Obesidad';
  }
}

String getDescriptionByIMC(double imc) {
  if (imc < 18.5) {
    return 'Tu peso es menor de lo normal. Puedes comer un poco más.';
  } else if (imc >= 18.5 && imc < 24.9) {
    return '¡Felicidades! Tienes un peso normal.';
  } else if (imc >= 25 && imc < 29.9) {
    return 'Tienes sobrepeso. Intenta hacer más ejercicio.';
  } else {
    return 'Tienes obesidad. Es importante que cuides tu salud.';
  }
}
