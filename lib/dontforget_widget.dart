import 'package:flutter/material.dart';

class DontForget extends StatefulWidget {
  final dynamic bccolor;
  final dynamic imageicon;
  final dynamic firsttitle;
  final dynamic description;

  const DontForget({
    super.key,
    required this.bccolor,
    required this.imageicon,
    required this.firsttitle,
    required this.description,
  });

  @override
  State<DontForget> createState() => _DontForgetState();
}

class _DontForgetState extends State<DontForget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              //width: 500,
              height: 100,
              decoration: BoxDecoration(
                color: Color(widget.bccolor),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  SizedBox(width: 30),
                  Image.asset('../content/images/${widget.imageicon}', scale: 15),
                  SizedBox(width: 30),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.firsttitle}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('${widget.description}', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Spacer(),
                  Checkbox(
                    checkColor: Colors.white,
                    fillColor: WidgetStateProperty.resolveWith(
                      (states) => Color(widget.bccolor),
                    ),
                    value: false,
                    onChanged: (value) {},
                  ),
                  SizedBox(width: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
