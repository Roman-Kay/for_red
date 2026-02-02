import 'package:json_annotation/json_annotation.dart';
import 'fundraising_item.dart';
part 'fundraising_response.g.dart';

@JsonSerializable()
class Pagination {
  @JsonKey(name: 'current_page')
  final int currentPage;
  @JsonKey(name: 'last_page')
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _perPageFromJson)
  final int perPage;
  @JsonKey()
  final int total;

  Pagination({required this.currentPage, required this.lastPage, required this.perPage, required this.total});

  factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);
  Map<String, dynamic> toJson() => _$PaginationToJson(this);

  static int _perPageFromJson(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 15;
    return 15;
  }
}

@JsonSerializable()
class FundraisingResponse {
  @JsonKey()
  final List<FundraisingItem> data;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final List<dynamic>? payload;
  @JsonKey()
  final Pagination pagination;

  FundraisingResponse({required this.data, this.payload, required this.pagination});

  factory FundraisingResponse.fromJson(Map<String, dynamic> json) => _$FundraisingResponseFromJson(json);
  Map<String, dynamic> toJson() => _$FundraisingResponseToJson(this);
}
