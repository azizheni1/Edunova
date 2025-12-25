import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class UploadImageToImgbbCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? image,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Upload image to imgbb',
      apiUrl:
          'https://api.imgbb.com/1/upload?key=cdcd4033430235ecc52f3568391cb33b',
      callType: ApiCallType.POST,
      headers: {},
      params: {
        'image': image,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic imageURL(dynamic response) => getJsonField(
        response,
        r'''$.data.url''',
      );
}

class UploadInternershipImageToImgBBCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? image,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'upload internership Image to imgBB',
      apiUrl:
          'https://api.imgbb.com/1/upload?key=449f9bc2f95456446c247df08f29e5d0',
      callType: ApiCallType.POST,
      headers: {},
      params: {
        'image': image,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic imageUrl(dynamic response) => getJsonField(
        response,
        r'''$.data.url''',
      );
}

class UploadPostImageCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? image,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'upload post image',
      apiUrl:
          'https://api.imgbb.com/1/upload?key=9765f91e9785088e5b8142251864ccd6',
      callType: ApiCallType.POST,
      headers: {},
      params: {
        'image': image,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic imageUrl(dynamic response) => getJsonField(
        response,
        r'''$.data.url''',
      );
}

class DeepseekCall {
  static Future<ApiCallResponse> call({
    String? apikey =
        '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',
    String? prompt = '',
  }) async {
    final ffApiRequestBody = '''
{
  "model": "deepseek/deepseek-r1-distill-qwen-32b",
  "messages": [
    {
      "role": "user",
      "content": ${escapeStringForJson(prompt)}
    }
  ]
}
''';
    return ApiManager.instance.makeApiCall(
      callName: 'deepseek',
      apiUrl: 'https://openrouter.ai/api/v1/chat/completions',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'Bearer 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',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? createdTimeStamp(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.created''',
      ));
  static String? role(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.choices[:].message.role''',
      ));
  static String? textResponse(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.choices[:].message.content''',
      ));
}

class PostAyrshareCall {
  static Future<ApiCallResponse> call({
    String? post = '',
    List<String>? platformsList,
    String? mediaUrls = '',
  }) async {
    final platforms = _serializeList(platformsList);

    final ffApiRequestBody = '''
{
  "post": "${escapeStringForJson(post)}",
  "platforms": ${platforms},
  "mediaUrls": "${escapeStringForJson(mediaUrls)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'postAyrshare',
      apiUrl: 'https://api.ayrshare.com/api/post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer FC9BE493-5E8E44EF-90E07EA9-447554F5',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OpenTriviaQuizCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'OpenTriviaQuiz',
      apiUrl: 'https://opentdb.com/api.php?amount=10&type=multiple',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? results(dynamic response) => getJsonField(
        response,
        r'''$.results''',
        true,
      ) as List?;
  static List<String>? questionText(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].question''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? correct(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].correct_answer''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? wrong1(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].incorrect_answers[0]''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? wrong2(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].incorrect_answers[1]''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? wrong3(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].incorrect_answers[2]''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GenerateQuizCertificateCall {
  static Future<ApiCallResponse> call() async {
    final ffApiRequestBody = '''
{
  "html": "<html><head><style>body { font-family: Arial, sans-serif; text-align: center; background: #f3f4ff; } .card { width: 700px; margin: 60px auto; padding: 40px; border-radius: 24px; background: white; box-shadow: 0 12px 40px rgba(0,0,0,0.08); border: 4px solid #5b4bff; } .title { font-size: 32px; font-weight: 700; color: #5b4bff; margin-bottom: 8px; } .subtitle { font-size: 18px; color: #666; margin-bottom: 32px; } .score { font-size: 48px; font-weight: 700; color: #3bb273; margin-bottom: 8px; } .meta { font-size: 16px; color: #555; margin-top: 16px; } .footer { font-size: 14px; color: #999; margin-top: 40px; }</style></head><body><div class='card'><div class='title'>Certificate of Achievement</div><div class='subtitle'>for completing the quiz \\"{{quizTitle}}\\"</div><div class='score'>{{score}} / {{total}}</div><div class='meta'>Date: {{date}}</div><div class='footer'>EduNova Quiz Platform</div></div></body></html>"
}
''';
    return ApiManager.instance.makeApiCall(
      callName: 'GenerateQuizCertificate',
      apiUrl: 'https://v2.api2pdf.com/chrome/pdf/html',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PushNotifCall {
  static Future<ApiCallResponse> call() async {
    final ffApiRequestBody = '''
{
  "app_id": "5cba954b-e4cd-4169-9b69-f4b1ead4c9c2",
  "included_segments": [
    "Subscribed Users"
  ],
  "headings": {
    "en": "New Internship 🎓"
  },
  "contents": {
    "en": "A new internship has been published. Apply now!"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Push Notif',
      apiUrl: 'https://onesignal.com/api/v1/notifications',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'os_v2_app_ls5jks7ezvawtg3j6sy6vvgjyjhksfpy6yee3b5wom6empcatgxhtyeb7vxugt5gtzbui5hpwcf75s5tp3sy2dmzgnkpezkymqvl7mq',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PlagiatCall {
  static Future<ApiCallResponse> call({
    String? text = '',
  }) async {
    final ffApiRequestBody = '''
{
  "text": "${escapeStringForJson(text)}",
  "language": "en",
  "includeCitations": false,
  "scrapeSources": false
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Plagiat',
      apiUrl:
          'https://plagiarism-checker-and-auto-citation-generator-multi-lingual.p.rapidapi.com/plagiarism',
      callType: ApiCallType.POST,
      headers: {
        'x-rapidapi-host':
            'plagiarism-checker-and-auto-citation-generator-multi-lingual.p.rapidapi.com',
        'x-rapidapi-key': '94020f975amsh7dd3a257bcf734cp107653jsn77b1fbe39083',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? percent(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.percentPlagiarism''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
