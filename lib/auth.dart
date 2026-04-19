
//ttttt 699e246a0037c27a1f36--64b4fc61e5f4aa023618
import 'package:appwrite/appwrite.dart';
import 'package:event_management_app/database.dart';
import 'package:event_management_app/saved_data.dart';

// Initialize the client once
Client client = Client()
    .setEndpoint('https://cloud.appwrite.io/v1')
    .setProject('699e246a0037c27a1f36')

    .setSelfSigned(status: true);

Account account = Account(client);

// Register User
Future<String> createUser(String name, String email, String password) async {
try {
final user = await account.create(
userId: ID.unique(),
email: email,    // Changed from hardcoded string to variable
password: password, // Changed from hardcoded string to variable
name: name,      // Changed from hardcoded string to variable
);
await saveUserData(name, email, user.$id);
return "success";
} on AppwriteException catch (e) {
return e.message.toString();
} catch (e) {
return "An unexpected error occurred";
}
}

// Login User
Future<bool> loginUser(String email, String password) async {
try {
await account.createEmailPasswordSession(email: email, password: password);
final user=await account.get();
await SavedData.saveUserId(user.$id);
await getUserData();
return true;
} on AppwriteException catch (e) {
return false;
}
}

// Logout the user
Future<void> logoutUser() async {
await account.deleteSession(sessionId: 'current');
}

// Check session
Future<bool> checkSessions() async {
try {
await account.getSession(sessionId: 'current');
return true;
} catch (e) {
return false;
}
}







