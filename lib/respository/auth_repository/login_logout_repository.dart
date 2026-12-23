import 'package:flutter_provider_straterkit2/configs/res/app_url.dart';
import 'package:flutter_provider_straterkit2/data/network/BaseApiServices.dart';
import 'package:flutter_provider_straterkit2/data/network/NetworkApiService.dart';

class LoginLogoutRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> loginApi(Map<String, dynamic> data) =>
      _apiServices.getPostApiResponse(AppUrl.login, data);

  Future<void> logoutApi(String refreshToken) =>
      _apiServices.getPostApiResponse(AppUrl.logout, {'refreshToken': refreshToken});
}
