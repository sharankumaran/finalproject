import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finalproject/utilities/FORMATTER/formatter.dart';

class UserModel {
  final String id;
  String firstname;
  String lastname;
  final String username;
  final String email;
  String phonenumber;
  String profilepicture;
  String publicId;

  //constructor
  UserModel({
    required this.id,
    required this.email,
    required this.firstname,
    required this.lastname,
    required this.phonenumber,
    required this.profilepicture,
    required this.username,
    this.publicId = '',
  });

  //helper function to get full name
  String get fullname => '$firstname $lastname';

  //helper function to format phone number
  String get formatphoneNumber => TFormatter.formatPhoneNumber(phonenumber);

  //static function to split full name into first and last name
  static List<String> nameParts(fullname) => fullname.split('');

  //static function to generate a username from the full name
  static String generateUsername(fullname) {
    List<String> nameparts = fullname.split('');
    String firstname = nameparts[0].toLowerCase();
    String lastname = nameparts.length > 1 ? nameparts[1].toLowerCase() : '';
    String camelUsername = '$firstname$lastname'; //combine first and last name
    String usernamewithPrefix = 'cwt_$camelUsername'; //add-----cwt=>prefix
    return usernamewithPrefix;
  }

  //static function to create an empty user model
  static UserModel empty() => UserModel(
    id: '',
    email: '',
    firstname: '',
    lastname: '',
    phonenumber: '',
    profilepicture: '',
    username: '',
  );
  //convert model to json structure for storing data in firebase
  Map<String, dynamic> tojson() {
    return {
      'firstName': firstname,
      'lastname': lastname,
      'UserName': username,
      'E-Mail': email,
      'Phone-Number': phonenumber,
      'Profilepicture': profilepicture,
      'publicId': publicId,
    };
  }

  //factory method to create a usermodel from a firebase document snapshot

  factory UserModel.fromsnapshot(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    if (document.data() != null) {
      final data = document.data()!;
      return UserModel(
        id: document.id,
        email: data['E-mail'] ?? '',
        firstname: data['firstName'] ?? '',
        lastname: data['lastname'] ?? '',
        phonenumber: data['Phone-Number'] ?? '',
        profilepicture: data['ProfilePicture'] ?? '',
        username: data['UserName'] ?? '',
        publicId: data['publicId'],
      );
    } else {
      return UserModel.empty();
    }
  }
}
