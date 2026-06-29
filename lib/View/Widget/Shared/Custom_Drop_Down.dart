import 'package:flutter/material.dart';
import 'package:hassontest/Const/const.dart';

// ignore: must_be_immutable
class CustomDropDown extends StatelessWidget {
  CustomDropDown({
    super.key,
    required this.itemList,
    required this.hintText,
    required this.icon,
    this.selectedItem,
    this.enabled,
    this.label,
    required this.onChanched,
  });
  List<String> itemList;
  String? selectedItem;
  Icon icon;
  String? label;
  bool? enabled;
  String hintText;
  Function(String? data) onChanched;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: DropdownButtonFormField<String>(
        menuMaxHeight: 400,

        alignment: AlignmentGeometry.center,

        isExpanded: true,
        initialValue: selectedItem,
        validator: (value) {
          if (value == null && !itemList.contains(selectedItem)) {
            return 'Please choose';
          }
          return null;
        },
        iconEnabledColor: constColor,
        style: const TextStyle(
          fontFamily: abhayaLibre,
          fontSize: 22,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          label: Text(
            label ?? '',
            style: const TextStyle(
              fontFamily: abhayaLibre,
              fontSize: 22,
              color: constColor,
            ),
          ),
          fillColor: Colors.white,
          filled: true,
          prefixIcon: icon,
          prefixIconColor: constColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          contentPadding: const EdgeInsets.all(24),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: constColor, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: constColor, width: 2),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: constColor, width: 2),
          ),
        ),
        hint: Text(
          hintText,
          textAlign: TextAlign.center,
          style: const TextStyle(fontFamily: abhayaLibre, fontSize: 20),
        ),
        items: itemList
            .map(
              (item) => DropdownMenuItem(
                alignment: Alignment.center,
                enabled: enabled ?? true,

                value: item,
                child: Text(
                  item,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: abhayaLibre,
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
              ),
            )
            .toList(),
        onChanged: onChanched,
      ),
    );
  }
}
