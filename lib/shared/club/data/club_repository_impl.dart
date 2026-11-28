import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/core/network/base_repository.dart';
import 'package:seating_generator_web/shared/club/data/requests/add_club_game_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/create_club_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/club_check_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/clubs_list_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/clubs_my_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/delete_game_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/edit_club_description_photo_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/edit_club_description_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/edit_club_game_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/get_club_game_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/get_club_rating_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/get_club_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/get_default_rating_period_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/get_hide_date_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/update_default_rating_period_request.dart';
import 'package:seating_generator_web/shared/club/data/requests/update_hide_date_request.dart';
import 'package:seating_generator_web/shared/club/domain/models/club_model.dart';
import 'package:seating_generator_web/shared/game/domain/models/game_result_model.dart';
import 'package:seating_generator_web/shared/club/domain/models/rating_model.dart';
import 'package:seating_generator_web/shared/club/domain/club_repository.dart';
import 'package:seating_generator_web/shared/club/data/requests/club_tables_rating_request.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart' as pb;
import 'package:seating_generator_web/utils.dart';
import 'package:seating_generator_web/utils/downloader/downloader.dart';

class ClubRepositoryImpl extends BaseRepository implements ClubRepository {
  ClubRepositoryImpl(super.client);

  @override
  Future<int> addGame(pb.ClubGameResult result, int clubId) {
    return AddClubGameRequest(clubId: clubId, result: result).execute(client).then((value) => value.gameId);
  }

  @override
  Future<RatingModel> getRating({
    required int clubId,
    required DateTimeRange? range,
  }) {
    return GetClubRatingRequest(range: range, clubId: clubId).execute(client).then((event) {
      return RatingModel.fromProto(event);
    });
  }

  @override
  Future<List<GameResultModel>> getGames({
    required int clubId,
    required DateTimeRange range,
    String sort = 'desc',
  }) {
    return ClubTablesRatingRequest(range: range, clubId: clubId, sort: sort).execute(client).then((event) {
      return event.item.map(GameResultModel.fromProto).toList();
    });
  }

  @override
  Future<pb.ClubGameResult> getGame(int gameId, int clubId) {
    return GetClubGameRequest(clubId: clubId, gameId: gameId).execute(client);
  }

  @override
  Future<bool> isOwner(int clubId) async {
    return ClubCheckRequest(clubId: clubId).execute(client).then((value) => true).onError((error, stackTrace) => false);
  }

  @override
  Future editGame(pb.ClubGameResult result, int clubId, int gameId) {
    return EditClubGameRequest(clubId: clubId, gameId: gameId, result: result).execute(client);
  }

  @override
  Future downloadRating({
    required int clubId,
    required DateTimeRange range,
    Rect? sharePositionOrigin,
  }) async {
    final response = await client.get<Uint8List>(
      '/api/club/$clubId/rating/download?date-start=${dateFormatForRequests.format(range.start)}&date-end=${dateFormatForRequests.format(range.end)}',
    );

    await downloadFile(
      bytes: response.data ?? Uint8List(0),
      fileName: 'rating.xlsx',
      sharePositionOrigin: sharePositionOrigin,
    );
  }

  @override
  Future downloadStats({
    required int clubId,
    required DateTimeRange range,
    Rect? sharePositionOrigin,
  }) async {
    final response = await client.get<Uint8List>(
      '/api/club/$clubId/rating/download-stats?date-start=${dateFormatForRequests.format(range.start)}&date-end=${dateFormatForRequests.format(range.end)}',
    );

    await downloadFile(
      bytes: response.data ?? Uint8List(0),
      fileName: 'stats.xlsx',
      sharePositionOrigin: sharePositionOrigin,
    );
  }

  @override
  Future<ClubModel> getClub({required int id}) {
    return GetClubRequest(id: id).execute(client).then(
          (value) => ClubModel.fromProto(value),
        );
  }

  @override
  Future<List<ClubModel>> getClubs({bool onlyMy = false}) {
    final Future<pb.ClubsEventOut> result;
    if (onlyMy) {
      result = ClubsMyRequest().execute(client);
    } else {
      result = ClubsListRequest().execute(client);
    }
    return result.then(
      (value) => value.club.map((e) => ClubModel.fromProto(e)).toList(),
    );
  }

  @override
  Future<DateTime?> getHideDate({required int id}) =>
      GetHideDateRequest(id.toString()).execute(client).then((value) => DateTime.tryParse(value.date));

  @override
  Future<void> updateHideDate({required int id, required DateTime? dateTime}) =>
      UpdateHideDateRequest(clubId: id.toString(), dateTime: dateTime).execute(client);

  @override
  Future<DateTimeRange?> getDefaultRatingPeriod({required int id}) =>
      GetDefaultRatingPeriodRequest(id.toString()).execute(client).then((value) {
        final start = dateFormatForRequests.tryParse(value.dateStart);
        final end = dateFormatForRequests.tryParse(value.dateEnd);
        if (start == null || end == null) {
          return null;
        }
        return DateTimeRange(start: start, end: end);
      });

  @override
  Future<void> updateDefaultRatingPeriod({required int id, required DateTimeRange? range}) =>
      UpdateDefaultRatingPeriodRequest(clubId: id.toString(), range: range).execute(client);

  @override
  Future<void> deleteGame({required int gameId, required int clubId}) =>
      DeleteGameRequest(clubId: clubId, gameId: gameId).execute(client);

  @override
  Future<void> updateDescription({
    required int clubId,
    required ClubModel club,
  }) async {
    final requestClub = pb.Club()
      ..id = club.id
      ..name = club.name
      ..description = club.description ?? '';

    if (club.imageUrl != null) {
      requestClub.imageUrl = club.imageUrl!;
    }
    if (club.groupLink != null) {
      requestClub.groupLink = club.groupLink!;
    }
    if (club.city != null) {
      requestClub.city = club.city!;
    }
    if (club.billedFor != null) {
      requestClub.billedFor = club.billedFor!.toIso8601String();
    }

    await EditClubDescriptionRequest(clubId: clubId, club: requestClub).execute(client);
  }

  @override
  Future<void> updatePhoto({
    required int clubId,
    required Uint8List bytes,
    required String fileName,
  }) =>
      EditClubDescriptionPhotoRequest(
        clubId: clubId,
        bytes: bytes,
        filename: fileName,
      ).execute(client);

  @override
  Future<ClubModel> createClub({
    required String name,
    String? description,
    String? groupLink,
  }) =>
      CreateClubRequest(
        name: name,
        description: description,
        groupLink: groupLink,
      ).execute(client).then(ClubModel.fromProto);
}
