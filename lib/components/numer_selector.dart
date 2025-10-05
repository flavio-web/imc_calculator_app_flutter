import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_color.dart';
import 'package:imc_calculator_app/core/text_styles.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int value;
  final Function() onIncrement;
  final Function() onDecrement;
  
  const NumberSelector({
    super.key, 
    required this.title, 
    required this.value, 
    required this.onIncrement, 
    required this.onDecrement,
  });

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Text(widget.title, style: TextStyles.bodyText),
              Text('${widget.value.toString()}', style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              )),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    child: Icon(
                      Icons.remove,
                      color: Colors.white,
                    ),
                    shape: CircleBorder(),
                    backgroundColor: AppColors.primary,
                    onPressed: (){
                      widget.onIncrement();
                    }, 
                  ),
                  SizedBox(width: 16),
                  FloatingActionButton(
                    child: Icon(Icons.add, color: Colors.white),
                    shape: CircleBorder(),
                    backgroundColor: AppColors.primary,
                    onPressed: () {
                      widget.onDecrement();
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}