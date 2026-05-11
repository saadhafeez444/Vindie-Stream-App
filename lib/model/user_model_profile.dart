// class UserModelProfile{
//   String? uid;
//   String? fullname;
//   String? email;
//   String? profilepic;
//   String? aboutMe;
//   UserModelProfile({this.uid, this.fullname, this.email, this.profilepic, required this.aboutMe});
//   UserModelProfile.fromMap(Map<String, dynamic> map) {
//     uid = map["uid"];
//     fullname = map["fullname"];
//     email = map["email"];
//     profilepic = map["profilepic"];
//     aboutMe = map["aboutMe"];
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       "uid" : uid,
//       "aboutMe": aboutMe,
//       "fullname" : fullname,
//       "email" : email,
//       "profilepic" : profilepic,
//     };
//   }
//
// }
class UserModelProfile {
  String? uid;
  String? fullname;
  String? email;
  String? profilepic;
  String? aboutMe;
  String? phoneNumber;
  String? gender;
  String? country;
  String? facebook;
  String? youtube;
  String? twitter;
  String? linkedin;
  String? instagram;

  UserModelProfile({
    this.uid,
    this.fullname,
    this.email,
    this.profilepic,
    this.aboutMe,
    this.phoneNumber,
    this.gender,
    this.country,
    this.facebook,
    this.youtube,
    this.twitter,
    this.linkedin,
    this.instagram,
  });

  // Convert from Map
  UserModelProfile.fromMap(Map<String, dynamic> map) {
    uid = map["uid"];
    fullname = map["fullname"];
    email = map["email"];
    profilepic = map["profilepic"];
    aboutMe = map["aboutMe"];
    phoneNumber = map["phoneNumber"];
    gender = map["gender"];
    country = map["country"];
    facebook = map["facebook"];
    youtube = map["youtube"];
    twitter = map["twitter"];
    linkedin = map["linkedin"];
    instagram = map["instagram"];
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "fullname": fullname,
      "email": email,
      "profilepic": profilepic,
      "aboutMe": aboutMe,
      "phoneNumber": phoneNumber,
      "gender": gender,
      "country": country,
      "facebook": facebook,
      "youtube": youtube,
      "twitter": twitter,
      "linkedin": linkedin,
      "instagram": instagram,
    };
  }
}


