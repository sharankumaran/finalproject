class Apis {
  static String uploadApi(String cloudname) =>
      'https://api.cloudinary.com/v1_1/$cloudname/image/upload';

  static String deleteApi(String cloudname) =>
      'https://api.cloudinary.com/v1_1/$cloudname/image/destroy';
}
