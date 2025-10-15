import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeActivity(),
      debugShowCheckedModeBanner: false,

    );
  }

}
class HomeActivity extends StatelessWidget{
   HomeActivity({super.key});

  void MySnackBar(String message, BuildContext context) { //SnackBar CustomJ
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  final ButtonStyle buttonStyle=ElevatedButton.styleFrom(
    padding: EdgeInsets.all(25),
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(40))
    )
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Text("My First App"),

      titleSpacing: 10,
      toolbarHeight: 40,
      toolbarOpacity: 1,
      elevation: 0,
      backgroundColor: Colors.blue,

      actions: [
        IconButton(onPressed: (){MySnackBar("I am Comments", context);},icon: Icon(Icons.comment),),
        IconButton(onPressed: (){MySnackBar("I am Search",context);}, icon: Icon(Icons.search)),
        IconButton(onPressed: (){}, icon: Icon(Icons.email)),
        IconButton(onPressed: (){}, icon: Icon(Icons.account_circle_outlined))
      ],

    ),
      floatingActionButton: FloatingActionButton(
        elevation: 10,
        child: Icon(Icons.add),
        onPressed: (){
          MySnackBar("I am flotingAction button", context);
        },
        backgroundColor: Colors.blue,

      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "HOME"),
          BottomNavigationBarItem(icon: Icon(Icons.message),label: "Messege"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle),label: "Profile")
        ],
        onTap: (int index){
          if(index==0){
            MySnackBar("I am Home", context);
          }
          if(index==1){
            MySnackBar("I am Messege", context);
          }
          if(index==2){
            MySnackBar("I am Profile", context);
          }
        },
      ),
      body: ListView.builder(
          itemBuilder: (context,index){

            return Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(5),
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
                  SizedBox(width: 10),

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
                      Icon(Icons.arrow_forward_sharp,size: 15),
                      Text("Amount Here",style: TextStyle(color: Colors.black,fontSize: 18,),),
                      Text("Time Here",style: TextStyle(color: Colors.black,fontSize: 18,),),
                    ],
                  ),
                ],
              ),
            );//
          },
      ),



      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.all(0),
                child: UserAccountsDrawerHeader(decoration: BoxDecoration(color: Colors.blue),
                accountName: Text("SR Sohan",style: TextStyle(color: Colors.black),),
                currentAccountPicture: Image.network("https://img.pikbest.com/origin/10/41/85/35HpIkbEsTU62.png!f305cw"),
                onDetailsPressed: (){MySnackBar("This Is Profile", context);},
                accountEmail: Text("sohan@gmail.com",style: TextStyle(color: Colors.black),
                ))),

            ListTile(leading: Icon(Icons.home),
            title: Text("Home"),
            onTap: (){MySnackBar("I am Home Tabe", context);},),
            ListTile(
              leading: Icon(Icons.account_box),
              title: Text("Account"),
              onTap: (){MySnackBar("I am Account Tabe", context);},
            ),
            ListTile(leading: Icon(Icons.phone),title: Text("Phone"),onTap: (){MySnackBar("I am Phone Tabe", context);},),
            ListTile(leading: Icon(Icons.email),title: Text("Email"),onTap: (){MySnackBar("I am Email Tabe", context);},)
          ],
        ),
      ),
      endDrawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
                padding: EdgeInsets.all(0),
                child: UserAccountsDrawerHeader(decoration: BoxDecoration(color: Colors.blue),
                    accountName: Text("SR Sohan",style: TextStyle(color: Colors.black),),
                    currentAccountPicture: Image.network("https://img.pikbest.com/origin/10/41/85/35HpIkbEsTU62.png!f305cw"),
                    onDetailsPressed: (){MySnackBar("This Is Profile", context);},
                    accountEmail: Text("sohan@gmail.com",style: TextStyle(color: Colors.black),
                    ))),

            ListTile(leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: (){MySnackBar("I am Home Tabe", context);},),
            ListTile(
              leading: Icon(Icons.account_box),
              title: Text("Account"),
              onTap: (){MySnackBar("I am Account Tabe", context);},
            ),
            ListTile(leading: Icon(Icons.phone),title: Text("Phone"),onTap: (){MySnackBar("I am Phone Tabe", context);},),
            ListTile(leading: Icon(Icons.email),title: Text("Email"),onTap: (){MySnackBar("I am Email Tabe", context);},)
          ],
        ),
      ),


    );
  }

}
