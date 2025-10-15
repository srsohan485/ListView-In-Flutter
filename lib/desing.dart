import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:frist/value.dart';

class Desing extends StatelessWidget{
  Desing({super.key});
  List<Data> dataList=<Data>[
    Data(
      Icons.access_time,
      "Sohan",
      "1000",
      "sat,2 August",
      "12:44"
    ),
    Data(
        Icons.margin,
        "Sohag",
        "1000",
        "sat,2 August",
        "12:44"
    ),
    Data(
        Icons.dashboard,
        "Mohon",
        "1000",
        "sat,2 August",
        "12:44"
    ),
    Data(
        Icons.dangerous,
        "Pahad",
        "1000",
        "sat,2 August",
        "12:44"
    ),
    Data(
        Icons.person,
        "Sinan",
        "1000",
        "sat,2 August",
        "12:44"
    ),
    Data(
        Icons.access_time_sharp,
        "Koli",
        "1000",
        "sat,2 August",
        "12:44"
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: dataList.length,
          itemBuilder: (context,index){
          Data data=dataList[index];
            return Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  border: Border.all(
                    color: Colors.grey,
                    width: 6,
                  )

              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(data.iconData),//Column

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.name ?? "",style: TextStyle(color: Colors.black,fontSize: 18,),),
                        Text(data.dateTime ?? "",style: TextStyle(color: Colors.black,fontSize: 18,),),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Text(data.amount ?? "",style: TextStyle(color: Colors.black,fontSize: 18,),),
                      Text(data.time ?? "",style: TextStyle(color: Colors.black,fontSize: 18,),),
                    ],
                  ),
                ],
              ),
            );
          }
      ),

    );
  }
  Widget _buildItem(){
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(
            color: Colors.grey,
            width: 6,
          )

      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.track_changes),//Column

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Name Here",style: TextStyle(color: Colors.black,fontSize: 18,),),
                Text("Date Here",style: TextStyle(color: Colors.black,fontSize: 18,),),
              ],
            ),
          ),
          Column(
            children: [
              Text("Amount Here",style: TextStyle(color: Colors.black,fontSize: 18,),),
              Text("Time Here",style: TextStyle(color: Colors.black,fontSize: 18,),),
            ],
          ),
        ],
      ),
    );
  }
}