import 'package:budgetboard_1/widgets/button.dart';
import 'package:budgetboard_1/widgets/header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:budgetboard_1/widgets/logo.dart';

class CreateTransactionScreen extends StatelessWidget {
  const CreateTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Color(0xFF10232D)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(color: Color(0xFF10232D)),
              child: Column(
                children: [
                  Logo(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Button(
                        icon: Icons.arrow_back,
                        onPressed: () => {Navigator.pop(context)},
                      ),
                      Header(title: 'Новая операция'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
