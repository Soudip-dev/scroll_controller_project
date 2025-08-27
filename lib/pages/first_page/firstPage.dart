
import 'package:flutter/material.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}
class _FirstPageState extends State<FirstPage> {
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
  // final double boxWidth = 100;


  @override
  Widget build(BuildContext context) {
    return 
      Scaffold(
        appBar: AppBar(
          title: Text("First Page"),
          centerTitle: true,
        ),
        body: Column(
          children: [
            
               SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_colors.length, (index) {
                    return InkWell(
                      onTap: () {
                        _scrollController.animateTo(
                          index * boxHeight.toDouble(),
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeIn,);
                      },
                      child: Container(
                        margin: EdgeInsets.only(left: index == 0 ? 8 : 0, right: 8 , bottom: 8),
                        height: 100,
                        width: 100,
                        color: _colors[index],
                        child: Center(child: Text("${index + 1}")),
                      ),
                    );
                  }),
                ),
              ),
            
            Expanded(
              child: 
            ListView.builder(
          controller: _scrollController,
          physics: BouncingScrollPhysics(),
          itemCount: _colors.length,
          itemBuilder: (context, index) {
          return Container(
            height: boxHeight,
            color: _colors[index % _colors.length],
            child: Center(child: Text("${index + 1}"),),
          );
        },),)
          ],
        )


    // SingleChildScrollView(
    //   child: Column(
    //     children: [
    //       SingleChildScrollView(
    //         scrollDirection: Axis.horizontal,
    //         child: Padding(
    //           padding: const EdgeInsets.all(8.0),
    //           child: Row(
    //             children: [
    //               Container(
    //             height: 100,
    //             width: 100,
    //             color: Colors.red,
    //             child: Center(child: Text("1")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.green,
    //           child: Center(child: Text("2")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.blue,
    //           child: Center(child: Text("3")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.yellow,
    //           child: Center(child: Text("4")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.orange,
    //           child: Center(child: Text("5")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.purple,
    //           child: Center(child: Text("6")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.brown,
    //           child: Center(child: Text("7")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.grey,
    //           child: Center(child: Text("8")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.pink,
    //           child: Center(child: Text("9")),
    //           ),
    //           Container(
    //             height: 100,
    //           width: 100,
    //             color: Colors.teal,
    //           child: Center(child: Text("10")),
    //           ),
    //             ],
    //           ),
    //         ),
    //       ),
    //       // SizedBox(height: 20,),
    //       Container(
    //         height: 200,
    //         color: Colors.red,
    //         child: Center(child: Text("1"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.green,
    //         child: Center(child: Text("2"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.blue,
    //         child: Center(child: Text("3"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.yellow,
    //         child: Center(child: Text("4"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.orange,
    //         child: Center(child: Text("5"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.purple,
    //         child: Center(child: Text("6"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.brown,
    //         child: Center(child: Text("7"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.grey,
    //         child: Center(child: Text("8"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.pink,
    //         child: Center(child: Text("9"),),
    //       ),
    //       Container(
    //         height: 200,
    //         color: Colors.teal,
    //         child: Center(child: Text("10"),),
    //       ),
    //     ],
    //   ),
    // )

      );
  }
}