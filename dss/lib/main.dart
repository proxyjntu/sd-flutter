import 'package:flutter/material.dart';
void main() {
runApp(MyApp());
}
class MyApp extends StatelessWidget{
@override
Widget build(BuildContext context){
return MaterialApp(
home: ResponsiveUI(),
);
}
}
class ResponsiveUI extends StatelessWidget{
@override
Widget build(BuildContext context){
double screenWidth = MediaQuery.of(context).size.width;
if (screenWidth < 600)
{
return Scaffold(
appBar: AppBar(
title: Text("MobileLayout"),
),
body: Center(
child: Container(
width:screenWidth * 0.8,
height: 150,
color: Colors.yellowAccent,
child: Center(
child: Text("MobileLayout"),
) ),),
);}
else if(screenWidth >=600 && screenWidth <1200){
return Scaffold(
appBar: AppBar(
title: Text("TabletLayout"),
),
body: Center(
child: Container(
width:screenWidth * 0.8,
height: 150,
color: Colors.blueAccent,
child: Center(
child: Text("TabletLayout"),
)
),),);
}
else{
return Scaffold(
appBar: AppBar(
title: Text("DesktopLayout"),
),
body: Center(
child: Container(
width:screenWidth * 0.8,
height: 150,
color: Colors.blueAccent,
child: Center(
child: Text("DesktopLayout"),
) ),
),
),
);
}
}
}
