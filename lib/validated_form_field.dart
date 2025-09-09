import 'package:flutter/material.dart';

/// A reusable generic form field wrapper
class ValidatedFormField<T> extends FormField<T> {
  ValidatedFormField({
    Key? key,
    required Widget Function(FormFieldState<T> state) builder,
    required FormFieldValidator<T> validator,
    T? initialValue,
    bool autovalidate = false,
  }) : super(
         key: key,
         initialValue: initialValue,
         validator: validator,
         autovalidateMode: autovalidate
             ? AutovalidateMode.always
             : AutovalidateMode.disabled,
         builder: (state) {
           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               builder(state),
               if (state.hasError)
                 Padding(
                   padding: const EdgeInsets.only(top: 4.0, left: 8.0),
                   child: Text(
                     state.errorText!,
                     style: const TextStyle(color: Colors.red, fontSize: 12),
                   ),
                 ),
             ],
           );
         },
       );
}
