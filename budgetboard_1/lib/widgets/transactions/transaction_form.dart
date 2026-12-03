import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/widgets/header.dart';
import 'package:budgetboard_1/widgets/content_surface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:budgetboard_1/widgets/logo.dart';

class TransactionForm extends StatefulWidget {
  TransactionForm({
    super.key,
    required this.title,
    required this.type,
    required this.onSave,
    this.transaction,
  });
  final String title;
  Transaction? transaction;
  final TransactionFormType type;
  final Future<void> Function(TransactionSave) onSave;

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final amountController = TextEditingController();
  final commentController = TextEditingController();
  String? selectedCategory;
  DateTime? selectedDate = DateTime.now();
  bool isSaving = false;

  @override
  void dispose() {
    amountController.dispose();
    commentController.dispose();
    super.dispose();
  }

  Future<void> onPressed() async {
    setState(() => isSaving = true);
    final info = TransactionSave(
      amount: amountController.text,
      category: selectedCategory,
      date: selectedDate,
      comment: commentController.text,
      //TODO Временно, переделать на динамическое значение
      type: TransactionType.income
    );

    try {
      await widget.onSave(info);
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  void initState() {
    super.initState();
    
    if(widget.type == TransactionFormType.edit) {
    }
    //   selectedCategory = widget.transaction?.category;
    //   selectedDate = widget.transaction?.date;
    // }
  }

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
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        color: Colors.white,
                        onPressed: () => Navigator.pop(context),
                      ),
                      Header(title: widget.title),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ContentSurface(
                child: Form(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Сумма'),
                        const SizedBox(height: 8),

                        TextFormField(
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                          decoration: _fieldDecoration('0', suffixText: '₽'),
                          controller: amountController,
                        ),

                        const SizedBox(height: 15),
                        const Text('Категория'),
                        const SizedBox(height: 8),

                        TextFormField(
                          readOnly: true,
                          decoration: _fieldDecoration(
                            'Выберите категорию',
                            prefixIcon: Icons.category_outlined,
                            suffixIcon: Icons.keyboard_arrow_down,
                          ),
                        ),

                        const SizedBox(height: 15),
                        const Text('Дата'),
                        const SizedBox(height: 8),

                        TextFormField(
                          readOnly: true,
                          decoration: _fieldDecoration(
                            'Выберите дату',
                            prefixIcon: Icons.calendar_today_outlined,
                            suffixIcon: Icons.keyboard_arrow_down,
                          ),
                        ),

                        const SizedBox(height: 15),
                        const Text('Комментарий'),
                        const SizedBox(height: 8),

                        TextFormField(
                          maxLines: 3,
                          decoration: _fieldDecoration('Добавьте комментарий'),
                          controller: commentController,
                        ),

                        const SizedBox(height: 32),

                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: isSaving ? null : onPressed,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFB2EA42),
                              foregroundColor: const Color(0xFF101A14),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              'Сохранить',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _fieldDecoration(
    String hint, {
    IconData? prefixIcon,
    IconData? suffixIcon,
    String? suffixText,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFD0D4D5)),
    );
    return InputDecoration(
      hintText: hint,
      suffixText: suffixText,
      prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
      suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
      filled: true,
      fillColor: const Color(0xFFF1F1F0),
      border: border,
      enabledBorder: border,
    );
  }
}
