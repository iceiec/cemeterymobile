import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class PayMongoCall {
  static Future<ApiCallResponse> call({
    int? amount,
    String? currency = 'PHP',
    String? paymentmethod = '',
    String? paymentfor = '',
    String? location,
    String? transactionid = '',
  }) async {
    location ??= 'Nitche';

    final ffApiRequestBody = '''
{
  "data": {
    "attributes": {
      "amount": ${amount},
      "currency": "PHP",
      "payment_method_types": [
        "card",
        "gcash"
      ],
      "Reference no.": "${escapeStringForJson(transactionid)}",
      "success_url": "tomb://tombmobile.com/receiptnew",
      "cancel_url": "tomb://tombmobile.com/dashboard",
      "line_items": [
        {
          "name": "${escapeStringForJson(paymentfor)}",
          "Reference no.": "${escapeStringForJson(transactionid)}",
          "quantity": 1,
          "amount": ${amount},
          "currency": "PHP"
        }
      ]
    }
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PayMongo',
      apiUrl: 'https://api.paymongo.com/v1/checkout_sessions',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Basic c2tfdGVzdF96cUFDWlRBNGpDOHpKYUtlUnFQeU52d3Y6',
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

class PayMongoRetrievePaymentCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'PayMongoRetrievePayment',
      apiUrl: 'https://api.paymongo.com/v1/payments',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Basic c2tfdGVzdF96cUFDWlRBNGpDOHpKYUtlUnFQeU52d3Y6',
      },
      params: {
        'client_reference_id ': 1,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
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
