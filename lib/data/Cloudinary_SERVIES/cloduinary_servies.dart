import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:finalproject/apis.dart';
import 'package:finalproject/keys.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class CloduinaryServies extends GetxController {
  static CloduinaryServies get instance => Get.find();

  //variables
  final _dio = dio.Dio();

  //UPLOAD PROFILE PICTURE BY USING  CLOUDINARY

  Future<dio.Response> uploadImage(File image, String foldername) async {
    try {
      //-----------we create a file for apis please see that
      String api = Apis.uploadApi(Keys.cloudname);
      final formdata = dio.FormData.fromMap({
        'upload_preset': Keys.uploadPreset,
        'folder': Keys.profileFolder,
        'file': await dio.MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
      });
      dio.Response response = await dio.Dio().post(api, data: formdata);
      return response;
    } catch (e) {
      throw 'Failed to upload profile picture.Please try Again';
    }
  }

  //--------DELETE UPDATE PROFILE PICTURE
  Future<dio.Response> deleteImage(String publicId) async {
    try {
      String api = Apis.deleteApi(Keys.cloudname);

      int timestamp = (DateTime.now().microsecondsSinceEpoch / 1000).round();

      String signatureBase =
          'publicId=$publicId&timestamp=$timestamp${Keys.apiSecret}';
      String signature = sha1.convert(utf8.encode(signatureBase)).toString();

      final formdata = dio.FormData.fromMap({
        'publicId': publicId,
        'apikey': Keys.apikey,
        'timestamp': timestamp,
        'signature': signature,
      });

      dio.Response response = await dio.Dio().post(api, data: formdata);

      return response;
    } catch (e) {
      throw 'Something went Wrong please try again';
    }
  }
}
