import 'package:ayurvedic_centre/general/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.hinText,
    this.maxLength,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.readOnly = false,
    this.onFieldSubmitted,
    this.controller,
    this.keyboardType,
    this.maxLines,
    this.validator,
    this.prefix,
    this.textInputAction = TextInputAction.next,
    this.labelText,
    this.styleColor,
    this.obscureText = false,
    this.obscuringCharacter = '*',
    this.autovalidateMode,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.words,
    this.focusNode,
    this.aboveText,
    this.textStar,
    this.enabled,
  });
  final String? hinText;
  final int? maxLength;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final void Function(String?)? onChanged;
  final void Function(String?)? onFieldSubmitted;
  final bool readOnly;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int? maxLines;
  final String? Function(String? value)? validator;
  final Widget? prefix;
  final TextInputAction textInputAction;
  final String? labelText;
  final Color? styleColor;
  final bool obscureText;
  final String obscuringCharacter;
  final AutovalidateMode? autovalidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final FocusNode? focusNode;
  final String? aboveText;
  final bool? textStar;
  final bool? enabled;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (aboveText != null)
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Row(
              children: [
                Text(aboveText ?? '', style: TextStyle(fontSize: 16)),
                if (textStar == true)
                  Row(
                    children: [
                      const Gap(2),
                      Text(
                        '*',
                        style: TextStyle(
                          color: AppColors.red,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        TextFormField(
          enabled: enabled,
          validator: validator,
          focusNode: focusNode,
          inputFormatters: inputFormatters,
          autovalidateMode: autovalidateMode,
          textCapitalization: textCapitalization,
          maxLines: maxLines,
          obscureText: obscureText,
          obscuringCharacter: obscuringCharacter,
          cursorColor: AppColors.black,
          controller: controller,
          readOnly: readOnly,
          maxLength: maxLength,
          onTap: onTap,
          onFieldSubmitted: onFieldSubmitted,
          onChanged: onChanged,
          keyboardType: keyboardType,
          style: TextStyle(
            color: styleColor ?? AppColors.black,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
          textInputAction: textInputAction,
          decoration: InputDecoration(
            prefixIcon: prefix,
            suffixIcon: suffixIcon,
            hintText: hinText,
            labelText: labelText,
            labelStyle: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
            hintStyle: TextStyle(
              color: AppColors.darkerGrey,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.darkGrey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.darkerGrey),
            ),
            filled: true,
            fillColor: AppColors.containerGrey,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.darkGrey),
            ),
          ),
        ),
      ],
    );
  }
}

class CTextField extends StatelessWidget {
  const CTextField({
    super.key,
    this.hintText,
    this.maxLength,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.readOnly = false,
    this.onFieldSubmitted,
    this.controller,
    this.keyboardType,
    this.maxLines,
    this.validator,
    this.prefix,
    this.textInputAction = TextInputAction.next,
    this.labelText,
    this.styleColor,
    this.obscureText = false,
    this.obscuringCharacter = '*',
    this.autovalidateMode,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.focusNode,
    this.autofocus = false,
    this.hintStyle,
    this.borderColor,
    this.contentPadding,
    this.borderRadius,
    this.suffixText,
    this.fillColor,
    this.autofillHints,
    this.scrollPadding,
    this.labelStyle,
    this.textStyle,
    this.prefixText,
    this.prefixStyle,
    this.hintMaxLines,
    this.counterText,
  });
  final String? hintText;
  final int? maxLength;
  final Widget? suffixIcon;
  final String? suffixText;
  final VoidCallback? onTap;
  final void Function(String value)? onChanged;
  final void Function(String value)? onFieldSubmitted;
  final bool readOnly;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int? maxLines;
  final String? Function(String?)? validator;
  final Widget? prefix;
  final TextInputAction textInputAction;
  final String? labelText;
  final TextStyle? labelStyle;
  final Color? styleColor;
  final bool obscureText;
  final String obscuringCharacter;
  final AutovalidateMode? autovalidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final FocusNode? focusNode;
  final bool autofocus;
  final TextStyle? hintStyle;
  final Color? borderColor;
  final EdgeInsetsGeometry? contentPadding;
  final BorderRadius? borderRadius;
  final Color? fillColor;
  final List<String>? autofillHints;
  final EdgeInsets? scrollPadding;
  final TextStyle? textStyle;
  final String? prefixText;
  final TextStyle? prefixStyle;
  final int? hintMaxLines;
  final String? counterText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: autofocus,
      validator: validator,
      focusNode: focusNode,
      inputFormatters: inputFormatters,
      autovalidateMode: autovalidateMode,
      textCapitalization: textCapitalization,
      maxLines: maxLines,
      obscureText: obscureText,
      obscuringCharacter: obscuringCharacter,
      cursorColor: AppColors.black,
      controller: controller,
      readOnly: readOnly,
      maxLength: maxLength,
      onTap: onTap,
      onFieldSubmitted: onFieldSubmitted,
      onChanged: onChanged,
      keyboardType: keyboardType,
      style:
          textStyle ??
          TextStyle(
            color: styleColor ?? Colors.black,
            fontWeight: FontWeight.w500,
          ),
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      scrollPadding: scrollPadding ?? const EdgeInsets.all(20),
      decoration: InputDecoration(
        counterText: counterText,
        contentPadding:
            contentPadding ??
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        prefixIcon: prefix,
        prefixText: prefixText,
        prefixStyle:
            prefixStyle ??
            textStyle ??
            TextStyle(
              color: styleColor ?? Colors.black,
              fontWeight: FontWeight.w500,
            ),
        suffixIcon: suffixIcon,
        suffixText: suffixText,
        filled: true,
        fillColor: fillColor ?? Colors.transparent,
        suffixIconConstraints: const BoxConstraints(),
        suffixStyle: TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
        hintText: hintText,
        labelText: labelText,
        labelStyle:
            labelStyle ??
            const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w400,
              fontSize: 13,
            ),
        hintStyle:
            hintStyle ??
            const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w400,
              fontSize: 13,
            ),
        hintMaxLines: hintMaxLines,
        border: OutlineInputBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          borderSide: BorderSide(
            color: borderColor ?? AppColors.black,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor ?? AppColors.black),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor ?? AppColors.black),
        ),
      ),
    );
  }
}
