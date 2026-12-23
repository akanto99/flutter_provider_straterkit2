abstract class BaseApiServices {
  Future<dynamic> getGetApiResponse(String url, {Map<String, dynamic>? query});

  Future<dynamic> getPostApiResponse(String url, Map<String, dynamic> data);

  Future<dynamic> getPutApiResponse(String url, Map<String, dynamic> data);

  Future<dynamic> getDeleteApiResponse(String url, [Map<String, dynamic>? data]);

  /// multipart/form-data upload: text [fields] + one file under the field name `file`.
  Future<dynamic> getMultipartApiResponse(String url, Map<String, String> fields, String filePath);
}
