// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wellbeing_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WellbeingEntryImpl _$$WellbeingEntryImplFromJson(Map<String, dynamic> json) =>
    _$WellbeingEntryImpl(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      date: DateTime.parse(json['date'] as String),
      mood: (json['mood'] as num).toInt(),
      energy: (json['energy'] as num).toInt(),
      sleep: (json['sleep'] as num).toInt(),
      activities:
          (json['activities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$WellbeingEntryImplToJson(
  _$WellbeingEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'date': instance.date.toIso8601String(),
  'mood': instance.mood,
  'energy': instance.energy,
  'sleep': instance.sleep,
  'activities': instance.activities,
  'note': instance.note,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
