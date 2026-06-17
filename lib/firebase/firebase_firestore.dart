
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo/models/taskmodel.dart';
import 'package:todo/models/usermodel.dart';

class FirebaseFunctions {
 static CollectionReference<Taskmodel> getTaskscollection(String userid){ 
  return 
  getUsercollection().doc(userid).collection('tasks').
  withConverter<Taskmodel>
  (fromFirestore: (snapshot, _) => Taskmodel.fromJson(snapshot.data()!),
   toFirestore: (taskmodel , _) => taskmodel.toJson());
  }

  static Future<void> addTaskFirestore(Taskmodel taskmodel,String userid) async{
      CollectionReference<Taskmodel> taskscollection = getTaskscollection(userid);
     DocumentReference<Taskmodel> docref = taskscollection.doc();
     taskmodel.id = docref.id;
     return docref.set(taskmodel);
    }
    static Future <List<Taskmodel>> getTasks(String userid)async{
      CollectionReference<Taskmodel> taskscollection = getTaskscollection(userid);
  QuerySnapshot<Taskmodel> snapshot = await taskscollection.get();
  return snapshot.docs.map((doc) => doc.data()).toList();
    }

    static Future<void> deleteTask(String id,String userid)async{
      CollectionReference<Taskmodel> taskscollection = getTaskscollection(userid);
      return taskscollection.doc(id).delete();
    }

    static CollectionReference<Usermodel> getUsercollection(){ 
  return 
  FirebaseFirestore.instance.collection('users').withConverter<Usermodel>
  (fromFirestore: (snapshot, _) => Usermodel.fromJson(snapshot.data()!),
   toFirestore: (usermodel , _) => usermodel.toJson());
  }

   static Future <Usermodel?> register(String email,String password,String name)async{
    final credential = await  FirebaseAuth .instance.createUserWithEmailAndPassword(email: email, password: password);
    credential.user!.uid;
    Usermodel usermodel = Usermodel(id: credential.user!.uid, name: name, email: email);
    CollectionReference <Usermodel> usercollection = getUsercollection();
  await usercollection.doc(credential.user!.uid).set(usermodel);
    return usermodel;
    }

    static Future <Usermodel?> login(String email,String password)async{
    final credential = await  FirebaseAuth .instance.signInWithEmailAndPassword(email: email, password: password);
    credential.user!.uid;
    final userCollection = getUsercollection();
    final doc = await userCollection.doc(credential.user!.uid).get();
    return doc.data();
    }
    static Future<void> signOut()async{
      await FirebaseAuth.instance.signOut();
    }
  }
