import 'dart:convert';

import 'package:characters/characters.dart';
import 'package:senfy/core/calendar.dart';
import 'package:senfy/core/entry_type.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/core/money.dart';
import 'package:senfy/features/companion/domain/companion.dart';

abstract final class CompanionCodec {
  static const _format = 'senfy_companion';
  static const _version = 1;
  static const _entryCodes = <EntryType, String>{
    .expense: 'expense',
    .income: 'income',
  };

  static String encode(CompanionProgress progress) =>
      jsonEncode(<String, Object?>{
        'format': _format,
        'version': _version,
        'species': progress.species?.code,
        'name': progress.name,
        'completedDays': progress.completedDays.toList(),
        'reviewedWeeks': progress.reviewedWeeks.toList(),
        'firstPlanCompleted': progress.firstPlanCompleted,
        'journey': <String, Object?>{
          'entries': <String, Object?>{
            for (final entry in progress.journey.entries.entries)
              entry.key: _entryCodes[entry.value],
          },
          'recordDays': progress.journey.recordDays.toList(),
          'petDays': progress.journey.petDays.toList(),
          'decorationDays': progress.journey.decorationDays.toList(),
          'backupDays': progress.journey.backupDays.toList(),
          'planMonths': progress.journey.planMonths.toList(),
          'claimedStages': <String, Object?>{
            for (final entry in progress.journey.claimedStages.entries)
              entry.key.code: entry.value,
          },
        },
        'plan': switch (progress.plan) {
          null => null,
          final plan => <String, Object?>{
            'month': plan.month,
            'currency': plan.currency.code,
            'limit': plan.limit,
          },
        },
        'room': <String, Object?>{
          for (final entry in progress.room.entries)
            entry.key.code: entry.value.code,
        },
      });

  static CompanionProgress decode(String source) {
    try {
      final Object? decoded = jsonDecode(source);
      if (decoded is! Map<String, Object?> ||
          decoded['format'] != _format ||
          decoded['version'] != _version) {
        throw const FormatException();
      }
      final speciesValue = decoded['species'];
      final name = decoded['name'];
      final firstPlan = decoded['firstPlanCompleted'];
      if (name is! String ||
          name != name.trim() ||
          name.characters.length > 24 ||
          name.contains(RegExp(r'[\x00-\x1f\x7f]')) ||
          firstPlan is! bool ||
          (speciesValue == null ? name.isNotEmpty : name.isEmpty)) {
        throw const FormatException();
      }
      final species = speciesValue == null
          ? null
          : _enumValue(PetSpecies.values, speciesValue, (value) => value.code);
      final days = _dates(decoded['completedDays']);
      final weeks = _dates(decoded['reviewedWeeks']);
      if (weeks.any((value) => parseDate(value).weekday != DateTime.monday)) {
        throw const FormatException();
      }
      final planValue = decoded['plan'];
      MonthlySpendingPlan? plan;
      if (planValue != null) {
        if (planValue is! Map<String, Object?>) {
          throw const FormatException();
        }
        final month = planValue['month'];
        final currency = planValue['currency'];
        final limit = planValue['limit'];
        if (month is! String ||
            currency is! String ||
            limit is! int ||
            limit <= 0 ||
            limit > maxMinor ||
            !firstPlan) {
          throw const FormatException();
        }
        parseDate('$month-01');
        plan = MonthlySpendingPlan(
          month: month,
          currency: Currency.fromCode(currency),
          limit: limit,
        );
      }
      final roomValue = decoded['room'];
      if (roomValue is! Map<String, Object?>) {
        throw const FormatException();
      }
      final room = <RoomSlot, RoomItem>{};
      final journey = _journey(decoded['journey']);
      final marks =
          days.length +
          weeks.length +
          (firstPlan ? 1 : 0) +
          journey.petDays.length +
          journey.rewardMarks;
      for (final entry in roomValue.entries) {
        final slot = _enumValue(
          RoomSlot.values,
          entry.key,
          (value) => value.code,
        );
        final item = _enumValue(
          RoomItem.values,
          entry.value,
          (value) => value.code,
        );
        if (item.slot != slot || (!item.premium && !item.unlocked(marks))) {
          throw const FormatException();
        }
        room[slot] = item;
      }
      if (!room.containsKey(RoomSlot.bed)) {
        throw const FormatException();
      }
      final progress = CompanionProgress(
        species: species,
        name: name,
        completedDays: days,
        reviewedWeeks: weeks,
        firstPlanCompleted: firstPlan,
        plan: plan,
        room: room,
        journey: journey,
      );
      for (final claim in journey.claimedStages.entries) {
        if (claim.value > 0 &&
            progress.quest(claim.key).current <
                claim.key.targetFor(claim.value - 1)) {
          throw const FormatException();
        }
      }
      return progress;
    } catch (_) {
      throw const DomainFailure(.backup);
    }
  }

  static CompanionJourney _journey(Object? value) {
    if (value == null) {
      return CompanionJourney();
    }
    if (value is! Map<String, Object?>) {
      throw const FormatException();
    }
    final rawEntries = value['entries'];
    final rawClaims = value['claimedStages'];
    if (rawEntries is! Map<String, Object?> ||
        rawEntries.length > 100000 ||
        rawClaims is! Map<String, Object?>) {
      throw const FormatException();
    }
    final entries = <String, EntryType>{};
    for (final entry in rawEntries.entries) {
      if (entry.key.isEmpty) {
        throw const FormatException();
      }
      entries[entry.key] = _enumValue(
        EntryType.values,
        entry.value,
        (type) => _entryCodes[type]!,
      );
    }
    final claims = <CompanionQuestTrack, int>{};
    for (final entry in rawClaims.entries) {
      final track = _enumValue(
        CompanionQuestTrack.values,
        entry.key,
        (track) => track.code,
      );
      final stages = entry.value;
      if (stages is! int || stages < 0 || stages > 10000) {
        throw const FormatException();
      }
      claims[track] = stages;
    }
    final rawMonths = value['planMonths'];
    if (rawMonths is! List<Object?>) {
      throw const FormatException();
    }
    final months = <String>{};
    for (final month in rawMonths) {
      if (month is! String || !months.add(month)) {
        throw const FormatException();
      }
      parseDate('$month-01');
    }
    return CompanionJourney(
      entries: entries,
      claimedStages: claims,
      recordDays: _dates(value['recordDays']),
      petDays: _dates(value['petDays']),
      decorationDays: _dates(value['decorationDays']),
      backupDays: _dates(value['backupDays']),
      planMonths: months,
    );
  }

  static T _enumValue<T extends Enum>(
    List<T> values,
    Object? value,
    String Function(T) code,
  ) {
    if (value is! String) {
      throw const FormatException();
    }
    return values.firstWhere((item) => code(item) == value);
  }

  static Set<String> _dates(Object? value) {
    if (value is! List<Object?> || value.length > 100000) {
      throw const FormatException();
    }
    final result = <String>{};
    for (final date in value) {
      if (date is! String || !result.add(date)) {
        throw const FormatException();
      }
      parseDate(date);
    }
    return result;
  }
}
