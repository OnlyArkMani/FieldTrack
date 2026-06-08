import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response_parser.freezed.dart';
part 'api_response_parser.g.dart';

@Freezed(genericArgumentFactories: true)
class ApiResponseParser<T> with _$ApiResponseParser<T> {
  const factory ApiResponseParser({
    required bool success,
    required String message,
    T? data,
    String? timestamp,
  }) = _ApiResponseParser;

  factory ApiResponseParser.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$ApiResponseParserFromJson(json, fromJsonT);
}
