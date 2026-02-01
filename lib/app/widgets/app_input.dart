import 'package:acp_manager/app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppInput extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final Gradient gradient;
  final double borderRadius;
  final String placeHolder;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final int? maxline;
  final VoidCallback? onTap;
  final bool readOnly;

  const AppInput({
    super.key,
    this.controller,
    required this.placeHolder,
    required this.hintText,
    this.prefixIcon,
    this.keyboardType,
    this.onChanged,
    this.borderRadius = 12.0,
    this.gradient = 
    AppColors.gradient,

    this.inputFormatters,
    this.validator,
    this.maxline,
    this.onTap,
    this.readOnly = false,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  final GlobalKey _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              widget.placeHolder,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              gradient: _isFocused ? widget.gradient : null,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              color: _isFocused ? null : Colors.grey[300],
            ),
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(widget.borderRadius - 1),
              ),
              child: TextFormField(
                readOnly: widget.readOnly,
                onTap: widget.onTap,
                maxLines: widget.maxline,
                validator: widget.validator,
                inputFormatters: widget.inputFormatters,
                focusNode: _focusNode,
                controller: widget.controller,
                keyboardType: widget.keyboardType,
                onChanged: widget.onChanged,
                decoration: InputDecoration(
                  prefixIcon: widget.prefixIcon,
                  hintText: widget.hintText,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius - 1),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
