// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentMethod _$PaymentMethodFromJson(Map<String, dynamic> json) =>
    PaymentMethod(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String,
      last4: json['last4'] as String?,
    );

Map<String, dynamic> _$PaymentMethodToJson(PaymentMethod instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'icon': instance.icon,
      'last4': instance.last4,
    };

PaymentMethodsResponse _$PaymentMethodsResponseFromJson(
  Map<String, dynamic> json,
) => PaymentMethodsResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => PaymentMethod.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PaymentMethodsResponseToJson(
  PaymentMethodsResponse instance,
) => <String, dynamic>{'data': instance.data};
