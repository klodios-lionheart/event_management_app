import 'package:appwrite/appwrite.dart';
import'package:event_management_app/auth.dart';
import 'package:event_management_app/saved_data.dart';
String databaseId="69a362870034b1882907";
final Databases databases =Databases(client);

// Save the user data to appwrite database
Future <void> saveUserData(String name,String email,String userID)async{

  return await databases.createDocument(databaseId: databaseId, collectionId: "user_data", documentId: ID.unique(), data: {
    "name":name,
    "email":email,
    "userId":userID,
  }).then((value)=>print("Document Created")).catchError((e)=>print(e));
}
// get user data from the database
Future getUserData() async{
  final id=SavedData.getUserId();
  try{
    final data =await databases.listDocuments(databaseId: databaseId, collectionId:"user_data",
      queries: [Query.equal("userId", id)]);
    if(data.documents.isNotEmpty){
    SavedData.saveUserName(data.documents[0].data['name']);
    SavedData.saveUserEmail(data.documents[0].data['email']);
    print("Data loaded for :${data.documents[0].data['name']}");
    }else{
      print("no database record found for this User ID.");
    }
  }catch(e){
    print("Database Error:$e");

  }
}
// Create new events
Future<void> createEvent(
    String name,
    String desc,
    String image,
    String location,
    String datetime,
    String createdBy,
    bool isInPersonOrNot,
    String guest,
    String sponsers
    )async{
  return await databases.createDocument(databaseId: databaseId, collectionId: "events", documentId: ID.unique(), data: {
    "name":name,
    "description":desc,
    "image":image,
    "location":location,
    "datetime":datetime,
    "createdBy":createdBy,
    "isInPerson":isInPersonOrNot,
    "guests":guest,
    "sponsers":sponsers
  }).then((value)=> print("Event Created")).catchError((e)=>print(e));

}
 // Read all Events
Future getAllEvents()async{
  try{
    final data =await databases.listDocuments(databaseId: databaseId, collectionId: "events");
        return data.documents;
  }catch(e){
    print(e);
  }
}
// rsvp an event
Future rsvpEvent(List participants,String documentId)async {
final userId=SavedData.getUserId();
participants.add(userId);
try{
  await databases.updateDocument(databaseId: databaseId, collectionId: "events", documentId: documentId,
  data: {
    "participants":participants

  });
  return true;
}
catch(e){
  print(e);
  return false;
}



}
// list all event created by the user
Future manageEvents()async{
final userId=SavedData.getUserId();
  try{
    final data =await databases.listDocuments(databaseId: databaseId, collectionId: "events",
    queries: [Query.equal("createdBy",userId)]
    );
    return data.documents;
  }catch(e){
    print(e);
  }
}

// update the edited event

Future<void> updateEvent(
    String name,
    String desc,
    String image,
    String location,
    String datetime,
    String createdBy,
    bool isInPersonOrNot,
    String guest,
    String sponsers,
    String docID
    )async{
  return await databases.updateDocument(databaseId: databaseId, collectionId: "events", documentId: docID, data: {
    "name":name,
    "description":desc,
    "image":image,
    "location":location,
    "datetime":datetime,
    "createdBy":createdBy,
    "isInPerson":isInPersonOrNot,
    "guests":guest,
    "sponsers":sponsers
  }).then((value)=> print("Event Updated")).catchError((e)=>print(e));

}

// deleting an event
Future deleteEvent(String  docID)async{
  try{
    final response=await databases.deleteDocument(databaseId: databaseId, collectionId: "events", documentId: docID);
    print(response);
  }catch(e){
    print(e);



  }




}







