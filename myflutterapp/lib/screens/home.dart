import "package:flutter/material.dart";

class Home extends StatelessWidget {
  const Home({super.key});
  
  get activeIcon => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
      backgroundColor: const Color.fromARGB(255,28, 60, 29),
      title: Text("Whatsapp",
       style: TextStyle( 
        color:Colors.white, 
        fontWeight:FontWeight.bold,
        fontSize:25.5, 
       ),
       ),
       actions: [
        Icon(Icons.qr_code_scanner,color:Colors.white), 
        SizedBox(width:20),
        Icon(Icons.camera_alt_outlined,color:Colors.white), 
        SizedBox(width:28.5),
         Icon(Icons.more_vert,color:Colors.white), 
          SizedBox(width:28.5),
           ],
           bottom:PreferredSize(
            preferredSize: Size(200,50), child: Padding( 
              padding:const EdgeInsets.all(10.0),
              child:TextField( 
                decoration:InputDecoration( 
                  filled:true,
                  fillColor:const Color.fromARGB(110, 255, 255, 255),

                  prefixIcon: Icon(Icons.search,color: 
                  Colors.white60),
                  label: Text("Search",style: TextStyle 
                  (color:Colors.white54)), 
                  ),
                ),
              ),
              ),
              ),
              body: Center(child:Text("Home Page")),

              bottomNavigationBar: BottomNavigationBar(
                currentIndex:1, 
                backgroundColor: Colors.blue, 
                items:<BottomNavigationBarItem>[ BottomNavigationBarItem(
                  icon: Icon(Icons.home), 
                  label: "home", 
                  backgroundColor: Colors.blue, 
                  activeIcon: Icon(Icons.add_home,size:30.5), 
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.login),
                    label: "Login",
                    backgroundColor: Colors.blue,
                 activeIcon: Icon(Icons.login_outlined,  size: 30.5)
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: "profile",
                    backgroundColor: Colors.blue,
                    activeIcon: Icon(Icons.person_2_outlined,)
                  )
                  ]
              )
              );
  }
}