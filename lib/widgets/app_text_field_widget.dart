import 'package:material_ui/material_ui.dart';

class AppTextFieldWidget extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final IconData? icon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const AppTextFieldWidget({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.obscureText = false,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<AppTextFieldWidget> createState() =>
      _AppTextFieldWidgetState();
}

class _AppTextFieldWidgetState
    extends State<AppTextFieldWidget> {

  late bool hidePassword;

  @override
  void initState() {
    super.initState();
    hidePassword = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: hidePassword,
      keyboardType: widget.keyboardType,
      validator: widget.validator,

      style: const TextStyle(
        color: Colors.black,
      ),

      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        filled: true,
        fillColor: Colors.white,

        labelStyle: const TextStyle(
          color: Colors.black,
        ),

        hintStyle: const TextStyle(
          color: Colors.grey,
        ),

        prefixIcon: widget.icon != null
            ? Icon(widget.icon)
            : null,

        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(
                  hidePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
              )
            : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFE0E0E0),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}