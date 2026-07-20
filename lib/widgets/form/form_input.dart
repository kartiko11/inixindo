import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FormInput extends StatefulWidget{
  final TextEditingController controller;
  final String labelText;
  final String? hintText;
  bool obsecureText;
  final IconData? icon;
  final Widget? suffixIcon;
  final Widget? suffixIcon2;
  final TextInputType keyboardType;

  FormInput(
      {Key? key, required this.controller, required this.labelText, this.hintText,
        this.obsecureText=false,this.icon,
        this.suffixIcon,this.suffixIcon2,this.keyboardType=TextInputType.text}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _FormInputState();
  }
}

class _FormInputState extends State<FormInput>{
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
      child: TextFormField(
          controller: widget.controller,
          obscureText: widget.obsecureText,
          keyboardType: widget.keyboardType,
        decoration: InputDecoration(
          labelText: widget.labelText,
          hintText: widget.hintText,
          prefixIcon: widget.icon != null
              ? Icon(widget.icon,color: Theme.of(context).primaryColor)
              : null,
          suffixIcon: widget.suffixIcon !=null
            ? IconButton(
              onPressed: (){
                setState(() {
                  widget.obsecureText = !widget.obsecureText;
                });
              }, icon:widget.obsecureText
                      ?widget.suffixIcon!
                      : widget.suffixIcon2!
          )
          : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12)
          )
        ),
      ),
    );
  }
  
}