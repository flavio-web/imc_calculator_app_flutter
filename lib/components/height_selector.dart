import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_color.dart';
import 'package:imc_calculator_app/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  final double height;
  final Function(double) onHandleHeight;
  const HeightSelector({
    super.key,
    required this.height,
    required this.onHandleHeight,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text('ALTURA', style: TextStyles.bodyText),
              Text('${widget.height.toStringAsFixed(0)} cm', style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              )),
              Slider(
                value: widget.height, 
                min: 70, 
                max: 220,
                //divisions: 70,
                activeColor: AppColors.primary,
                //label: height.toStringAsFixed(2),
                onChanged: (value){
                  widget.onHandleHeight(value);
                }
              )
            ]
          ),
        ),
      ),
    );
  }
}