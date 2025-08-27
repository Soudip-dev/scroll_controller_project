import 'package:flutter/material.dart';

class Secondpage extends StatefulWidget {
  Secondpage();
  @override
  
  State<Secondpage>createState()=> _ScondpageState();
}



class _ScondpageState extends State<Secondpage>{
  final ScrollController _scrollController = ScrollController();
  final List <Color> _colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.brown,
    Colors.grey,
    Colors.pink,
    Colors.teal,
    Colors.cyan,
    Colors.lime,
    Colors.indigo,
    Colors.amber,
    Colors.deepOrange,
    Colors.deepPurple,  
  ];

  final double boxHeight = 200;
  String scrollLocation = "Top Position";

  @override
  void initState() {
     _scrollController.addListener(tracLocation);
    super.initState();
  }

  void tracLocation(){
   
    setState(() {
      String currentLocation ="";
      if(_scrollController.offset <= 0){
        currentLocation = "Top Position";
      } else if(_scrollController.offset >= _scrollController.position.maxScrollExtent){
        currentLocation = "Bottom Position";
      } else {
        currentLocation = "Middle Position";
      }
      scrollLocation = currentLocation;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context){
    return Scaffold(
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        FloatingActionButton(
          backgroundColor: Colors.transparent,
          onPressed: (){
          // _scrollController.jumpTo(10);
          // _scrollController.animateTo(0, duration: Duration(milliseconds: 1000), curve: Curves.easeInOut);
          _scrollController.animateTo(_scrollController.offset - 100, duration:  Duration(milliseconds: 500),curve: Curves.easeInOut);
        },child: Icon(Icons.arrow_upward),),
        FloatingActionButton(
          backgroundColor: Colors.transparent,
          onPressed: (){
          _scrollController.animateTo(0, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
        },child: Icon(Icons.refresh),),
        FloatingActionButton(
          backgroundColor: Colors.transparent,
          onPressed: (){
          // _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: Duration(milliseconds: 10000), curve: Curves.easeInOut);
          _scrollController.animateTo(_scrollController.offset + 100, duration:  Duration(milliseconds: 500),curve: Curves.easeInOut);
        },child: Icon(Icons.arrow_downward),),
        
        
      //     _scrollController.offset >= 200 ? FloatingActionButton(
      //   onPressed: () {
      //     _scrollController.animateTo(0, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
      //   },
      //   child: Icon(Icons.arrow_upward),
      // ) : null,
      ],),
      // floatingActionButton: Row(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [
      //     _scrollController.offset >= 200 ? FloatingActionButton(
      //       heroTag: "btn1",
      //       onPressed: () {
      //         _scrollController.animateTo(0, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
      //       },
      //       child: Icon(Icons.arrow_upward),
      //     ) : Container(),
      //     SizedBox(width: 10,),
      //     _scrollController.offset <= _scrollController.position.maxScrollExtent - 200 ? FloatingActionButton(
      //       heroTag: "btn2",
      //       onPressed: () {
      //         _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
      //       },
      //       child: Icon(Icons.arrow_downward),
      //     ) : Container(),
      //   ],
      // ),
      // _scrollController.offset < 200 ? FloatingActionButton(onPressed: (){
      //     _scrollController.animateTo(0, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
      //   },child: Icon(Icons.refresh),):
      appBar: AppBar(
        centerTitle: true,
        title: Text("Second Page"),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(30),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(scrollLocation,style: TextStyle(fontSize: 16,color: scrollLocation == "Middle Position"?Colors.green:Colors.red,fontWeight: FontWeight.bold,),),
          ),
        ),
      ),
      body: Column(
        children: [
           Expanded(
              child: 
            ListView.builder(
          controller: _scrollController,
          // physics: BouncingScrollPhysics(), 200.67613002232122
          itemCount: _colors.length,
          itemBuilder: (context, index) {
          return Container(
            height: boxHeight,
            color: _colors[index % _colors.length],
            child: Center(child: Text("Item ${index + 1}"),),
          );
        },),)
        ],
      ),
    );
  }

}