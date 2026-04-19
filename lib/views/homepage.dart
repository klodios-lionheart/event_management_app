import 'package:appwrite/models.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:event_management_app/auth.dart';
import 'package:event_management_app/constants/colors.dart';
import 'package:event_management_app/database.dart';
import 'package:event_management_app/views/create_event_page.dart';
import 'package:event_management_app/views/login.dart';
import 'package:event_management_app/views/profile_page.dart';
import 'package:flutter/foundation.dart';
import'package:flutter/material.dart';

import '../containers/event_container.dart';
import '../saved_data.dart';
import 'event_details.dart';
class  Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
   String userName = "User";
   List <Document> events = [];
   bool isLoading =true;

  @override
  void initState() {
    userName=SavedData.getUserName().split(" ")[0];
    refresh();
    super.initState();
  }
  void refresh(){
    getAllEvents().then((value){
      value.sort((a,b){
        DateTime dateA =DateTime.parse(a.data["datetime"]);
        DateTime dateB =DateTime.parse(b.data["datetime"]);
        return dateA.compareTo(dateB);
      });
      events = value;
      isLoading =false;
      setState(() {

      });
    });

  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent,foregroundColor: Colors.transparent ,
      actions:[IconButton(onPressed:()async{
        //logoutUser();
        await Navigator.push(context, MaterialPageRoute(builder: (context) => Profile()));
      refresh();
        },icon: Icon(Icons.account_circle,color:kLightGreen,size: 30,))],
      ),
      body:CustomScrollView(
        slivers:[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hi ${userName} ",
                    style: TextStyle(color:kLightGreen,fontSize: 32,fontWeight:FontWeight.w600 ),

                  ),
                  Text("Expore event around you ", style: TextStyle(color:kLightGreen,fontSize: 16,fontWeight:FontWeight.w600 ),),
                  isLoading
                      ? const SizedBox()
                      : CarouselSlider(
                    options: CarouselOptions(
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 5),
                      aspectRatio: 16 / 9,
                      viewportFraction: 0.99,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                    ),
                    items: events.map((event) {
                      return EventContainer(
                        data: event,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Popular Events ",
                    style: TextStyle(
                      color: kLightGreen,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),
          ),
          SliverList(delegate: SliverChildBuilderDelegate((context,index)=>EventContainer(data:events[index]),
          childCount:events.length
          ))

        ],

      ),floatingActionButton:   FloatingActionButton(onPressed: () async {
        await Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateEventPage()));
        refresh();

        
    },child:Icon(Icons.add,color:Colors.black,),backgroundColor: kLightGreen,),

    );
  }
}
