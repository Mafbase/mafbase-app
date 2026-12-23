// This is a generated file - do not edit.
//
// Generated from seating-generator-proto/mafia.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use clientTypeDescriptor instead')
const ClientType$json = {
  '1': 'ClientType',
  '2': [
    {'1': 'unknownClient', '2': 0},
    {'1': 'webClient', '2': 1},
    {'1': 'mobileClient', '2': 2},
  ],
};

/// Descriptor for `ClientType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List clientTypeDescriptor = $convert.base64Decode(
    'CgpDbGllbnRUeXBlEhEKDXVua25vd25DbGllbnQQABINCgl3ZWJDbGllbnQQARIQCgxtb2JpbG'
    'VDbGllbnQQAg==');

@$core.Deprecated('Use bestMoveDescriptor instead')
const BestMove$json = {
  '1': 'BestMove',
  '2': [
    {'1': 'miss', '2': 0},
    {'1': 'half', '2': 1},
    {'1': 'full', '2': 2},
    {'1': 'one', '2': 3},
  ],
};

/// Descriptor for `BestMove`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List bestMoveDescriptor = $convert.base64Decode(
    'CghCZXN0TW92ZRIICgRtaXNzEAASCAoEaGFsZhABEggKBGZ1bGwQAhIHCgNvbmUQAw==');

@$core.Deprecated('Use gameWinDescriptor instead')
const GameWin$json = {
  '1': 'GameWin',
  '2': [
    {'1': 'city', '2': 0},
    {'1': 'mafia', '2': 1},
    {'1': 'draw', '2': 2},
  ],
};

/// Descriptor for `GameWin`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List gameWinDescriptor = $convert
    .base64Decode('CgdHYW1lV2luEggKBGNpdHkQABIJCgVtYWZpYRABEggKBGRyYXcQAg==');

@$core.Deprecated('Use fantasyStatusDescriptor instead')
const FantasyStatus$json = {
  '1': 'FantasyStatus',
  '2': [
    {'1': 'disabled', '2': 0},
    {'1': 'enabledForSelected', '2': 1},
    {'1': 'enabledForAll', '2': 2},
  ],
};

/// Descriptor for `FantasyStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List fantasyStatusDescriptor = $convert.base64Decode(
    'Cg1GYW50YXN5U3RhdHVzEgwKCGRpc2FibGVkEAASFgoSZW5hYmxlZEZvclNlbGVjdGVkEAESEQ'
    'oNZW5hYmxlZEZvckFsbBAC');

@$core.Deprecated('Use playerRoleDescriptor instead')
const PlayerRole$json = {
  '1': 'PlayerRole',
  '2': [
    {'1': 'citizen', '2': 0},
    {'1': 'maf', '2': 1},
    {'1': 'don', '2': 2},
    {'1': 'sheriff', '2': 3},
  ],
};

/// Descriptor for `PlayerRole`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List playerRoleDescriptor = $convert.base64Decode(
    'CgpQbGF5ZXJSb2xlEgsKB2NpdGl6ZW4QABIHCgNtYWYQARIHCgNkb24QAhILCgdzaGVyaWZmEA'
    'M=');

@$core.Deprecated('Use playerStatusDescriptor instead')
const PlayerStatus$json = {
  '1': 'PlayerStatus',
  '2': [
    {'1': 'alive', '2': 0},
    {'1': 'voted', '2': 1},
    {'1': 'deleted', '2': 2},
    {'1': 'killed', '2': 3},
  ],
};

/// Descriptor for `PlayerStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List playerStatusDescriptor = $convert.base64Decode(
    'CgxQbGF5ZXJTdGF0dXMSCQoFYWxpdmUQABIJCgV2b3RlZBABEgsKB2RlbGV0ZWQQAhIKCgZraW'
    'xsZWQQAw==');

@$core.Deprecated('Use tournamentSubscriptionTypeDescriptor instead')
const TournamentSubscriptionType$json = {
  '1': 'TournamentSubscriptionType',
  '2': [
    {'1': 'unknownTournamentSubscriptionType', '2': 0},
    {'1': 'tournamentWithAllAddons10Players', '2': 1},
  ],
};

/// Descriptor for `TournamentSubscriptionType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List tournamentSubscriptionTypeDescriptor =
    $convert.base64Decode(
        'ChpUb3VybmFtZW50U3Vic2NyaXB0aW9uVHlwZRIlCiF1bmtub3duVG91cm5hbWVudFN1YnNjcm'
        'lwdGlvblR5cGUQABIkCiB0b3VybmFtZW50V2l0aEFsbEFkZG9uczEwUGxheWVycxAB');

@$core.Deprecated('Use waitForPaymentStatusDescriptor instead')
const WaitForPaymentStatus$json = {
  '1': 'WaitForPaymentStatus',
  '2': [
    {'1': 'pending', '2': 0},
    {'1': 'succeeded', '2': 1},
    {'1': 'canceled', '2': 2},
  ],
};

/// Descriptor for `WaitForPaymentStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List waitForPaymentStatusDescriptor = $convert.base64Decode(
    'ChRXYWl0Rm9yUGF5bWVudFN0YXR1cxILCgdwZW5kaW5nEAASDQoJc3VjY2VlZGVkEAESDAoIY2'
    'FuY2VsZWQQAg==');

@$core.Deprecated('Use ratingSchemeDescriptor instead')
const RatingScheme$json = {
  '1': 'RatingScheme',
  '2': [
    {'1': 'oldFSM', '2': 0},
    {'1': 'minusFSM', '2': 1},
    {'1': 'mediagameMSL', '2': 2},
  ],
};

/// Descriptor for `RatingScheme`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List ratingSchemeDescriptor = $convert.base64Decode(
    'CgxSYXRpbmdTY2hlbWUSCgoGb2xkRlNNEAASDAoIbWludXNGU00QARIQCgxtZWRpYWdhbWVNU0'
    'wQAg==');

@$core.Deprecated('Use broadcastPhaseDescriptor instead')
const BroadcastPhase$json = {
  '1': 'BroadcastPhase',
  '2': [
    {'1': 'day', '2': 0},
    {'1': 'night', '2': 1},
    {'1': 'break_phase', '2': 2},
  ],
};

/// Descriptor for `BroadcastPhase`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List broadcastPhaseDescriptor = $convert.base64Decode(
    'Cg5Ccm9hZGNhc3RQaGFzZRIHCgNkYXkQABIJCgVuaWdodBABEg8KC2JyZWFrX3BoYXNlEAI=');

@$core.Deprecated('Use checklistItemKeyDescriptor instead')
const ChecklistItemKey$json = {
  '1': 'ChecklistItemKey',
  '2': [
    {'1': 'unknownChecklistItemKey', '2': 0},
    {'1': 'checklistGamesCount', '2': 1},
    {'1': 'checklistPlayers', '2': 2},
    {'1': 'checklistSeating', '2': 3},
    {'1': 'checklistBilling', '2': 4},
    {'1': 'checklistNotifyCoverage', '2': 5},
    {'1': 'checklistTableDescriptions', '2': 6},
    {'1': 'checklistTranslationBilling', '2': 7},
    {'1': 'checklistObsWidget', '2': 8},
    {'1': 'checklistObsScenes', '2': 9},
    {'1': 'checklistStreamMethod', '2': 10},
    {'1': 'checklistPhoneStream', '2': 11},
    {'1': 'checklistPhoneOperator', '2': 12},
  ],
};

/// Descriptor for `ChecklistItemKey`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List checklistItemKeyDescriptor = $convert.base64Decode(
    'ChBDaGVja2xpc3RJdGVtS2V5EhsKF3Vua25vd25DaGVja2xpc3RJdGVtS2V5EAASFwoTY2hlY2'
    'tsaXN0R2FtZXNDb3VudBABEhQKEGNoZWNrbGlzdFBsYXllcnMQAhIUChBjaGVja2xpc3RTZWF0'
    'aW5nEAMSFAoQY2hlY2tsaXN0QmlsbGluZxAEEhsKF2NoZWNrbGlzdE5vdGlmeUNvdmVyYWdlEA'
    'USHgoaY2hlY2tsaXN0VGFibGVEZXNjcmlwdGlvbnMQBhIfChtjaGVja2xpc3RUcmFuc2xhdGlv'
    'bkJpbGxpbmcQBxIWChJjaGVja2xpc3RPYnNXaWRnZXQQCBIWChJjaGVja2xpc3RPYnNTY2VuZX'
    'MQCRIZChVjaGVja2xpc3RTdHJlYW1NZXRob2QQChIYChRjaGVja2xpc3RQaG9uZVN0cmVhbRAL'
    'EhoKFmNoZWNrbGlzdFBob25lT3BlcmF0b3IQDA==');

@$core.Deprecated('Use checklistItemStatusDescriptor instead')
const ChecklistItemStatus$json = {
  '1': 'ChecklistItemStatus',
  '2': [
    {'1': 'unknownChecklistItemStatus', '2': 0},
    {'1': 'checklistTodo', '2': 1},
    {'1': 'checklistDone', '2': 2},
    {'1': 'checklistWarning', '2': 3},
    {'1': 'checklistLocked', '2': 4},
    {'1': 'checklistDismissed', '2': 5},
  ],
};

/// Descriptor for `ChecklistItemStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List checklistItemStatusDescriptor = $convert.base64Decode(
    'ChNDaGVja2xpc3RJdGVtU3RhdHVzEh4KGnVua25vd25DaGVja2xpc3RJdGVtU3RhdHVzEAASEQ'
    'oNY2hlY2tsaXN0VG9kbxABEhEKDWNoZWNrbGlzdERvbmUQAhIUChBjaGVja2xpc3RXYXJuaW5n'
    'EAMSEwoPY2hlY2tsaXN0TG9ja2VkEAQSFgoSY2hlY2tsaXN0RGlzbWlzc2VkEAU=');

@$core.Deprecated('Use loginEventDescriptor instead')
const LoginEvent$json = {
  '1': 'LoginEvent',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
    {
      '1': 'clientType',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.ClientType',
      '10': 'clientType'
    },
  ],
};

/// Descriptor for `LoginEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginEventDescriptor = $convert.base64Decode(
    'CgpMb2dpbkV2ZW50EhQKBWVtYWlsGAEgASgJUgVlbWFpbBIaCghwYXNzd29yZBgCIAEoCVIIcG'
    'Fzc3dvcmQSNQoKY2xpZW50VHlwZRgDIAEoDjIVLmdlbmVyYXRlZC5DbGllbnRUeXBlUgpjbGll'
    'bnRUeXBl');

@$core.Deprecated('Use tableSeatingDescriptor instead')
const TableSeating$json = {
  '1': 'TableSeating',
  '2': [
    {'1': 'nickname', '3': 1, '4': 3, '5': 9, '10': 'nickname'},
    {
      '1': 'referee',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'referee',
      '17': true
    },
    {'1': 'table', '3': 3, '4': 1, '5': 5, '10': 'table'},
    {
      '1': 'players',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.generated.Player',
      '10': 'players'
    },
    {
      '1': 'refereeModel',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '9': 1,
      '10': 'refereeModel',
      '17': true
    },
  ],
  '8': [
    {'1': '_referee'},
    {'1': '_refereeModel'},
  ],
};

/// Descriptor for `TableSeating`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tableSeatingDescriptor = $convert.base64Decode(
    'CgxUYWJsZVNlYXRpbmcSGgoIbmlja25hbWUYASADKAlSCG5pY2tuYW1lEh0KB3JlZmVyZWUYAi'
    'ABKAlIAFIHcmVmZXJlZYgBARIUCgV0YWJsZRgDIAEoBVIFdGFibGUSKwoHcGxheWVycxgEIAMo'
    'CzIRLmdlbmVyYXRlZC5QbGF5ZXJSB3BsYXllcnMSOgoMcmVmZXJlZU1vZGVsGAUgASgLMhEuZ2'
    'VuZXJhdGVkLlBsYXllckgBUgxyZWZlcmVlTW9kZWyIAQFCCgoIX3JlZmVyZWVCDwoNX3JlZmVy'
    'ZWVNb2RlbA==');

@$core.Deprecated('Use tableSeatingResultDescriptor instead')
const TableSeatingResult$json = {
  '1': 'TableSeatingResult',
  '2': [
    {
      '1': 'role',
      '3': 1,
      '4': 3,
      '5': 14,
      '6': '.generated.PlayerRole',
      '10': 'role'
    },
    {'1': 'score', '3': 2, '4': 3, '5': 1, '10': 'score'},
    {'1': 'died', '3': 3, '4': 1, '5': 5, '9': 0, '10': 'died', '17': true},
    {
      '1': 'win',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.generated.GameWin',
      '10': 'win'
    },
    {
      '1': 'bestMove',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.generated.BestMove',
      '10': 'bestMove'
    },
    {'1': 'addScore', '3': 6, '4': 3, '5': 1, '10': 'addScore'},
    {'1': 'minusScore', '3': 7, '4': 3, '5': 1, '10': 'minusScore'},
  ],
  '8': [
    {'1': '_died'},
  ],
};

/// Descriptor for `TableSeatingResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tableSeatingResultDescriptor = $convert.base64Decode(
    'ChJUYWJsZVNlYXRpbmdSZXN1bHQSKQoEcm9sZRgBIAMoDjIVLmdlbmVyYXRlZC5QbGF5ZXJSb2'
    'xlUgRyb2xlEhQKBXNjb3JlGAIgAygBUgVzY29yZRIXCgRkaWVkGAMgASgFSABSBGRpZWSIAQES'
    'JAoDd2luGAQgASgOMhIuZ2VuZXJhdGVkLkdhbWVXaW5SA3dpbhIvCghiZXN0TW92ZRgFIAEoDj'
    'ITLmdlbmVyYXRlZC5CZXN0TW92ZVIIYmVzdE1vdmUSGgoIYWRkU2NvcmUYBiADKAFSCGFkZFNj'
    'b3JlEh4KCm1pbnVzU2NvcmUYByADKAFSCm1pbnVzU2NvcmVCBwoFX2RpZWQ=');

@$core.Deprecated('Use updateHideDateRequestDescriptor instead')
const UpdateHideDateRequest$json = {
  '1': 'UpdateHideDateRequest',
  '2': [
    {'1': 'date', '3': 1, '4': 1, '5': 9, '10': 'date'},
  ],
};

/// Descriptor for `UpdateHideDateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateHideDateRequestDescriptor =
    $convert.base64Decode(
        'ChVVcGRhdGVIaWRlRGF0ZVJlcXVlc3QSEgoEZGF0ZRgBIAEoCVIEZGF0ZQ==');

@$core.Deprecated('Use tableSeatingItemDescriptor instead')
const TableSeatingItem$json = {
  '1': 'TableSeatingItem',
  '2': [
    {'1': 'gameId', '3': 1, '4': 1, '5': 5, '10': 'gameId'},
    {
      '1': 'seating',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.generated.TableSeating',
      '10': 'seating'
    },
    {
      '1': 'result',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.generated.TableSeatingResult',
      '9': 0,
      '10': 'result',
      '17': true
    },
    {'1': 'game', '3': 4, '4': 1, '5': 5, '10': 'game'},
    {'1': 'table', '3': 5, '4': 1, '5': 5, '10': 'table'},
  ],
  '8': [
    {'1': '_result'},
  ],
};

/// Descriptor for `TableSeatingItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tableSeatingItemDescriptor = $convert.base64Decode(
    'ChBUYWJsZVNlYXRpbmdJdGVtEhYKBmdhbWVJZBgBIAEoBVIGZ2FtZUlkEjEKB3NlYXRpbmcYAi'
    'ABKAsyFy5nZW5lcmF0ZWQuVGFibGVTZWF0aW5nUgdzZWF0aW5nEjoKBnJlc3VsdBgDIAEoCzId'
    'LmdlbmVyYXRlZC5UYWJsZVNlYXRpbmdSZXN1bHRIAFIGcmVzdWx0iAEBEhIKBGdhbWUYBCABKA'
    'VSBGdhbWUSFAoFdGFibGUYBSABKAVSBXRhYmxlQgkKB19yZXN1bHQ=');

@$core.Deprecated('Use seatingEventOutDescriptor instead')
const SeatingEventOut$json = {
  '1': 'SeatingEventOut',
  '2': [
    {
      '1': 'item',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.TableSeatingItem',
      '10': 'item'
    },
  ],
};

/// Descriptor for `SeatingEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List seatingEventOutDescriptor = $convert.base64Decode(
    'Cg9TZWF0aW5nRXZlbnRPdXQSLwoEaXRlbRgBIAMoCzIbLmdlbmVyYXRlZC5UYWJsZVNlYXRpbm'
    'dJdGVtUgRpdGVt');

@$core.Deprecated('Use loginEventOutDescriptor instead')
const LoginEventOut$json = {
  '1': 'LoginEventOut',
  '2': [
    {'1': 'token', '3': 1, '4': 1, '5': 9, '10': 'token'},
    {
      '1': 'recoveryToken',
      '3': 2,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'recoveryToken',
    },
    {
      '1': 'error',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.LoginEventOut.Error',
      '10': 'error'
    },
    {'1': 'id', '3': 4, '4': 1, '5': 5, '9': 0, '10': 'id', '17': true},
    {
      '1': 'refreshToken',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'refreshToken',
      '17': true
    },
  ],
  '4': [LoginEventOut_Error$json],
  '8': [
    {'1': '_id'},
    {'1': '_refreshToken'},
  ],
};

@$core.Deprecated('Use loginEventOutDescriptor instead')
const LoginEventOut_Error$json = {
  '1': 'Error',
  '2': [
    {'1': 'noError', '2': 0},
    {'1': 'needVerification', '2': 1},
    {'1': 'invalidCredentials', '2': 2},
  ],
};

/// Descriptor for `LoginEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginEventOutDescriptor = $convert.base64Decode(
    'Cg1Mb2dpbkV2ZW50T3V0EhQKBXRva2VuGAEgASgJUgV0b2tlbhIoCg1yZWNvdmVyeVRva2VuGA'
    'IgASgJQgIYAVINcmVjb3ZlcnlUb2tlbhI0CgVlcnJvchgDIAEoDjIeLmdlbmVyYXRlZC5Mb2dp'
    'bkV2ZW50T3V0LkVycm9yUgVlcnJvchITCgJpZBgEIAEoBUgAUgJpZIgBARInCgxyZWZyZXNoVG'
    '9rZW4YBSABKAlIAVIMcmVmcmVzaFRva2VuiAEBIkIKBUVycm9yEgsKB25vRXJyb3IQABIUChBu'
    'ZWVkVmVyaWZpY2F0aW9uEAESFgoSaW52YWxpZENyZWRlbnRpYWxzEAJCBQoDX2lkQg8KDV9yZW'
    'ZyZXNoVG9rZW4=');

@$core.Deprecated('Use editSeatingEventDescriptor instead')
const EditSeatingEvent$json = {
  '1': 'EditSeatingEvent',
  '2': [
    {'1': 'game', '3': 1, '4': 1, '5': 5, '10': 'game'},
    {'1': 'table', '3': 2, '4': 1, '5': 5, '10': 'table'},
    {'1': 'players', '3': 3, '4': 3, '5': 5, '10': 'players'},
    {'1': 'referee', '3': 4, '4': 1, '5': 5, '10': 'referee'},
  ],
};

/// Descriptor for `EditSeatingEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List editSeatingEventDescriptor = $convert.base64Decode(
    'ChBFZGl0U2VhdGluZ0V2ZW50EhIKBGdhbWUYASABKAVSBGdhbWUSFAoFdGFibGUYAiABKAVSBX'
    'RhYmxlEhgKB3BsYXllcnMYAyADKAVSB3BsYXllcnMSGAoHcmVmZXJlZRgEIAEoBVIHcmVmZXJl'
    'ZQ==');

@$core.Deprecated('Use changeSeatingContentDescriptor instead')
const ChangeSeatingContent$json = {
  '1': 'ChangeSeatingContent',
  '2': [
    {'1': 'player', '3': 1, '4': 1, '5': 5, '9': 0, '10': 'player', '17': true},
    {
      '1': 'imageUrl',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'imageUrl',
      '17': true
    },
    {
      '1': 'role',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.PlayerRole',
      '9': 2,
      '10': 'role',
      '17': true
    },
    {
      '1': 'status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.generated.PlayerStatus',
      '9': 3,
      '10': 'status',
      '17': true
    },
    {
      '1': 'selectedGame',
      '3': 5,
      '4': 1,
      '5': 5,
      '9': 4,
      '10': 'selectedGame',
      '17': true
    },
    {
      '1': 'broadcastPhase',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.generated.BroadcastPhase',
      '9': 5,
      '10': 'broadcastPhase',
      '17': true
    },
    {
      '1': 'soundEnabled',
      '3': 7,
      '4': 1,
      '5': 8,
      '9': 6,
      '10': 'soundEnabled',
      '17': true
    },
    {
      '1': 'obsScenes',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.generated.ObsSceneMapping',
      '9': 7,
      '10': 'obsScenes',
      '17': true
    },
    {'1': 'fouls', '3': 9, '4': 1, '5': 5, '9': 8, '10': 'fouls', '17': true},
    {
      '1': 'technicalFoul',
      '3': 10,
      '4': 1,
      '5': 8,
      '9': 9,
      '10': 'technicalFoul',
      '17': true
    },
  ],
  '8': [
    {'1': '_player'},
    {'1': '_imageUrl'},
    {'1': '_role'},
    {'1': '_status'},
    {'1': '_selectedGame'},
    {'1': '_broadcastPhase'},
    {'1': '_soundEnabled'},
    {'1': '_obsScenes'},
    {'1': '_fouls'},
    {'1': '_technicalFoul'},
  ],
};

/// Descriptor for `ChangeSeatingContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changeSeatingContentDescriptor = $convert.base64Decode(
    'ChRDaGFuZ2VTZWF0aW5nQ29udGVudBIbCgZwbGF5ZXIYASABKAVIAFIGcGxheWVyiAEBEh8KCG'
    'ltYWdlVXJsGAIgASgJSAFSCGltYWdlVXJsiAEBEi4KBHJvbGUYAyABKA4yFS5nZW5lcmF0ZWQu'
    'UGxheWVyUm9sZUgCUgRyb2xliAEBEjQKBnN0YXR1cxgEIAEoDjIXLmdlbmVyYXRlZC5QbGF5ZX'
    'JTdGF0dXNIA1IGc3RhdHVziAEBEicKDHNlbGVjdGVkR2FtZRgFIAEoBUgEUgxzZWxlY3RlZEdh'
    'bWWIAQESRgoOYnJvYWRjYXN0UGhhc2UYBiABKA4yGS5nZW5lcmF0ZWQuQnJvYWRjYXN0UGhhc2'
    'VIBVIOYnJvYWRjYXN0UGhhc2WIAQESJwoMc291bmRFbmFibGVkGAcgASgISAZSDHNvdW5kRW5h'
    'YmxlZIgBARI9CglvYnNTY2VuZXMYCCABKAsyGi5nZW5lcmF0ZWQuT2JzU2NlbmVNYXBwaW5nSA'
    'dSCW9ic1NjZW5lc4gBARIZCgVmb3VscxgJIAEoBUgIUgVmb3Vsc4gBARIpCg10ZWNobmljYWxG'
    'b3VsGAogASgISAlSDXRlY2huaWNhbEZvdWyIAQFCCQoHX3BsYXllckILCglfaW1hZ2VVcmxCBw'
    'oFX3JvbGVCCQoHX3N0YXR1c0IPCg1fc2VsZWN0ZWRHYW1lQhEKD19icm9hZGNhc3RQaGFzZUIP'
    'Cg1fc291bmRFbmFibGVkQgwKCl9vYnNTY2VuZXNCCAoGX2ZvdWxzQhAKDl90ZWNobmljYWxGb3'
    'Vs');

@$core.Deprecated('Use clubDescriptor instead')
const Club$json = {
  '1': 'Club',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'description',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'description',
      '17': true
    },
    {
      '1': 'imageUrl',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'imageUrl',
      '17': true
    },
    {
      '1': 'groupLink',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'groupLink',
      '17': true
    },
    {'1': 'city', '3': 6, '4': 1, '5': 9, '9': 3, '10': 'city', '17': true},
    {
      '1': 'billedFor',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 4,
      '10': 'billedFor',
      '17': true
    },
    {
      '1': 'photoThemeId',
      '3': 8,
      '4': 1,
      '5': 5,
      '9': 5,
      '10': 'photoThemeId',
      '17': true
    },
  ],
  '8': [
    {'1': '_description'},
    {'1': '_imageUrl'},
    {'1': '_groupLink'},
    {'1': '_city'},
    {'1': '_billedFor'},
    {'1': '_photoThemeId'},
  ],
};

/// Descriptor for `Club`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubDescriptor = $convert.base64Decode(
    'CgRDbHViEg4KAmlkGAEgASgFUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEiUKC2Rlc2NyaXB0aW'
    '9uGAMgASgJSABSC2Rlc2NyaXB0aW9uiAEBEh8KCGltYWdlVXJsGAQgASgJSAFSCGltYWdlVXJs'
    'iAEBEiEKCWdyb3VwTGluaxgFIAEoCUgCUglncm91cExpbmuIAQESFwoEY2l0eRgGIAEoCUgDUg'
    'RjaXR5iAEBEiEKCWJpbGxlZEZvchgHIAEoCUgEUgliaWxsZWRGb3KIAQESJwoMcGhvdG9UaGVt'
    'ZUlkGAggASgFSAVSDHBob3RvVGhlbWVJZIgBAUIOCgxfZGVzY3JpcHRpb25CCwoJX2ltYWdlVX'
    'JsQgwKCl9ncm91cExpbmtCBwoFX2NpdHlCDAoKX2JpbGxlZEZvckIPCg1fcGhvdG9UaGVtZUlk');

@$core.Deprecated('Use clubRatingEventOutDescriptor instead')
const ClubRatingEventOut$json = {
  '1': 'ClubRatingEventOut',
  '2': [
    {
      '1': 'row',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.ClubRatingRow',
      '10': 'row'
    },
    {'1': 'clubName', '3': 2, '4': 1, '5': 9, '10': 'clubName'},
    {'1': 'games', '3': 3, '4': 1, '5': 5, '10': 'games'},
    {'1': 'mafiaWins', '3': 4, '4': 1, '5': 5, '10': 'mafiaWins'},
    {'1': 'citizenWins', '3': 5, '4': 1, '5': 5, '10': 'citizenWins'},
    {
      '1': 'dateStart',
      '3': 6,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'dateStart',
      '17': true
    },
    {
      '1': 'dateEnd',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'dateEnd',
      '17': true
    },
  ],
  '8': [
    {'1': '_dateStart'},
    {'1': '_dateEnd'},
  ],
};

/// Descriptor for `ClubRatingEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubRatingEventOutDescriptor = $convert.base64Decode(
    'ChJDbHViUmF0aW5nRXZlbnRPdXQSKgoDcm93GAEgAygLMhguZ2VuZXJhdGVkLkNsdWJSYXRpbm'
    'dSb3dSA3JvdxIaCghjbHViTmFtZRgCIAEoCVIIY2x1Yk5hbWUSFAoFZ2FtZXMYAyABKAVSBWdh'
    'bWVzEhwKCW1hZmlhV2lucxgEIAEoBVIJbWFmaWFXaW5zEiAKC2NpdGl6ZW5XaW5zGAUgASgFUg'
    'tjaXRpemVuV2lucxIhCglkYXRlU3RhcnQYBiABKAlIAFIJZGF0ZVN0YXJ0iAEBEh0KB2RhdGVF'
    'bmQYByABKAlIAVIHZGF0ZUVuZIgBAUIMCgpfZGF0ZVN0YXJ0QgoKCF9kYXRlRW5k');

@$core.Deprecated('Use clubDefaultRatingPeriodDescriptor instead')
const ClubDefaultRatingPeriod$json = {
  '1': 'ClubDefaultRatingPeriod',
  '2': [
    {
      '1': 'dateStart',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'dateStart',
      '17': true
    },
    {
      '1': 'dateEnd',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'dateEnd',
      '17': true
    },
  ],
  '8': [
    {'1': '_dateStart'},
    {'1': '_dateEnd'},
  ],
};

/// Descriptor for `ClubDefaultRatingPeriod`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubDefaultRatingPeriodDescriptor = $convert.base64Decode(
    'ChdDbHViRGVmYXVsdFJhdGluZ1BlcmlvZBIhCglkYXRlU3RhcnQYASABKAlIAFIJZGF0ZVN0YX'
    'J0iAEBEh0KB2RhdGVFbmQYAiABKAlIAVIHZGF0ZUVuZIgBAUIMCgpfZGF0ZVN0YXJ0QgoKCF9k'
    'YXRlRW5k');

@$core.Deprecated('Use clubRatingRowDescriptor instead')
const ClubRatingRow$json = {
  '1': 'ClubRatingRow',
  '2': [
    {'1': 'nickname', '3': 1, '4': 1, '5': 9, '10': 'nickname'},
    {'1': 'score', '3': 2, '4': 1, '5': 1, '10': 'score'},
    {'1': 'addScore', '3': 3, '4': 1, '5': 1, '10': 'addScore'},
    {'1': 'firstDie', '3': 4, '4': 1, '5': 5, '10': 'firstDie'},
    {'1': 'donWins', '3': 5, '4': 1, '5': 5, '10': 'donWins'},
    {'1': 'sheriffWins', '3': 6, '4': 1, '5': 5, '10': 'sheriffWins'},
    {
      '1': 'item',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.generated.ClubRatingRow.GameItem',
      '10': 'item'
    },
    {'1': 'wins', '3': 8, '4': 1, '5': 5, '10': 'wins'},
    {'1': 'ci', '3': 9, '4': 1, '5': 5, '10': 'ci'},
    {'1': 'totalGames', '3': 10, '4': 1, '5': 5, '10': 'totalGames'},
    {'1': 'citizenGames', '3': 11, '4': 1, '5': 5, '10': 'citizenGames'},
    {'1': 'donGames', '3': 12, '4': 1, '5': 5, '10': 'donGames'},
    {'1': 'sheriffGames', '3': 13, '4': 1, '5': 5, '10': 'sheriffGames'},
    {'1': 'mafiaGames', '3': 14, '4': 1, '5': 5, '10': 'mafiaGames'},
    {'1': 'mafiaWins', '3': 15, '4': 1, '5': 5, '10': 'mafiaWins'},
    {'1': 'citizenWins', '3': 16, '4': 1, '5': 5, '10': 'citizenWins'},
    {'1': 'citizenAddScore', '3': 17, '4': 1, '5': 1, '10': 'citizenAddScore'},
    {'1': 'mafiaAddScore', '3': 18, '4': 1, '5': 1, '10': 'mafiaAddScore'},
    {'1': 'donAddScore', '3': 19, '4': 1, '5': 1, '10': 'donAddScore'},
    {'1': 'sheriffAddScore', '3': 20, '4': 1, '5': 1, '10': 'sheriffAddScore'},
    {'1': 'citizenScore', '3': 21, '4': 1, '5': 1, '10': 'citizenScore'},
    {'1': 'mafiaScore', '3': 22, '4': 1, '5': 1, '10': 'mafiaScore'},
    {'1': 'donScore', '3': 23, '4': 1, '5': 1, '10': 'donScore'},
    {'1': 'sheriffScore', '3': 24, '4': 1, '5': 1, '10': 'sheriffScore'},
    {'1': 'playerId', '3': 25, '4': 1, '5': 5, '10': 'playerId'},
    {'1': 'refereeCount', '3': 26, '4': 1, '5': 5, '10': 'refereeCount'},
    {'1': 'minusScore', '3': 27, '4': 1, '5': 1, '10': 'minusScore'},
    {
      '1': 'citizenMinusScore',
      '3': 28,
      '4': 1,
      '5': 1,
      '10': 'citizenMinusScore'
    },
    {'1': 'mafiaMinusScore', '3': 29, '4': 1, '5': 1, '10': 'mafiaMinusScore'},
    {'1': 'donMinusScore', '3': 30, '4': 1, '5': 1, '10': 'donMinusScore'},
    {
      '1': 'sheriffMinusScore',
      '3': 31,
      '4': 1,
      '5': 1,
      '10': 'sheriffMinusScore'
    },
    {'1': 'bestMoveCitizen', '3': 32, '4': 1, '5': 1, '10': 'bestMoveCitizen'},
    {'1': 'bestMoveSheriff', '3': 33, '4': 1, '5': 1, '10': 'bestMoveSheriff'},
    {
      '1': 'customColumns',
      '3': 34,
      '4': 3,
      '5': 11,
      '6': '.generated.CustomColumnValue',
      '10': 'customColumns'
    },
  ],
  '3': [ClubRatingRow_GameItem$json],
};

@$core.Deprecated('Use clubRatingRowDescriptor instead')
const ClubRatingRow_GameItem$json = {
  '1': 'GameItem',
  '2': [
    {'1': 'gameId', '3': 1, '4': 1, '5': 5, '10': 'gameId'},
    {'1': 'score', '3': 2, '4': 1, '5': 1, '9': 0, '10': 'score', '17': true},
  ],
  '8': [
    {'1': '_score'},
  ],
};

/// Descriptor for `ClubRatingRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubRatingRowDescriptor = $convert.base64Decode(
    'Cg1DbHViUmF0aW5nUm93EhoKCG5pY2tuYW1lGAEgASgJUghuaWNrbmFtZRIUCgVzY29yZRgCIA'
    'EoAVIFc2NvcmUSGgoIYWRkU2NvcmUYAyABKAFSCGFkZFNjb3JlEhoKCGZpcnN0RGllGAQgASgF'
    'UghmaXJzdERpZRIYCgdkb25XaW5zGAUgASgFUgdkb25XaW5zEiAKC3NoZXJpZmZXaW5zGAYgAS'
    'gFUgtzaGVyaWZmV2lucxI1CgRpdGVtGAcgAygLMiEuZ2VuZXJhdGVkLkNsdWJSYXRpbmdSb3cu'
    'R2FtZUl0ZW1SBGl0ZW0SEgoEd2lucxgIIAEoBVIEd2lucxIOCgJjaRgJIAEoBVICY2kSHgoKdG'
    '90YWxHYW1lcxgKIAEoBVIKdG90YWxHYW1lcxIiCgxjaXRpemVuR2FtZXMYCyABKAVSDGNpdGl6'
    'ZW5HYW1lcxIaCghkb25HYW1lcxgMIAEoBVIIZG9uR2FtZXMSIgoMc2hlcmlmZkdhbWVzGA0gAS'
    'gFUgxzaGVyaWZmR2FtZXMSHgoKbWFmaWFHYW1lcxgOIAEoBVIKbWFmaWFHYW1lcxIcCgltYWZp'
    'YVdpbnMYDyABKAVSCW1hZmlhV2lucxIgCgtjaXRpemVuV2lucxgQIAEoBVILY2l0aXplbldpbn'
    'MSKAoPY2l0aXplbkFkZFNjb3JlGBEgASgBUg9jaXRpemVuQWRkU2NvcmUSJAoNbWFmaWFBZGRT'
    'Y29yZRgSIAEoAVINbWFmaWFBZGRTY29yZRIgCgtkb25BZGRTY29yZRgTIAEoAVILZG9uQWRkU2'
    'NvcmUSKAoPc2hlcmlmZkFkZFNjb3JlGBQgASgBUg9zaGVyaWZmQWRkU2NvcmUSIgoMY2l0aXpl'
    'blNjb3JlGBUgASgBUgxjaXRpemVuU2NvcmUSHgoKbWFmaWFTY29yZRgWIAEoAVIKbWFmaWFTY2'
    '9yZRIaCghkb25TY29yZRgXIAEoAVIIZG9uU2NvcmUSIgoMc2hlcmlmZlNjb3JlGBggASgBUgxz'
    'aGVyaWZmU2NvcmUSGgoIcGxheWVySWQYGSABKAVSCHBsYXllcklkEiIKDHJlZmVyZWVDb3VudB'
    'gaIAEoBVIMcmVmZXJlZUNvdW50Eh4KCm1pbnVzU2NvcmUYGyABKAFSCm1pbnVzU2NvcmUSLAoR'
    'Y2l0aXplbk1pbnVzU2NvcmUYHCABKAFSEWNpdGl6ZW5NaW51c1Njb3JlEigKD21hZmlhTWludX'
    'NTY29yZRgdIAEoAVIPbWFmaWFNaW51c1Njb3JlEiQKDWRvbk1pbnVzU2NvcmUYHiABKAFSDWRv'
    'bk1pbnVzU2NvcmUSLAoRc2hlcmlmZk1pbnVzU2NvcmUYHyABKAFSEXNoZXJpZmZNaW51c1Njb3'
    'JlEigKD2Jlc3RNb3ZlQ2l0aXplbhggIAEoAVIPYmVzdE1vdmVDaXRpemVuEigKD2Jlc3RNb3Zl'
    'U2hlcmlmZhghIAEoAVIPYmVzdE1vdmVTaGVyaWZmEkIKDWN1c3RvbUNvbHVtbnMYIiADKAsyHC'
    '5nZW5lcmF0ZWQuQ3VzdG9tQ29sdW1uVmFsdWVSDWN1c3RvbUNvbHVtbnMaRwoIR2FtZUl0ZW0S'
    'FgoGZ2FtZUlkGAEgASgFUgZnYW1lSWQSGQoFc2NvcmUYAiABKAFIAFIFc2NvcmWIAQFCCAoGX3'
    'Njb3Jl');

@$core.Deprecated('Use customColumnValueDescriptor instead')
const CustomColumnValue$json = {
  '1': 'CustomColumnValue',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'value', '3': 2, '4': 1, '5': 1, '9': 0, '10': 'value', '17': true},
  ],
  '8': [
    {'1': '_value'},
  ],
};

/// Descriptor for `CustomColumnValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customColumnValueDescriptor = $convert.base64Decode(
    'ChFDdXN0b21Db2x1bW5WYWx1ZRIUCgV0aXRsZRgBIAEoCVIFdGl0bGUSGQoFdmFsdWUYAiABKA'
    'FIAFIFdmFsdWWIAQFCCAoGX3ZhbHVl');

@$core.Deprecated('Use customColumnDefinitionDescriptor instead')
const CustomColumnDefinition$json = {
  '1': 'CustomColumnDefinition',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'formula', '3': 3, '4': 1, '5': 9, '10': 'formula'},
  ],
};

/// Descriptor for `CustomColumnDefinition`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customColumnDefinitionDescriptor =
    $convert.base64Decode(
        'ChZDdXN0b21Db2x1bW5EZWZpbml0aW9uEg4KAmlkGAEgASgFUgJpZBIUCgV0aXRsZRgCIAEoCV'
        'IFdGl0bGUSGAoHZm9ybXVsYRgDIAEoCVIHZm9ybXVsYQ==');

@$core.Deprecated('Use customColumnsEventOutDescriptor instead')
const CustomColumnsEventOut$json = {
  '1': 'CustomColumnsEventOut',
  '2': [
    {
      '1': 'columns',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.CustomColumnDefinition',
      '10': 'columns'
    },
  ],
};

/// Descriptor for `CustomColumnsEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customColumnsEventOutDescriptor = $convert.base64Decode(
    'ChVDdXN0b21Db2x1bW5zRXZlbnRPdXQSOwoHY29sdW1ucxgBIAMoCzIhLmdlbmVyYXRlZC5DdX'
    'N0b21Db2x1bW5EZWZpbml0aW9uUgdjb2x1bW5z');

@$core.Deprecated('Use createCustomColumnEventDescriptor instead')
const CreateCustomColumnEvent$json = {
  '1': 'CreateCustomColumnEvent',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'formula', '3': 2, '4': 1, '5': 9, '10': 'formula'},
  ],
};

/// Descriptor for `CreateCustomColumnEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCustomColumnEventDescriptor =
    $convert.base64Decode(
        'ChdDcmVhdGVDdXN0b21Db2x1bW5FdmVudBIUCgV0aXRsZRgBIAEoCVIFdGl0bGUSGAoHZm9ybX'
        'VsYRgCIAEoCVIHZm9ybXVsYQ==');

@$core.Deprecated('Use updateCustomColumnEventDescriptor instead')
const UpdateCustomColumnEvent$json = {
  '1': 'UpdateCustomColumnEvent',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'formula', '3': 2, '4': 1, '5': 9, '10': 'formula'},
  ],
};

/// Descriptor for `UpdateCustomColumnEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCustomColumnEventDescriptor =
    $convert.base64Decode(
        'ChdVcGRhdGVDdXN0b21Db2x1bW5FdmVudBIUCgV0aXRsZRgBIAEoCVIFdGl0bGUSGAoHZm9ybX'
        'VsYRgCIAEoCVIHZm9ybXVsYQ==');

@$core.Deprecated('Use validateFormulaEventDescriptor instead')
const ValidateFormulaEvent$json = {
  '1': 'ValidateFormulaEvent',
  '2': [
    {'1': 'formula', '3': 1, '4': 1, '5': 9, '10': 'formula'},
  ],
};

/// Descriptor for `ValidateFormulaEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List validateFormulaEventDescriptor =
    $convert.base64Decode(
        'ChRWYWxpZGF0ZUZvcm11bGFFdmVudBIYCgdmb3JtdWxhGAEgASgJUgdmb3JtdWxh');

@$core.Deprecated('Use validateFormulaEventOutDescriptor instead')
const ValidateFormulaEventOut$json = {
  '1': 'ValidateFormulaEventOut',
  '2': [
    {'1': 'valid', '3': 1, '4': 1, '5': 8, '10': 'valid'},
    {'1': 'error', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'error', '17': true},
  ],
  '8': [
    {'1': '_error'},
  ],
};

/// Descriptor for `ValidateFormulaEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List validateFormulaEventOutDescriptor =
    $convert.base64Decode(
        'ChdWYWxpZGF0ZUZvcm11bGFFdmVudE91dBIUCgV2YWxpZBgBIAEoCFIFdmFsaWQSGQoFZXJyb3'
        'IYAiABKAlIAFIFZXJyb3KIAQFCCAoGX2Vycm9y');

@$core.Deprecated('Use addGameEventOutDescriptor instead')
const AddGameEventOut$json = {
  '1': 'AddGameEventOut',
  '2': [
    {'1': 'gameId', '3': 1, '4': 1, '5': 5, '10': 'gameId'},
  ],
};

/// Descriptor for `AddGameEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addGameEventOutDescriptor = $convert
    .base64Decode('Cg9BZGRHYW1lRXZlbnRPdXQSFgoGZ2FtZUlkGAEgASgFUgZnYW1lSWQ=');

@$core.Deprecated('Use ciSchemeDescriptor instead')
const CiScheme$json = {
  '1': 'CiScheme',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `CiScheme`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ciSchemeDescriptor = $convert.base64Decode(
    'CghDaVNjaGVtZRIOCgJpZBgBIAEoBVICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZQ==');

@$core.Deprecated('Use availableCiEventOutDescriptor instead')
const AvailableCiEventOut$json = {
  '1': 'AvailableCiEventOut',
  '2': [
    {
      '1': 'schemes',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.CiScheme',
      '10': 'schemes'
    },
  ],
};

/// Descriptor for `AvailableCiEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List availableCiEventOutDescriptor = $convert.base64Decode(
    'ChNBdmFpbGFibGVDaUV2ZW50T3V0Ei0KB3NjaGVtZXMYASADKAsyEy5nZW5lcmF0ZWQuQ2lTY2'
    'hlbWVSB3NjaGVtZXM=');

@$core.Deprecated('Use setFinalPlayersEventDescriptor instead')
const SetFinalPlayersEvent$json = {
  '1': 'SetFinalPlayersEvent',
  '2': [
    {'1': 'id', '3': 1, '4': 3, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `SetFinalPlayersEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setFinalPlayersEventDescriptor = $convert
    .base64Decode('ChRTZXRGaW5hbFBsYXllcnNFdmVudBIOCgJpZBgBIAMoBVICaWQ=');

@$core.Deprecated('Use clubGameResultDescriptor instead')
const ClubGameResult$json = {
  '1': 'ClubGameResult',
  '2': [
    {'1': 'addScore', '3': 1, '4': 3, '5': 5, '10': 'addScore'},
    {'1': 'players', '3': 2, '4': 3, '5': 5, '10': 'players'},
    {
      '1': 'win',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.GameWin',
      '9': 0,
      '10': 'win',
      '17': true
    },
    {
      '1': 'firstDie',
      '3': 4,
      '4': 1,
      '5': 5,
      '9': 1,
      '10': 'firstDie',
      '17': true
    },
    {
      '1': 'bestMove',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.generated.BestMove',
      '9': 2,
      '10': 'bestMove',
      '17': true
    },
    {'1': 'date', '3': 6, '4': 1, '5': 9, '9': 3, '10': 'date', '17': true},
    {'1': 'referee', '3': 7, '4': 1, '5': 5, '10': 'referee'},
    {'1': 'mafia1', '3': 8, '4': 1, '5': 5, '9': 4, '10': 'mafia1', '17': true},
    {'1': 'mafia2', '3': 9, '4': 1, '5': 5, '9': 5, '10': 'mafia2', '17': true},
    {'1': 'don', '3': 10, '4': 1, '5': 5, '9': 6, '10': 'don', '17': true},
    {
      '1': 'sheriff',
      '3': 11,
      '4': 1,
      '5': 5,
      '9': 7,
      '10': 'sheriff',
      '17': true
    },
    {'1': 'ciId', '3': 12, '4': 1, '5': 5, '9': 8, '10': 'ciId', '17': true},
    {
      '1': 'ratingScheme',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.generated.RatingScheme',
      '9': 9,
      '10': 'ratingScheme',
      '17': true
    },
    {'1': 'minusScore', '3': 14, '4': 3, '5': 5, '10': 'minusScore'},
  ],
  '8': [
    {'1': '_win'},
    {'1': '_firstDie'},
    {'1': '_bestMove'},
    {'1': '_date'},
    {'1': '_mafia1'},
    {'1': '_mafia2'},
    {'1': '_don'},
    {'1': '_sheriff'},
    {'1': '_ciId'},
    {'1': '_ratingScheme'},
  ],
};

/// Descriptor for `ClubGameResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubGameResultDescriptor = $convert.base64Decode(
    'Cg5DbHViR2FtZVJlc3VsdBIaCghhZGRTY29yZRgBIAMoBVIIYWRkU2NvcmUSGAoHcGxheWVycx'
    'gCIAMoBVIHcGxheWVycxIpCgN3aW4YAyABKA4yEi5nZW5lcmF0ZWQuR2FtZVdpbkgAUgN3aW6I'
    'AQESHwoIZmlyc3REaWUYBCABKAVIAVIIZmlyc3REaWWIAQESNAoIYmVzdE1vdmUYBSABKA4yEy'
    '5nZW5lcmF0ZWQuQmVzdE1vdmVIAlIIYmVzdE1vdmWIAQESFwoEZGF0ZRgGIAEoCUgDUgRkYXRl'
    'iAEBEhgKB3JlZmVyZWUYByABKAVSB3JlZmVyZWUSGwoGbWFmaWExGAggASgFSARSBm1hZmlhMY'
    'gBARIbCgZtYWZpYTIYCSABKAVIBVIGbWFmaWEyiAEBEhUKA2RvbhgKIAEoBUgGUgNkb26IAQES'
    'HQoHc2hlcmlmZhgLIAEoBUgHUgdzaGVyaWZmiAEBEhcKBGNpSWQYDCABKAVICFIEY2lJZIgBAR'
    'JACgxyYXRpbmdTY2hlbWUYDSABKA4yFy5nZW5lcmF0ZWQuUmF0aW5nU2NoZW1lSAlSDHJhdGlu'
    'Z1NjaGVtZYgBARIeCgptaW51c1Njb3JlGA4gAygFUgptaW51c1Njb3JlQgYKBF93aW5CCwoJX2'
    'ZpcnN0RGllQgsKCV9iZXN0TW92ZUIHCgVfZGF0ZUIJCgdfbWFmaWExQgkKB19tYWZpYTJCBgoE'
    'X2RvbkIKCghfc2hlcmlmZkIHCgVfY2lJZEIPCg1fcmF0aW5nU2NoZW1l');

@$core.Deprecated('Use clubsEventOutDescriptor instead')
const ClubsEventOut$json = {
  '1': 'ClubsEventOut',
  '2': [
    {
      '1': 'club',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.Club',
      '10': 'club'
    },
  ],
};

/// Descriptor for `ClubsEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubsEventOutDescriptor = $convert.base64Decode(
    'Cg1DbHVic0V2ZW50T3V0EiMKBGNsdWIYASADKAsyDy5nZW5lcmF0ZWQuQ2x1YlIEY2x1Yg==');

@$core.Deprecated('Use seatingContentDescriptor instead')
const SeatingContent$json = {
  '1': 'SeatingContent',
  '2': [
    {
      '1': 'roles',
      '3': 1,
      '4': 3,
      '5': 14,
      '6': '.generated.PlayerRole',
      '10': 'roles'
    },
    {
      '1': 'status',
      '3': 2,
      '4': 3,
      '5': 14,
      '6': '.generated.PlayerStatus',
      '10': 'status'
    },
    {'1': 'images', '3': 3, '4': 3, '5': 9, '10': 'images'},
    {'1': 'names', '3': 4, '4': 3, '5': 9, '10': 'names'},
    {'1': 'game', '3': 5, '4': 1, '5': 5, '10': 'game'},
    {'1': 'totalGames', '3': 6, '4': 1, '5': 5, '10': 'totalGames'},
    {
      '1': 'broadcastPhase',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.generated.BroadcastPhase',
      '10': 'broadcastPhase'
    },
    {'1': 'soundEnabled', '3': 8, '4': 1, '5': 8, '10': 'soundEnabled'},
    {
      '1': 'obsScenes',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.generated.ObsSceneMapping',
      '10': 'obsScenes'
    },
    {
      '1': 'obs',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.generated.ObsState',
      '10': 'obs'
    },
    {'1': 'fouls', '3': 11, '4': 3, '5': 5, '10': 'fouls'},
    {'1': 'technicalFouls', '3': 12, '4': 3, '5': 8, '10': 'technicalFouls'},
  ],
};

/// Descriptor for `SeatingContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List seatingContentDescriptor = $convert.base64Decode(
    'Cg5TZWF0aW5nQ29udGVudBIrCgVyb2xlcxgBIAMoDjIVLmdlbmVyYXRlZC5QbGF5ZXJSb2xlUg'
    'Vyb2xlcxIvCgZzdGF0dXMYAiADKA4yFy5nZW5lcmF0ZWQuUGxheWVyU3RhdHVzUgZzdGF0dXMS'
    'FgoGaW1hZ2VzGAMgAygJUgZpbWFnZXMSFAoFbmFtZXMYBCADKAlSBW5hbWVzEhIKBGdhbWUYBS'
    'ABKAVSBGdhbWUSHgoKdG90YWxHYW1lcxgGIAEoBVIKdG90YWxHYW1lcxJBCg5icm9hZGNhc3RQ'
    'aGFzZRgHIAEoDjIZLmdlbmVyYXRlZC5Ccm9hZGNhc3RQaGFzZVIOYnJvYWRjYXN0UGhhc2USIg'
    'oMc291bmRFbmFibGVkGAggASgIUgxzb3VuZEVuYWJsZWQSOAoJb2JzU2NlbmVzGAkgASgLMhou'
    'Z2VuZXJhdGVkLk9ic1NjZW5lTWFwcGluZ1IJb2JzU2NlbmVzEiUKA29icxgKIAEoCzITLmdlbm'
    'VyYXRlZC5PYnNTdGF0ZVIDb2JzEhQKBWZvdWxzGAsgAygFUgVmb3VscxImCg50ZWNobmljYWxG'
    'b3VscxgMIAMoCFIOdGVjaG5pY2FsRm91bHM=');

@$core.Deprecated('Use refreshTokenEventDescriptor instead')
const RefreshTokenEvent$json = {
  '1': 'RefreshTokenEvent',
  '2': [
    {
      '1': 'refreshToken',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'refreshToken',
      '17': true
    },
  ],
  '8': [
    {'1': '_refreshToken'},
  ],
};

/// Descriptor for `RefreshTokenEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshTokenEventDescriptor = $convert.base64Decode(
    'ChFSZWZyZXNoVG9rZW5FdmVudBInCgxyZWZyZXNoVG9rZW4YASABKAlIAFIMcmVmcmVzaFRva2'
    'VuiAEBQg8KDV9yZWZyZXNoVG9rZW4=');

@$core.Deprecated('Use refreshTokenEventOutDescriptor instead')
const RefreshTokenEventOut$json = {
  '1': 'RefreshTokenEventOut',
  '2': [
    {'1': 'token', '3': 1, '4': 1, '5': 9, '10': 'token'},
    {
      '1': 'refreshToken',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'refreshToken',
      '17': true
    },
  ],
  '8': [
    {'1': '_refreshToken'},
  ],
};

/// Descriptor for `RefreshTokenEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshTokenEventOutDescriptor = $convert.base64Decode(
    'ChRSZWZyZXNoVG9rZW5FdmVudE91dBIUCgV0b2tlbhgBIAEoCVIFdG9rZW4SJwoMcmVmcmVzaF'
    'Rva2VuGAIgASgJSABSDHJlZnJlc2hUb2tlbogBAUIPCg1fcmVmcmVzaFRva2Vu');

@$core.Deprecated('Use logoutEventDescriptor instead')
const LogoutEvent$json = {
  '1': 'LogoutEvent',
  '2': [
    {
      '1': 'refreshToken',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'refreshToken',
      '17': true
    },
  ],
  '8': [
    {'1': '_refreshToken'},
  ],
};

/// Descriptor for `LogoutEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutEventDescriptor = $convert.base64Decode(
    'CgtMb2dvdXRFdmVudBInCgxyZWZyZXNoVG9rZW4YASABKAlIAFIMcmVmcmVzaFRva2VuiAEBQg'
    '8KDV9yZWZyZXNoVG9rZW4=');

@$core.Deprecated('Use tournamentDescriptionDescriptor instead')
const TournamentDescription$json = {
  '1': 'TournamentDescription',
  '2': [
    {
      '1': 'gomafiaUrl',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'gomafiaUrl',
      '17': true
    },
    {
      '1': 'vkGroupUrl',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'vkGroupUrl',
      '17': true
    },
    {
      '1': 'vkOwnerUrl',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'vkOwnerUrl',
      '17': true
    },
  ],
  '8': [
    {'1': '_gomafiaUrl'},
    {'1': '_vkGroupUrl'},
    {'1': '_vkOwnerUrl'},
  ],
};

/// Descriptor for `TournamentDescription`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tournamentDescriptionDescriptor = $convert.base64Decode(
    'ChVUb3VybmFtZW50RGVzY3JpcHRpb24SIwoKZ29tYWZpYVVybBgBIAEoCUgAUgpnb21hZmlhVX'
    'JsiAEBEiMKCnZrR3JvdXBVcmwYAiABKAlIAVIKdmtHcm91cFVybIgBARIjCgp2a093bmVyVXJs'
    'GAMgASgJSAJSCnZrT3duZXJVcmyIAQFCDQoLX2dvbWFmaWFVcmxCDQoLX3ZrR3JvdXBVcmxCDQ'
    'oLX3ZrT3duZXJVcmw=');

@$core.Deprecated('Use signUpEventDescriptor instead')
const SignUpEvent$json = {
  '1': 'SignUpEvent',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
    {
      '1': 'clientType',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.ClientType',
      '10': 'clientType'
    },
  ],
};

/// Descriptor for `SignUpEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List signUpEventDescriptor = $convert.base64Decode(
    'CgtTaWduVXBFdmVudBIUCgVlbWFpbBgBIAEoCVIFZW1haWwSGgoIcGFzc3dvcmQYAiABKAlSCH'
    'Bhc3N3b3JkEjUKCmNsaWVudFR5cGUYAyABKA4yFS5nZW5lcmF0ZWQuQ2xpZW50VHlwZVIKY2xp'
    'ZW50VHlwZQ==');

@$core.Deprecated('Use signUpEventOutDescriptor instead')
const SignUpEventOut$json = {
  '1': 'SignUpEventOut',
  '2': [
    {'1': 'token', '3': 1, '4': 1, '5': 9, '10': 'token'},
    {
      '1': 'recoveryToken',
      '3': 2,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'recoveryToken',
    },
    {
      '1': 'error',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.SignUpEventOut.Error',
      '10': 'error'
    },
    {'1': 'id', '3': 4, '4': 1, '5': 5, '10': 'id'},
    {
      '1': 'refreshToken',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'refreshToken',
      '17': true
    },
  ],
  '4': [SignUpEventOut_Error$json],
  '8': [
    {'1': '_refreshToken'},
  ],
};

@$core.Deprecated('Use signUpEventOutDescriptor instead')
const SignUpEventOut_Error$json = {
  '1': 'Error',
  '2': [
    {'1': 'noError', '2': 0},
    {'1': 'emailExist', '2': 1},
    {'1': 'weakPassword', '2': 2},
    {'1': 'needVerification', '2': 4},
  ],
};

/// Descriptor for `SignUpEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List signUpEventOutDescriptor = $convert.base64Decode(
    'Cg5TaWduVXBFdmVudE91dBIUCgV0b2tlbhgBIAEoCVIFdG9rZW4SKAoNcmVjb3ZlcnlUb2tlbh'
    'gCIAEoCUICGAFSDXJlY292ZXJ5VG9rZW4SNQoFZXJyb3IYAyABKA4yHy5nZW5lcmF0ZWQuU2ln'
    'blVwRXZlbnRPdXQuRXJyb3JSBWVycm9yEg4KAmlkGAQgASgFUgJpZBInCgxyZWZyZXNoVG9rZW'
    '4YBSABKAlIAFIMcmVmcmVzaFRva2VuiAEBIkwKBUVycm9yEgsKB25vRXJyb3IQABIOCgplbWFp'
    'bEV4aXN0EAESEAoMd2Vha1Bhc3N3b3JkEAISFAoQbmVlZFZlcmlmaWNhdGlvbhAEQg8KDV9yZW'
    'ZyZXNoVG9rZW4=');

@$core.Deprecated('Use emailVerificationEventDescriptor instead')
const EmailVerificationEvent$json = {
  '1': 'EmailVerificationEvent',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'token', '3': 2, '4': 1, '5': 9, '10': 'token'},
  ],
};

/// Descriptor for `EmailVerificationEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emailVerificationEventDescriptor =
    $convert.base64Decode(
        'ChZFbWFpbFZlcmlmaWNhdGlvbkV2ZW50Eg4KAmlkGAEgASgFUgJpZBIUCgV0b2tlbhgCIAEoCV'
        'IFdG9rZW4=');

@$core.Deprecated('Use createTournamentEventDescriptor instead')
const CreateTournamentEvent$json = {
  '1': 'CreateTournamentEvent',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'dateStart', '3': 2, '4': 1, '5': 9, '10': 'dateStart'},
    {'1': 'dateEnd', '3': 3, '4': 1, '5': 9, '10': 'dateEnd'},
  ],
};

/// Descriptor for `CreateTournamentEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTournamentEventDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVUb3VybmFtZW50RXZlbnQSEgoEbmFtZRgBIAEoCVIEbmFtZRIcCglkYXRlU3Rhcn'
    'QYAiABKAlSCWRhdGVTdGFydBIYCgdkYXRlRW5kGAMgASgJUgdkYXRlRW5k');

@$core.Deprecated('Use createTournamentEventOutDescriptor instead')
const CreateTournamentEventOut$json = {
  '1': 'CreateTournamentEventOut',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `CreateTournamentEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTournamentEventOutDescriptor = $convert
    .base64Decode('ChhDcmVhdGVUb3VybmFtZW50RXZlbnRPdXQSDgoCaWQYASABKAVSAmlk');

@$core.Deprecated('Use addPlayerEventDescriptor instead')
const AddPlayerEvent$json = {
  '1': 'AddPlayerEvent',
  '2': [
    {
      '1': 'player',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player'
    },
  ],
};

/// Descriptor for `AddPlayerEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addPlayerEventDescriptor = $convert.base64Decode(
    'Cg5BZGRQbGF5ZXJFdmVudBIpCgZwbGF5ZXIYASABKAsyES5nZW5lcmF0ZWQuUGxheWVyUgZwbG'
    'F5ZXI=');

@$core.Deprecated('Use cannotMeetEditionEventDescriptor instead')
const CannotMeetEditionEvent$json = {
  '1': 'CannotMeetEditionEvent',
  '2': [
    {
      '1': 'player1',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player1'
    },
    {
      '1': 'player2',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player2'
    },
  ],
};

/// Descriptor for `CannotMeetEditionEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cannotMeetEditionEventDescriptor = $convert.base64Decode(
    'ChZDYW5ub3RNZWV0RWRpdGlvbkV2ZW50EisKB3BsYXllcjEYASABKAsyES5nZW5lcmF0ZWQuUG'
    'xheWVyUgdwbGF5ZXIxEisKB3BsYXllcjIYAiABKAsyES5nZW5lcmF0ZWQuUGxheWVyUgdwbGF5'
    'ZXIy');

@$core.Deprecated('Use cannotMeetEventOutDescriptor instead')
const CannotMeetEventOut$json = {
  '1': 'CannotMeetEventOut',
  '2': [
    {
      '1': 'pairs',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.CannotMeetEditionEvent',
      '10': 'pairs'
    },
  ],
};

/// Descriptor for `CannotMeetEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cannotMeetEventOutDescriptor = $convert.base64Decode(
    'ChJDYW5ub3RNZWV0RXZlbnRPdXQSNwoFcGFpcnMYASADKAsyIS5nZW5lcmF0ZWQuQ2Fubm90TW'
    'VldEVkaXRpb25FdmVudFIFcGFpcnM=');

@$core.Deprecated('Use getAvailablePlayerEventOutDescriptor instead')
const GetAvailablePlayerEventOut$json = {
  '1': 'GetAvailablePlayerEventOut',
  '2': [
    {
      '1': 'players',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.Player',
      '10': 'players'
    },
  ],
};

/// Descriptor for `GetAvailablePlayerEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAvailablePlayerEventOutDescriptor =
    $convert.base64Decode(
        'ChpHZXRBdmFpbGFibGVQbGF5ZXJFdmVudE91dBIrCgdwbGF5ZXJzGAEgAygLMhEuZ2VuZXJhdG'
        'VkLlBsYXllclIHcGxheWVycw==');

@$core.Deprecated('Use tournamentSettingsDescriptor instead')
const TournamentSettings$json = {
  '1': 'TournamentSettings',
  '2': [
    {
      '1': 'defaultGamesCount',
      '3': 1,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'defaultGamesCount',
      '17': true
    },
    {
      '1': 'swissGamesCount',
      '3': 2,
      '4': 1,
      '5': 5,
      '9': 1,
      '10': 'swissGamesCount',
      '17': true
    },
    {
      '1': 'finalGamesCount',
      '3': 3,
      '4': 1,
      '5': 5,
      '9': 2,
      '10': 'finalGamesCount',
      '17': true
    },
    {'1': 'buckets', '3': 4, '4': 3, '5': 5, '10': 'buckets'},
    {
      '1': 'hideResult',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 3,
      '10': 'hideResult',
      '17': true
    },
    {
      '1': 'scheme',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.generated.RatingScheme',
      '9': 4,
      '10': 'scheme',
      '17': true
    },
    {
      '1': 'fantasyStatus',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.generated.FantasyStatus',
      '9': 5,
      '10': 'fantasyStatus',
      '17': true
    },
  ],
  '8': [
    {'1': '_defaultGamesCount'},
    {'1': '_swissGamesCount'},
    {'1': '_finalGamesCount'},
    {'1': '_hideResult'},
    {'1': '_scheme'},
    {'1': '_fantasyStatus'},
  ],
};

/// Descriptor for `TournamentSettings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tournamentSettingsDescriptor = $convert.base64Decode(
    'ChJUb3VybmFtZW50U2V0dGluZ3MSMQoRZGVmYXVsdEdhbWVzQ291bnQYASABKAVIAFIRZGVmYX'
    'VsdEdhbWVzQ291bnSIAQESLQoPc3dpc3NHYW1lc0NvdW50GAIgASgFSAFSD3N3aXNzR2FtZXND'
    'b3VudIgBARItCg9maW5hbEdhbWVzQ291bnQYAyABKAVIAlIPZmluYWxHYW1lc0NvdW50iAEBEh'
    'gKB2J1Y2tldHMYBCADKAVSB2J1Y2tldHMSIwoKaGlkZVJlc3VsdBgFIAEoCEgDUgpoaWRlUmVz'
    'dWx0iAEBEjQKBnNjaGVtZRgGIAEoDjIXLmdlbmVyYXRlZC5SYXRpbmdTY2hlbWVIBFIGc2NoZW'
    '1liAEBEkMKDWZhbnRhc3lTdGF0dXMYByABKA4yGC5nZW5lcmF0ZWQuRmFudGFzeVN0YXR1c0gF'
    'Ug1mYW50YXN5U3RhdHVziAEBQhQKEl9kZWZhdWx0R2FtZXNDb3VudEISChBfc3dpc3NHYW1lc0'
    'NvdW50QhIKEF9maW5hbEdhbWVzQ291bnRCDQoLX2hpZGVSZXN1bHRCCQoHX3NjaGVtZUIQCg5f'
    'ZmFudGFzeVN0YXR1cw==');

@$core.Deprecated('Use userProfileDescriptor instead')
const UserProfile$json = {
  '1': 'UserProfile',
  '2': [
    {
      '1': 'player',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '9': 0,
      '10': 'player',
      '17': true
    },
  ],
  '8': [
    {'1': '_player'},
  ],
};

/// Descriptor for `UserProfile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userProfileDescriptor = $convert.base64Decode(
    'CgtVc2VyUHJvZmlsZRIuCgZwbGF5ZXIYASABKAsyES5nZW5lcmF0ZWQuUGxheWVySABSBnBsYX'
    'llcogBAUIJCgdfcGxheWVy');

@$core.Deprecated('Use profileDescriptor instead')
const Profile$json = {
  '1': 'Profile',
  '2': [
    {
      '1': 'firstName',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'firstName',
      '17': true
    },
    {
      '1': 'secondName',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'secondName',
      '17': true
    },
  ],
  '8': [
    {'1': '_firstName'},
    {'1': '_secondName'},
  ],
};

/// Descriptor for `Profile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List profileDescriptor = $convert.base64Decode(
    'CgdQcm9maWxlEiEKCWZpcnN0TmFtZRgBIAEoCUgAUglmaXJzdE5hbWWIAQESIwoKc2Vjb25kTm'
    'FtZRgCIAEoCUgBUgpzZWNvbmROYW1liAEBQgwKCl9maXJzdE5hbWVCDQoLX3NlY29uZE5hbWU=');

@$core.Deprecated('Use createPlayerEventOutDescriptor instead')
const CreatePlayerEventOut$json = {
  '1': 'CreatePlayerEventOut',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `CreatePlayerEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPlayerEventOutDescriptor = $convert
    .base64Decode('ChRDcmVhdGVQbGF5ZXJFdmVudE91dBIOCgJpZBgBIAEoBVICaWQ=');

@$core.Deprecated('Use createPlayerEventDescriptor instead')
const CreatePlayerEvent$json = {
  '1': 'CreatePlayerEvent',
  '2': [
    {
      '1': 'player',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player'
    },
  ],
};

/// Descriptor for `CreatePlayerEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPlayerEventDescriptor = $convert.base64Decode(
    'ChFDcmVhdGVQbGF5ZXJFdmVudBIpCgZwbGF5ZXIYASABKAsyES5nZW5lcmF0ZWQuUGxheWVyUg'
    'ZwbGF5ZXI=');

@$core.Deprecated('Use playerDescriptor instead')
const Player$json = {
  '1': 'Player',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
    {
      '1': 'fsmNickname',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'fsmNickname',
      '17': true
    },
    {
      '1': 'mafbankNickname',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'mafbankNickname',
      '17': true
    },
    {'1': 'image', '3': 5, '4': 1, '5': 9, '9': 2, '10': 'image', '17': true},
  ],
  '8': [
    {'1': '_fsmNickname'},
    {'1': '_mafbankNickname'},
    {'1': '_image'},
  ],
};

/// Descriptor for `Player`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List playerDescriptor = $convert.base64Decode(
    'CgZQbGF5ZXISDgoCaWQYASABKAVSAmlkEhoKCG5pY2tuYW1lGAIgASgJUghuaWNrbmFtZRIlCg'
    'tmc21OaWNrbmFtZRgDIAEoCUgAUgtmc21OaWNrbmFtZYgBARItCg9tYWZiYW5rTmlja25hbWUY'
    'BCABKAlIAVIPbWFmYmFua05pY2tuYW1liAEBEhkKBWltYWdlGAUgASgJSAJSBWltYWdliAEBQg'
    '4KDF9mc21OaWNrbmFtZUISChBfbWFmYmFua05pY2tuYW1lQggKBl9pbWFnZQ==');

@$core.Deprecated('Use createSwissRoundDescriptor instead')
const CreateSwissRound$json = {
  '1': 'CreateSwissRound',
  '2': [
    {'1': 'game', '3': 1, '4': 1, '5': 5, '10': 'game'},
  ],
};

/// Descriptor for `CreateSwissRound`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createSwissRoundDescriptor = $convert
    .base64Decode('ChBDcmVhdGVTd2lzc1JvdW5kEhIKBGdhbWUYASABKAVSBGdhbWU=');

@$core.Deprecated('Use emailVerificationEventOutDescriptor instead')
const EmailVerificationEventOut$json = {
  '1': 'EmailVerificationEventOut',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.EmailVerificationEventOut.Status',
      '10': 'status'
    },
  ],
  '4': [EmailVerificationEventOut_Status$json],
};

@$core.Deprecated('Use emailVerificationEventOutDescriptor instead')
const EmailVerificationEventOut_Status$json = {
  '1': 'Status',
  '2': [
    {'1': 'success', '2': 0},
    {'1': 'incorrectToken', '2': 1},
  ],
};

/// Descriptor for `EmailVerificationEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emailVerificationEventOutDescriptor = $convert.base64Decode(
    'ChlFbWFpbFZlcmlmaWNhdGlvbkV2ZW50T3V0EkMKBnN0YXR1cxgBIAEoDjIrLmdlbmVyYXRlZC'
    '5FbWFpbFZlcmlmaWNhdGlvbkV2ZW50T3V0LlN0YXR1c1IGc3RhdHVzIikKBlN0YXR1cxILCgdz'
    'dWNjZXNzEAASEgoOaW5jb3JyZWN0VG9rZW4QAQ==');

@$core.Deprecated('Use getFinalPlayersOutDescriptor instead')
const GetFinalPlayersOut$json = {
  '1': 'GetFinalPlayersOut',
  '2': [
    {
      '1': 'player',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player'
    },
  ],
};

/// Descriptor for `GetFinalPlayersOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFinalPlayersOutDescriptor = $convert.base64Decode(
    'ChJHZXRGaW5hbFBsYXllcnNPdXQSKQoGcGxheWVyGAEgAygLMhEuZ2VuZXJhdGVkLlBsYXllcl'
    'IGcGxheWVy');

@$core.Deprecated('Use seatingForTranslationEventDescriptor instead')
const SeatingForTranslationEvent$json = {
  '1': 'SeatingForTranslationEvent',
  '2': [
    {'1': 'tournamentId', '3': 1, '4': 1, '5': 5, '10': 'tournamentId'},
    {'1': 'table', '3': 2, '4': 1, '5': 5, '10': 'table'},
    {'1': 'game', '3': 3, '4': 1, '5': 5, '10': 'game'},
  ],
};

/// Descriptor for `SeatingForTranslationEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List seatingForTranslationEventDescriptor =
    $convert.base64Decode(
        'ChpTZWF0aW5nRm9yVHJhbnNsYXRpb25FdmVudBIiCgx0b3VybmFtZW50SWQYASABKAVSDHRvdX'
        'JuYW1lbnRJZBIUCgV0YWJsZRgCIAEoBVIFdGFibGUSEgoEZ2FtZRgDIAEoBVIEZ2FtZQ==');

@$core.Deprecated('Use seatingForTranslationEventOutDescriptor instead')
const SeatingForTranslationEventOut$json = {
  '1': 'SeatingForTranslationEventOut',
  '2': [
    {'1': 'players', '3': 1, '4': 3, '5': 9, '10': 'players'},
  ],
};

/// Descriptor for `SeatingForTranslationEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List seatingForTranslationEventOutDescriptor =
    $convert.base64Decode(
        'Ch1TZWF0aW5nRm9yVHJhbnNsYXRpb25FdmVudE91dBIYCgdwbGF5ZXJzGAEgAygJUgdwbGF5ZX'
        'Jz');

@$core.Deprecated('Use insertSeatingEventDescriptor instead')
const InsertSeatingEvent$json = {
  '1': 'InsertSeatingEvent',
  '2': [
    {'1': 'bytes', '3': 1, '4': 1, '5': 12, '10': 'bytes'},
    {'1': 'tournamentId', '3': 2, '4': 1, '5': 5, '10': 'tournamentId'},
  ],
};

/// Descriptor for `InsertSeatingEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List insertSeatingEventDescriptor = $convert.base64Decode(
    'ChJJbnNlcnRTZWF0aW5nRXZlbnQSFAoFYnl0ZXMYASABKAxSBWJ5dGVzEiIKDHRvdXJuYW1lbn'
    'RJZBgCIAEoBVIMdG91cm5hbWVudElk');

@$core.Deprecated('Use getTournamentsEventOutDescriptor instead')
const GetTournamentsEventOut$json = {
  '1': 'GetTournamentsEventOut',
  '2': [
    {
      '1': 'tournaments',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.Tournament',
      '10': 'tournaments'
    },
  ],
};

/// Descriptor for `GetTournamentsEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTournamentsEventOutDescriptor =
    $convert.base64Decode(
        'ChZHZXRUb3VybmFtZW50c0V2ZW50T3V0EjcKC3RvdXJuYW1lbnRzGAEgAygLMhUuZ2VuZXJhdG'
        'VkLlRvdXJuYW1lbnRSC3RvdXJuYW1lbnRz');

@$core.Deprecated('Use tournamentDescriptor instead')
const Tournament$json = {
  '1': 'Tournament',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'status',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.Tournament.Status',
      '10': 'status'
    },
    {'1': 'dateStart', '3': 4, '4': 1, '5': 9, '10': 'dateStart'},
    {'1': 'dateEnd', '3': 5, '4': 1, '5': 9, '10': 'dateEnd'},
    {'1': 'gamesCount', '3': 6, '4': 1, '5': 5, '10': 'gamesCount'},
    {'1': 'billedPlayers', '3': 7, '4': 1, '5': 5, '10': 'billedPlayers'},
    {
      '1': 'billedTranslation',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'billedTranslation'
    },
    {
      '1': 'notificationEnabled',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'notificationEnabled'
    },
    {
      '1': 'description',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.generated.TournamentDescription',
      '10': 'description'
    },
    {
      '1': 'photoThemeId',
      '3': 11,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'photoThemeId',
      '17': true
    },
  ],
  '4': [Tournament_Status$json],
  '8': [
    {'1': '_photoThemeId'},
  ],
};

@$core.Deprecated('Use tournamentDescriptor instead')
const Tournament_Status$json = {
  '1': 'Status',
  '2': [
    {'1': 'waitForBilling', '2': 0},
    {'1': 'active', '2': 1},
    {'1': 'ended', '2': 2},
  ],
};

/// Descriptor for `Tournament`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tournamentDescriptor = $convert.base64Decode(
    'CgpUb3VybmFtZW50Eg4KAmlkGAEgASgFUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEjQKBnN0YX'
    'R1cxgDIAEoDjIcLmdlbmVyYXRlZC5Ub3VybmFtZW50LlN0YXR1c1IGc3RhdHVzEhwKCWRhdGVT'
    'dGFydBgEIAEoCVIJZGF0ZVN0YXJ0EhgKB2RhdGVFbmQYBSABKAlSB2RhdGVFbmQSHgoKZ2FtZX'
    'NDb3VudBgGIAEoBVIKZ2FtZXNDb3VudBIkCg1iaWxsZWRQbGF5ZXJzGAcgASgFUg1iaWxsZWRQ'
    'bGF5ZXJzEiwKEWJpbGxlZFRyYW5zbGF0aW9uGAggASgIUhFiaWxsZWRUcmFuc2xhdGlvbhIwCh'
    'Nub3RpZmljYXRpb25FbmFibGVkGAkgASgIUhNub3RpZmljYXRpb25FbmFibGVkEkIKC2Rlc2Ny'
    'aXB0aW9uGAogASgLMiAuZ2VuZXJhdGVkLlRvdXJuYW1lbnREZXNjcmlwdGlvblILZGVzY3JpcH'
    'Rpb24SJwoMcGhvdG9UaGVtZUlkGAsgASgFSABSDHBob3RvVGhlbWVJZIgBASIzCgZTdGF0dXMS'
    'EgoOd2FpdEZvckJpbGxpbmcQABIKCgZhY3RpdmUQARIJCgVlbmRlZBACQg8KDV9waG90b1RoZW'
    '1lSWQ=');

@$core.Deprecated('Use errorOutDescriptor instead')
const ErrorOut$json = {
  '1': 'ErrorOut',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `ErrorOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List errorOutDescriptor =
    $convert.base64Decode('CghFcnJvck91dBIYCgdtZXNzYWdlGAEgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use billTournamentEventDescriptor instead')
const BillTournamentEvent$json = {
  '1': 'BillTournamentEvent',
  '2': [
    {'1': 'players', '3': 1, '4': 1, '5': 5, '10': 'players'},
    {'1': 'hasTranslation', '3': 2, '4': 1, '5': 8, '10': 'hasTranslation'},
    {'1': 'redirectPath', '3': 3, '4': 1, '5': 9, '10': 'redirectPath'},
  ],
};

/// Descriptor for `BillTournamentEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List billTournamentEventDescriptor = $convert.base64Decode(
    'ChNCaWxsVG91cm5hbWVudEV2ZW50EhgKB3BsYXllcnMYASABKAVSB3BsYXllcnMSJgoOaGFzVH'
    'JhbnNsYXRpb24YAiABKAhSDmhhc1RyYW5zbGF0aW9uEiIKDHJlZGlyZWN0UGF0aBgDIAEoCVIM'
    'cmVkaXJlY3RQYXRo');

@$core.Deprecated('Use billClubEventDescriptor instead')
const BillClubEvent$json = {
  '1': 'BillClubEvent',
  '2': [
    {'1': 'days', '3': 1, '4': 1, '5': 5, '10': 'days'},
    {'1': 'redirectPath', '3': 2, '4': 1, '5': 9, '10': 'redirectPath'},
  ],
};

/// Descriptor for `BillClubEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List billClubEventDescriptor = $convert.base64Decode(
    'Cg1CaWxsQ2x1YkV2ZW50EhIKBGRheXMYASABKAVSBGRheXMSIgoMcmVkaXJlY3RQYXRoGAIgAS'
    'gJUgxyZWRpcmVjdFBhdGg=');

@$core.Deprecated('Use billTournamentSubscriptionEventDescriptor instead')
const BillTournamentSubscriptionEvent$json = {
  '1': 'BillTournamentSubscriptionEvent',
  '2': [
    {
      '1': 'subscriptionType',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.TournamentSubscriptionType',
      '10': 'subscriptionType'
    },
    {'1': 'days', '3': 2, '4': 1, '5': 5, '10': 'days'},
    {'1': 'redirectPath', '3': 3, '4': 1, '5': 9, '10': 'redirectPath'},
  ],
};

/// Descriptor for `BillTournamentSubscriptionEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List billTournamentSubscriptionEventDescriptor =
    $convert.base64Decode(
        'Ch9CaWxsVG91cm5hbWVudFN1YnNjcmlwdGlvbkV2ZW50ElEKEHN1YnNjcmlwdGlvblR5cGUYAS'
        'ABKA4yJS5nZW5lcmF0ZWQuVG91cm5hbWVudFN1YnNjcmlwdGlvblR5cGVSEHN1YnNjcmlwdGlv'
        'blR5cGUSEgoEZGF5cxgCIAEoBVIEZGF5cxIiCgxyZWRpcmVjdFBhdGgYAyABKAlSDHJlZGlyZW'
        'N0UGF0aA==');

@$core.Deprecated('Use billTournamentEventOutDescriptor instead')
const BillTournamentEventOut$json = {
  '1': 'BillTournamentEventOut',
  '2': [
    {'1': 'redirectLink', '3': 1, '4': 1, '5': 9, '10': 'redirectLink'},
    {'1': 'purchaseId', '3': 2, '4': 1, '5': 5, '10': 'purchaseId'},
  ],
};

/// Descriptor for `BillTournamentEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List billTournamentEventOutDescriptor =
    $convert.base64Decode(
        'ChZCaWxsVG91cm5hbWVudEV2ZW50T3V0EiIKDHJlZGlyZWN0TGluaxgBIAEoCVIMcmVkaXJlY3'
        'RMaW5rEh4KCnB1cmNoYXNlSWQYAiABKAVSCnB1cmNoYXNlSWQ=');

@$core.Deprecated('Use waitForPaymentResponseDescriptor instead')
const WaitForPaymentResponse$json = {
  '1': 'WaitForPaymentResponse',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.WaitForPaymentStatus',
      '10': 'status'
    },
  ],
};

/// Descriptor for `WaitForPaymentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List waitForPaymentResponseDescriptor =
    $convert.base64Decode(
        'ChZXYWl0Rm9yUGF5bWVudFJlc3BvbnNlEjcKBnN0YXR1cxgBIAEoDjIfLmdlbmVyYXRlZC5XYW'
        'l0Rm9yUGF5bWVudFN0YXR1c1IGc3RhdHVz');

@$core.Deprecated('Use tournamentSubscriptionPlanEventOutDescriptor instead')
const TournamentSubscriptionPlanEventOut$json = {
  '1': 'TournamentSubscriptionPlanEventOut',
  '2': [
    {'1': 'isActive', '3': 1, '4': 1, '5': 8, '10': 'isActive'},
    {
      '1': 'subscriptionType',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.generated.TournamentSubscriptionType',
      '9': 0,
      '10': 'subscriptionType',
      '17': true
    },
    {
      '1': 'billedFor',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'billedFor',
      '17': true
    },
    {
      '1': 'createdAt',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'createdAt',
      '17': true
    },
  ],
  '8': [
    {'1': '_subscriptionType'},
    {'1': '_billedFor'},
    {'1': '_createdAt'},
  ],
};

/// Descriptor for `TournamentSubscriptionPlanEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tournamentSubscriptionPlanEventOutDescriptor =
    $convert.base64Decode(
        'CiJUb3VybmFtZW50U3Vic2NyaXB0aW9uUGxhbkV2ZW50T3V0EhoKCGlzQWN0aXZlGAEgASgIUg'
        'hpc0FjdGl2ZRJWChBzdWJzY3JpcHRpb25UeXBlGAIgASgOMiUuZ2VuZXJhdGVkLlRvdXJuYW1l'
        'bnRTdWJzY3JpcHRpb25UeXBlSABSEHN1YnNjcmlwdGlvblR5cGWIAQESIQoJYmlsbGVkRm9yGA'
        'MgASgJSAFSCWJpbGxlZEZvcogBARIhCgljcmVhdGVkQXQYBCABKAlIAlIJY3JlYXRlZEF0iAEB'
        'QhMKEV9zdWJzY3JpcHRpb25UeXBlQgwKCl9iaWxsZWRGb3JCDAoKX2NyZWF0ZWRBdA==');

@$core.Deprecated('Use startGameInfoEventDescriptor instead')
const StartGameInfoEvent$json = {
  '1': 'StartGameInfoEvent',
  '2': [
    {'1': 'game', '3': 1, '4': 1, '5': 5, '10': 'game'},
    {
      '1': 'localDate',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'localDate',
      '17': true
    },
  ],
  '8': [
    {'1': '_localDate'},
  ],
};

/// Descriptor for `StartGameInfoEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startGameInfoEventDescriptor = $convert.base64Decode(
    'ChJTdGFydEdhbWVJbmZvRXZlbnQSEgoEZ2FtZRgBIAEoBVIEZ2FtZRIhCglsb2NhbERhdGUYAi'
    'ABKAlIAFIJbG9jYWxEYXRliAEBQgwKCl9sb2NhbERhdGU=');

@$core.Deprecated('Use customTextInfoEventDescriptor instead')
const CustomTextInfoEvent$json = {
  '1': 'CustomTextInfoEvent',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `CustomTextInfoEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customTextInfoEventDescriptor = $convert
    .base64Decode('ChNDdXN0b21UZXh0SW5mb0V2ZW50EhIKBHRleHQYASABKAlSBHRleHQ=');

@$core.Deprecated('Use takeGomafiaSeatingEventDescriptor instead')
const TakeGomafiaSeatingEvent$json = {
  '1': 'TakeGomafiaSeatingEvent',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `TakeGomafiaSeatingEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List takeGomafiaSeatingEventDescriptor = $convert
    .base64Decode('ChdUYWtlR29tYWZpYVNlYXRpbmdFdmVudBIOCgJpZBgBIAEoBVICaWQ=');

@$core.Deprecated('Use takeGomafiaSeatingEventOutDescriptor instead')
const TakeGomafiaSeatingEventOut$json = {
  '1': 'TakeGomafiaSeatingEventOut',
  '2': [
    {'1': 'notFound', '3': 1, '4': 3, '5': 9, '10': 'notFound'},
    {
      '1': 'notFoundPlayers',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.generated.GomafiaNotFoundPlayer',
      '10': 'notFoundPlayers'
    },
  ],
};

/// Descriptor for `TakeGomafiaSeatingEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List takeGomafiaSeatingEventOutDescriptor =
    $convert.base64Decode(
        'ChpUYWtlR29tYWZpYVNlYXRpbmdFdmVudE91dBIaCghub3RGb3VuZBgBIAMoCVIIbm90Rm91bm'
        'QSSgoPbm90Rm91bmRQbGF5ZXJzGAIgAygLMiAuZ2VuZXJhdGVkLkdvbWFmaWFOb3RGb3VuZFBs'
        'YXllclIPbm90Rm91bmRQbGF5ZXJz');

@$core.Deprecated('Use gomafiaNotFoundPlayerDescriptor instead')
const GomafiaNotFoundPlayer$json = {
  '1': 'GomafiaNotFoundPlayer',
  '2': [
    {'1': 'nickname', '3': 1, '4': 1, '5': 9, '10': 'nickname'},
    {
      '1': 'candidates',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.generated.GomafiaPlayerCandidate',
      '10': 'candidates'
    },
  ],
};

/// Descriptor for `GomafiaNotFoundPlayer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gomafiaNotFoundPlayerDescriptor = $convert.base64Decode(
    'ChVHb21hZmlhTm90Rm91bmRQbGF5ZXISGgoIbmlja25hbWUYASABKAlSCG5pY2tuYW1lEkEKCm'
    'NhbmRpZGF0ZXMYAiADKAsyIS5nZW5lcmF0ZWQuR29tYWZpYVBsYXllckNhbmRpZGF0ZVIKY2Fu'
    'ZGlkYXRlcw==');

@$core.Deprecated('Use gomafiaPlayerCandidateDescriptor instead')
const GomafiaPlayerCandidate$json = {
  '1': 'GomafiaPlayerCandidate',
  '2': [
    {
      '1': 'player',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player'
    },
    {
      '1': 'match',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.generated.GomafiaPlayerCandidate.Match',
      '10': 'match'
    },
  ],
  '4': [GomafiaPlayerCandidate_Match$json],
};

@$core.Deprecated('Use gomafiaPlayerCandidateDescriptor instead')
const GomafiaPlayerCandidate_Match$json = {
  '1': 'Match',
  '2': [
    {'1': 'similar', '2': 0},
    {'1': 'sameNickname', '2': 1},
  ],
};

/// Descriptor for `GomafiaPlayerCandidate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gomafiaPlayerCandidateDescriptor = $convert.base64Decode(
    'ChZHb21hZmlhUGxheWVyQ2FuZGlkYXRlEikKBnBsYXllchgBIAEoCzIRLmdlbmVyYXRlZC5QbG'
    'F5ZXJSBnBsYXllchI9CgVtYXRjaBgCIAEoDjInLmdlbmVyYXRlZC5Hb21hZmlhUGxheWVyQ2Fu'
    'ZGlkYXRlLk1hdGNoUgVtYXRjaCImCgVNYXRjaBILCgdzaW1pbGFyEAASEAoMc2FtZU5pY2tuYW'
    '1lEAE=');

@$core.Deprecated('Use userDescriptor instead')
const User$json = {
  '1': 'User',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'email', '3': 2, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `User`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userDescriptor = $convert.base64Decode(
    'CgRVc2VyEg4KAmlkGAEgASgFUgJpZBIUCgVlbWFpbBgCIAEoCVIFZW1haWw=');

@$core.Deprecated('Use tournamentOwnersEventOutDescriptor instead')
const TournamentOwnersEventOut$json = {
  '1': 'TournamentOwnersEventOut',
  '2': [
    {
      '1': 'owners',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.User',
      '10': 'owners'
    },
  ],
};

/// Descriptor for `TournamentOwnersEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tournamentOwnersEventOutDescriptor =
    $convert.base64Decode(
        'ChhUb3VybmFtZW50T3duZXJzRXZlbnRPdXQSJwoGb3duZXJzGAEgAygLMg8uZ2VuZXJhdGVkLl'
        'VzZXJSBm93bmVycw==');

@$core.Deprecated('Use clubOwnersEventOutDescriptor instead')
const ClubOwnersEventOut$json = {
  '1': 'ClubOwnersEventOut',
  '2': [
    {
      '1': 'owners',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.User',
      '10': 'owners'
    },
  ],
};

/// Descriptor for `ClubOwnersEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubOwnersEventOutDescriptor = $convert.base64Decode(
    'ChJDbHViT3duZXJzRXZlbnRPdXQSJwoGb3duZXJzGAEgAygLMg8uZ2VuZXJhdGVkLlVzZXJSBm'
    '93bmVycw==');

@$core.Deprecated('Use updateOwnerEventDescriptor instead')
const UpdateOwnerEvent$json = {
  '1': 'UpdateOwnerEvent',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `UpdateOwnerEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOwnerEventDescriptor = $convert
    .base64Decode('ChBVcGRhdGVPd25lckV2ZW50EhQKBWVtYWlsGAEgASgJUgVlbWFpbA==');

@$core.Deprecated('Use designItemDescriptor instead')
const DesignItem$json = {
  '1': 'DesignItem',
  '2': [
    {'1': 'designKey', '3': 1, '4': 1, '5': 9, '10': 'designKey'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'preview', '3': 3, '4': 1, '5': 9, '10': 'preview'},
  ],
};

/// Descriptor for `DesignItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List designItemDescriptor = $convert.base64Decode(
    'CgpEZXNpZ25JdGVtEhwKCWRlc2lnbktleRgBIAEoCVIJZGVzaWduS2V5EhQKBXRpdGxlGAIgAS'
    'gJUgV0aXRsZRIYCgdwcmV2aWV3GAMgASgJUgdwcmV2aWV3');

@$core.Deprecated('Use translationKeyEventOutDescriptor instead')
const TranslationKeyEventOut$json = {
  '1': 'TranslationKeyEventOut',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'designs',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.generated.DesignItem',
      '10': 'designs'
    },
    {
      '1': 'selectedDesignKey',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'selectedDesignKey',
      '17': true
    },
  ],
  '8': [
    {'1': '_selectedDesignKey'},
  ],
};

/// Descriptor for `TranslationKeyEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translationKeyEventOutDescriptor = $convert.base64Decode(
    'ChZUcmFuc2xhdGlvbktleUV2ZW50T3V0EhAKA2tleRgBIAEoCVIDa2V5Ei8KB2Rlc2lnbnMYAi'
    'ADKAsyFS5nZW5lcmF0ZWQuRGVzaWduSXRlbVIHZGVzaWducxIxChFzZWxlY3RlZERlc2lnbktl'
    'eRgDIAEoCUgAUhFzZWxlY3RlZERlc2lnbktleYgBAUIUChJfc2VsZWN0ZWREZXNpZ25LZXk=');

@$core.Deprecated('Use tableInfoItemDescriptor instead')
const TableInfoItem$json = {
  '1': 'TableInfoItem',
  '2': [
    {'1': 'table', '3': 1, '4': 1, '5': 5, '10': 'table'},
    {'1': 'info', '3': 2, '4': 1, '5': 9, '10': 'info'},
  ],
};

/// Descriptor for `TableInfoItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tableInfoItemDescriptor = $convert.base64Decode(
    'Cg1UYWJsZUluZm9JdGVtEhQKBXRhYmxlGAEgASgFUgV0YWJsZRISCgRpbmZvGAIgASgJUgRpbm'
    'Zv');

@$core.Deprecated('Use tableInfoEventDescriptor instead')
const TableInfoEvent$json = {
  '1': 'TableInfoEvent',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.TableInfoItem',
      '10': 'items'
    },
  ],
};

/// Descriptor for `TableInfoEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tableInfoEventDescriptor = $convert.base64Decode(
    'Cg5UYWJsZUluZm9FdmVudBIuCgVpdGVtcxgBIAMoCzIYLmdlbmVyYXRlZC5UYWJsZUluZm9JdG'
    'VtUgVpdGVtcw==');

@$core.Deprecated('Use fantasyParticipantsEventOutDescriptor instead')
const FantasyParticipantsEventOut$json = {
  '1': 'FantasyParticipantsEventOut',
  '2': [
    {
      '1': 'participants',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.User',
      '10': 'participants'
    },
  ],
};

/// Descriptor for `FantasyParticipantsEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fantasyParticipantsEventOutDescriptor =
    $convert.base64Decode(
        'ChtGYW50YXN5UGFydGljaXBhbnRzRXZlbnRPdXQSMwoMcGFydGljaXBhbnRzGAEgAygLMg8uZ2'
        'VuZXJhdGVkLlVzZXJSDHBhcnRpY2lwYW50cw==');

@$core.Deprecated('Use setFantasyParticipantEventDescriptor instead')
const SetFantasyParticipantEvent$json = {
  '1': 'SetFantasyParticipantEvent',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `SetFantasyParticipantEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setFantasyParticipantEventDescriptor =
    $convert.base64Decode(
        'ChpTZXRGYW50YXN5UGFydGljaXBhbnRFdmVudBIUCgVlbWFpbBgBIAEoCVIFZW1haWw=');

@$core.Deprecated('Use fantasyRatingRowDescriptor instead')
const FantasyRatingRow$json = {
  '1': 'FantasyRatingRow',
  '2': [
    {'1': 'nickname', '3': 1, '4': 1, '5': 9, '10': 'nickname'},
    {
      '1': 'predictions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.generated.FantasyPredictionItem',
      '10': 'predictions'
    },
    {'1': 'totalPoints', '3': 3, '4': 1, '5': 5, '10': 'totalPoints'},
    {'1': 'playerId', '3': 4, '4': 1, '5': 5, '10': 'playerId'},
  ],
};

/// Descriptor for `FantasyRatingRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fantasyRatingRowDescriptor = $convert.base64Decode(
    'ChBGYW50YXN5UmF0aW5nUm93EhoKCG5pY2tuYW1lGAEgASgJUghuaWNrbmFtZRJCCgtwcmVkaW'
    'N0aW9ucxgCIAMoCzIgLmdlbmVyYXRlZC5GYW50YXN5UHJlZGljdGlvbkl0ZW1SC3ByZWRpY3Rp'
    'b25zEiAKC3RvdGFsUG9pbnRzGAMgASgFUgt0b3RhbFBvaW50cxIaCghwbGF5ZXJJZBgEIAEoBV'
    'IIcGxheWVySWQ=');

@$core.Deprecated('Use fantasyPredictionItemDescriptor instead')
const FantasyPredictionItem$json = {
  '1': 'FantasyPredictionItem',
  '2': [
    {'1': 'gameNumber', '3': 1, '4': 1, '5': 5, '10': 'gameNumber'},
    {
      '1': 'prediction',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.generated.GameWin',
      '9': 0,
      '10': 'prediction',
      '17': true
    },
    {
      '1': 'actualResult',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.GameWin',
      '9': 1,
      '10': 'actualResult',
      '17': true
    },
    {'1': 'points', '3': 4, '4': 1, '5': 5, '10': 'points'},
  ],
  '8': [
    {'1': '_prediction'},
    {'1': '_actualResult'},
  ],
};

/// Descriptor for `FantasyPredictionItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fantasyPredictionItemDescriptor = $convert.base64Decode(
    'ChVGYW50YXN5UHJlZGljdGlvbkl0ZW0SHgoKZ2FtZU51bWJlchgBIAEoBVIKZ2FtZU51bWJlch'
    'I3CgpwcmVkaWN0aW9uGAIgASgOMhIuZ2VuZXJhdGVkLkdhbWVXaW5IAFIKcHJlZGljdGlvbogB'
    'ARI7CgxhY3R1YWxSZXN1bHQYAyABKA4yEi5nZW5lcmF0ZWQuR2FtZVdpbkgBUgxhY3R1YWxSZX'
    'N1bHSIAQESFgoGcG9pbnRzGAQgASgFUgZwb2ludHNCDQoLX3ByZWRpY3Rpb25CDwoNX2FjdHVh'
    'bFJlc3VsdA==');

@$core.Deprecated('Use fantasyRatingEventOutDescriptor instead')
const FantasyRatingEventOut$json = {
  '1': 'FantasyRatingEventOut',
  '2': [
    {
      '1': 'rows',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.FantasyRatingRow',
      '10': 'rows'
    },
  ],
};

/// Descriptor for `FantasyRatingEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fantasyRatingEventOutDescriptor = $convert.base64Decode(
    'ChVGYW50YXN5UmF0aW5nRXZlbnRPdXQSLwoEcm93cxgBIAMoCzIbLmdlbmVyYXRlZC5GYW50YX'
    'N5UmF0aW5nUm93UgRyb3dz');

@$core.Deprecated('Use authEventDescriptor instead')
const AuthEvent$json = {
  '1': 'AuthEvent',
  '2': [
    {
      '1': 'deviceId',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'deviceId',
      '17': true
    },
    {
      '1': 'pushToken',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'pushToken',
      '17': true
    },
  ],
  '8': [
    {'1': '_deviceId'},
    {'1': '_pushToken'},
  ],
};

/// Descriptor for `AuthEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List authEventDescriptor = $convert.base64Decode(
    'CglBdXRoRXZlbnQSHwoIZGV2aWNlSWQYASABKAlIAFIIZGV2aWNlSWSIAQESIQoJcHVzaFRva2'
    'VuGAIgASgJSAFSCXB1c2hUb2tlbogBAUILCglfZGV2aWNlSWRCDAoKX3B1c2hUb2tlbg==');

@$core.Deprecated('Use authEventOutDescriptor instead')
const AuthEventOut$json = {
  '1': 'AuthEventOut',
  '2': [
    {'1': 'userId', '3': 1, '4': 1, '5': 5, '10': 'userId'},
  ],
};

/// Descriptor for `AuthEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List authEventOutDescriptor = $convert
    .base64Decode('CgxBdXRoRXZlbnRPdXQSFgoGdXNlcklkGAEgASgFUgZ1c2VySWQ=');

@$core.Deprecated('Use setFantasyPredictionEventDescriptor instead')
const SetFantasyPredictionEvent$json = {
  '1': 'SetFantasyPredictionEvent',
  '2': [
    {
      '1': 'prediction',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.GameWin',
      '10': 'prediction'
    },
  ],
};

/// Descriptor for `SetFantasyPredictionEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setFantasyPredictionEventDescriptor =
    $convert.base64Decode(
        'ChlTZXRGYW50YXN5UHJlZGljdGlvbkV2ZW50EjIKCnByZWRpY3Rpb24YASABKA4yEi5nZW5lcm'
        'F0ZWQuR2FtZVdpblIKcHJlZGljdGlvbg==');

@$core.Deprecated('Use fantasyCurrentGameEventOutDescriptor instead')
const FantasyCurrentGameEventOut$json = {
  '1': 'FantasyCurrentGameEventOut',
  '2': [
    {'1': 'gameNumber', '3': 1, '4': 1, '5': 5, '10': 'gameNumber'},
    {'1': 'canPredict', '3': 2, '4': 1, '5': 8, '10': 'canPredict'},
    {'1': 'canParticipate', '3': 3, '4': 1, '5': 8, '10': 'canParticipate'},
  ],
};

/// Descriptor for `FantasyCurrentGameEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fantasyCurrentGameEventOutDescriptor =
    $convert.base64Decode(
        'ChpGYW50YXN5Q3VycmVudEdhbWVFdmVudE91dBIeCgpnYW1lTnVtYmVyGAEgASgFUgpnYW1lTn'
        'VtYmVyEh4KCmNhblByZWRpY3QYAiABKAhSCmNhblByZWRpY3QSJgoOY2FuUGFydGljaXBhdGUY'
        'AyABKAhSDmNhblBhcnRpY2lwYXRl');

@$core.Deprecated('Use forgotPasswordEventDescriptor instead')
const ForgotPasswordEvent$json = {
  '1': 'ForgotPasswordEvent',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `ForgotPasswordEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forgotPasswordEventDescriptor =
    $convert.base64Decode(
        'ChNGb3Jnb3RQYXNzd29yZEV2ZW50EhQKBWVtYWlsGAEgASgJUgVlbWFpbA==');

@$core.Deprecated('Use forgotPasswordEventOutDescriptor instead')
const ForgotPasswordEventOut$json = {
  '1': 'ForgotPasswordEventOut',
  '2': [
    {
      '1': 'error',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.ForgotPasswordEventOut.Error',
      '10': 'error'
    },
  ],
  '4': [ForgotPasswordEventOut_Error$json],
};

@$core.Deprecated('Use forgotPasswordEventOutDescriptor instead')
const ForgotPasswordEventOut_Error$json = {
  '1': 'Error',
  '2': [
    {'1': 'noError', '2': 0},
    {'1': 'emailNotFound', '2': 1},
  ],
};

/// Descriptor for `ForgotPasswordEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forgotPasswordEventOutDescriptor = $convert.base64Decode(
    'ChZGb3Jnb3RQYXNzd29yZEV2ZW50T3V0Ej0KBWVycm9yGAEgASgOMicuZ2VuZXJhdGVkLkZvcm'
    'dvdFBhc3N3b3JkRXZlbnRPdXQuRXJyb3JSBWVycm9yIicKBUVycm9yEgsKB25vRXJyb3IQABIR'
    'Cg1lbWFpbE5vdEZvdW5kEAE=');

@$core.Deprecated('Use resetPasswordEventDescriptor instead')
const ResetPasswordEvent$json = {
  '1': 'ResetPasswordEvent',
  '2': [
    {'1': 'token', '3': 1, '4': 1, '5': 9, '10': 'token'},
    {'1': 'newPassword', '3': 2, '4': 1, '5': 9, '10': 'newPassword'},
    {'1': 'email', '3': 3, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `ResetPasswordEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resetPasswordEventDescriptor = $convert.base64Decode(
    'ChJSZXNldFBhc3N3b3JkRXZlbnQSFAoFdG9rZW4YASABKAlSBXRva2VuEiAKC25ld1Bhc3N3b3'
    'JkGAIgASgJUgtuZXdQYXNzd29yZBIUCgVlbWFpbBgDIAEoCVIFZW1haWw=');

@$core.Deprecated('Use resetPasswordEventOutDescriptor instead')
const ResetPasswordEventOut$json = {
  '1': 'ResetPasswordEventOut',
  '2': [
    {
      '1': 'error',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.ResetPasswordEventOut.Error',
      '10': 'error'
    },
  ],
  '4': [ResetPasswordEventOut_Error$json],
};

@$core.Deprecated('Use resetPasswordEventOutDescriptor instead')
const ResetPasswordEventOut_Error$json = {
  '1': 'Error',
  '2': [
    {'1': 'noError', '2': 0},
    {'1': 'invalidToken', '2': 1},
    {'1': 'weakPassword', '2': 2},
  ],
};

/// Descriptor for `ResetPasswordEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resetPasswordEventOutDescriptor = $convert.base64Decode(
    'ChVSZXNldFBhc3N3b3JkRXZlbnRPdXQSPAoFZXJyb3IYASABKA4yJi5nZW5lcmF0ZWQuUmVzZX'
    'RQYXNzd29yZEV2ZW50T3V0LkVycm9yUgVlcnJvciI4CgVFcnJvchILCgdub0Vycm9yEAASEAoM'
    'aW52YWxpZFRva2VuEAESEAoMd2Vha1Bhc3N3b3JkEAI=');

@$core.Deprecated('Use playerRoleStatsDescriptor instead')
const PlayerRoleStats$json = {
  '1': 'PlayerRoleStats',
  '2': [
    {'1': 'games', '3': 1, '4': 1, '5': 5, '10': 'games'},
    {'1': 'wins', '3': 2, '4': 1, '5': 5, '10': 'wins'},
    {'1': 'winRate', '3': 3, '4': 1, '5': 1, '10': 'winRate'},
    {'1': 'avgBonusScore', '3': 4, '4': 1, '5': 1, '10': 'avgBonusScore'},
    {'1': 'firstNightDeaths', '3': 5, '4': 1, '5': 5, '10': 'firstNightDeaths'},
  ],
};

/// Descriptor for `PlayerRoleStats`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List playerRoleStatsDescriptor = $convert.base64Decode(
    'Cg9QbGF5ZXJSb2xlU3RhdHMSFAoFZ2FtZXMYASABKAVSBWdhbWVzEhIKBHdpbnMYAiABKAVSBH'
    'dpbnMSGAoHd2luUmF0ZRgDIAEoAVIHd2luUmF0ZRIkCg1hdmdCb251c1Njb3JlGAQgASgBUg1h'
    'dmdCb251c1Njb3JlEioKEGZpcnN0TmlnaHREZWF0aHMYBSABKAVSEGZpcnN0TmlnaHREZWF0aH'
    'M=');

@$core.Deprecated('Use playerPairStatDescriptor instead')
const PlayerPairStat$json = {
  '1': 'PlayerPairStat',
  '2': [
    {'1': 'playerId', '3': 1, '4': 1, '5': 5, '10': 'playerId'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
    {'1': 'games', '3': 3, '4': 1, '5': 5, '10': 'games'},
    {'1': 'wins', '3': 4, '4': 1, '5': 5, '10': 'wins'},
    {'1': 'winRate', '3': 5, '4': 1, '5': 1, '10': 'winRate'},
  ],
};

/// Descriptor for `PlayerPairStat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List playerPairStatDescriptor = $convert.base64Decode(
    'Cg5QbGF5ZXJQYWlyU3RhdBIaCghwbGF5ZXJJZBgBIAEoBVIIcGxheWVySWQSGgoIbmlja25hbW'
    'UYAiABKAlSCG5pY2tuYW1lEhQKBWdhbWVzGAMgASgFUgVnYW1lcxISCgR3aW5zGAQgASgFUgR3'
    'aW5zEhgKB3dpblJhdGUYBSABKAFSB3dpblJhdGU=');

@$core.Deprecated('Use bestMoveDistributionDescriptor instead')
const BestMoveDistribution$json = {
  '1': 'BestMoveDistribution',
  '2': [
    {'1': 'miss', '3': 1, '4': 1, '5': 5, '10': 'miss'},
    {'1': 'one', '3': 2, '4': 1, '5': 5, '10': 'one'},
    {'1': 'half', '3': 3, '4': 1, '5': 5, '10': 'half'},
    {'1': 'full', '3': 4, '4': 1, '5': 5, '10': 'full'},
  ],
};

/// Descriptor for `BestMoveDistribution`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bestMoveDistributionDescriptor = $convert.base64Decode(
    'ChRCZXN0TW92ZURpc3RyaWJ1dGlvbhISCgRtaXNzGAEgASgFUgRtaXNzEhAKA29uZRgCIAEoBV'
    'IDb25lEhIKBGhhbGYYAyABKAVSBGhhbGYSEgoEZnVsbBgEIAEoBVIEZnVsbA==');

@$core.Deprecated('Use playerStatisticsEventOutDescriptor instead')
const PlayerStatisticsEventOut$json = {
  '1': 'PlayerStatisticsEventOut',
  '2': [
    {'1': 'playerId', '3': 1, '4': 1, '5': 5, '10': 'playerId'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
    {
      '1': 'overall',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.generated.PlayerRoleStats',
      '10': 'overall'
    },
    {
      '1': 'citizen',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.generated.PlayerRoleStats',
      '10': 'citizen'
    },
    {
      '1': 'mafia',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.generated.PlayerRoleStats',
      '10': 'mafia'
    },
    {
      '1': 'don',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.generated.PlayerRoleStats',
      '10': 'don'
    },
    {
      '1': 'sheriff',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.generated.PlayerRoleStats',
      '10': 'sheriff'
    },
    {
      '1': 'sameCityTop',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.generated.PlayerPairStat',
      '10': 'sameCityTop'
    },
    {
      '1': 'sameMafiaTop',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.generated.PlayerPairStat',
      '10': 'sameMafiaTop'
    },
    {
      '1': 'diffTeamTop',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.generated.PlayerPairStat',
      '10': 'diffTeamTop'
    },
    {
      '1': 'sameCityBottom',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.generated.PlayerPairStat',
      '10': 'sameCityBottom'
    },
    {
      '1': 'sameMafiaBottom',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.generated.PlayerPairStat',
      '10': 'sameMafiaBottom'
    },
    {
      '1': 'diffTeamBottom',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.generated.PlayerPairStat',
      '10': 'diffTeamBottom'
    },
    {
      '1': 'bestMoveDistribution',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.generated.BestMoveDistribution',
      '10': 'bestMoveDistribution'
    },
  ],
};

/// Descriptor for `PlayerStatisticsEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List playerStatisticsEventOutDescriptor = $convert.base64Decode(
    'ChhQbGF5ZXJTdGF0aXN0aWNzRXZlbnRPdXQSGgoIcGxheWVySWQYASABKAVSCHBsYXllcklkEh'
    'oKCG5pY2tuYW1lGAIgASgJUghuaWNrbmFtZRI0CgdvdmVyYWxsGAMgASgLMhouZ2VuZXJhdGVk'
    'LlBsYXllclJvbGVTdGF0c1IHb3ZlcmFsbBI0CgdjaXRpemVuGAQgASgLMhouZ2VuZXJhdGVkLl'
    'BsYXllclJvbGVTdGF0c1IHY2l0aXplbhIwCgVtYWZpYRgFIAEoCzIaLmdlbmVyYXRlZC5QbGF5'
    'ZXJSb2xlU3RhdHNSBW1hZmlhEiwKA2RvbhgGIAEoCzIaLmdlbmVyYXRlZC5QbGF5ZXJSb2xlU3'
    'RhdHNSA2RvbhI0CgdzaGVyaWZmGAcgASgLMhouZ2VuZXJhdGVkLlBsYXllclJvbGVTdGF0c1IH'
    'c2hlcmlmZhI7CgtzYW1lQ2l0eVRvcBgIIAMoCzIZLmdlbmVyYXRlZC5QbGF5ZXJQYWlyU3RhdF'
    'ILc2FtZUNpdHlUb3ASPQoMc2FtZU1hZmlhVG9wGAkgAygLMhkuZ2VuZXJhdGVkLlBsYXllclBh'
    'aXJTdGF0UgxzYW1lTWFmaWFUb3ASOwoLZGlmZlRlYW1Ub3AYCiADKAsyGS5nZW5lcmF0ZWQuUG'
    'xheWVyUGFpclN0YXRSC2RpZmZUZWFtVG9wEkEKDnNhbWVDaXR5Qm90dG9tGAsgAygLMhkuZ2Vu'
    'ZXJhdGVkLlBsYXllclBhaXJTdGF0Ug5zYW1lQ2l0eUJvdHRvbRJDCg9zYW1lTWFmaWFCb3R0b2'
    '0YDCADKAsyGS5nZW5lcmF0ZWQuUGxheWVyUGFpclN0YXRSD3NhbWVNYWZpYUJvdHRvbRJBCg5k'
    'aWZmVGVhbUJvdHRvbRgNIAMoCzIZLmdlbmVyYXRlZC5QbGF5ZXJQYWlyU3RhdFIOZGlmZlRlYW'
    '1Cb3R0b20SUwoUYmVzdE1vdmVEaXN0cmlidXRpb24YDiABKAsyHy5nZW5lcmF0ZWQuQmVzdE1v'
    'dmVEaXN0cmlidXRpb25SFGJlc3RNb3ZlRGlzdHJpYnV0aW9u');

@$core.Deprecated('Use photoThemeDescriptor instead')
const PhotoTheme$json = {
  '1': 'PhotoTheme',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'ownerId', '3': 3, '4': 1, '5': 5, '10': 'ownerId'},
    {'1': 'photosCount', '3': 4, '4': 1, '5': 5, '10': 'photosCount'},
  ],
};

/// Descriptor for `PhotoTheme`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List photoThemeDescriptor = $convert.base64Decode(
    'CgpQaG90b1RoZW1lEg4KAmlkGAEgASgFUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEhgKB293bm'
    'VySWQYAyABKAVSB293bmVySWQSIAoLcGhvdG9zQ291bnQYBCABKAVSC3Bob3Rvc0NvdW50');

@$core.Deprecated('Use photoThemePlayerDescriptor instead')
const PhotoThemePlayer$json = {
  '1': 'PhotoThemePlayer',
  '2': [
    {'1': 'playerId', '3': 1, '4': 1, '5': 5, '10': 'playerId'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
    {
      '1': 'themeImageUrl',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'themeImageUrl',
      '17': true
    },
    {
      '1': 'profileImageUrl',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'profileImageUrl',
      '17': true
    },
  ],
  '8': [
    {'1': '_themeImageUrl'},
    {'1': '_profileImageUrl'},
  ],
};

/// Descriptor for `PhotoThemePlayer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List photoThemePlayerDescriptor = $convert.base64Decode(
    'ChBQaG90b1RoZW1lUGxheWVyEhoKCHBsYXllcklkGAEgASgFUghwbGF5ZXJJZBIaCghuaWNrbm'
    'FtZRgCIAEoCVIIbmlja25hbWUSKQoNdGhlbWVJbWFnZVVybBgDIAEoCUgAUg10aGVtZUltYWdl'
    'VXJsiAEBEi0KD3Byb2ZpbGVJbWFnZVVybBgEIAEoCUgBUg9wcm9maWxlSW1hZ2VVcmyIAQFCEA'
    'oOX3RoZW1lSW1hZ2VVcmxCEgoQX3Byb2ZpbGVJbWFnZVVybA==');

@$core.Deprecated('Use createPhotoThemeEventDescriptor instead')
const CreatePhotoThemeEvent$json = {
  '1': 'CreatePhotoThemeEvent',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `CreatePhotoThemeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPhotoThemeEventDescriptor =
    $convert.base64Decode(
        'ChVDcmVhdGVQaG90b1RoZW1lRXZlbnQSEgoEbmFtZRgBIAEoCVIEbmFtZQ==');

@$core.Deprecated('Use createPhotoThemeEventOutDescriptor instead')
const CreatePhotoThemeEventOut$json = {
  '1': 'CreatePhotoThemeEventOut',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `CreatePhotoThemeEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPhotoThemeEventOutDescriptor = $convert
    .base64Decode('ChhDcmVhdGVQaG90b1RoZW1lRXZlbnRPdXQSDgoCaWQYASABKAVSAmlk');

@$core.Deprecated('Use updatePhotoThemeEventDescriptor instead')
const UpdatePhotoThemeEvent$json = {
  '1': 'UpdatePhotoThemeEvent',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `UpdatePhotoThemeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updatePhotoThemeEventDescriptor =
    $convert.base64Decode(
        'ChVVcGRhdGVQaG90b1RoZW1lRXZlbnQSEgoEbmFtZRgBIAEoCVIEbmFtZQ==');

@$core.Deprecated('Use getPhotoThemesEventOutDescriptor instead')
const GetPhotoThemesEventOut$json = {
  '1': 'GetPhotoThemesEventOut',
  '2': [
    {
      '1': 'themes',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.PhotoTheme',
      '10': 'themes'
    },
  ],
};

/// Descriptor for `GetPhotoThemesEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPhotoThemesEventOutDescriptor =
    $convert.base64Decode(
        'ChZHZXRQaG90b1RoZW1lc0V2ZW50T3V0Ei0KBnRoZW1lcxgBIAMoCzIVLmdlbmVyYXRlZC5QaG'
        '90b1RoZW1lUgZ0aGVtZXM=');

@$core.Deprecated('Use getPhotoThemePlayersEventOutDescriptor instead')
const GetPhotoThemePlayersEventOut$json = {
  '1': 'GetPhotoThemePlayersEventOut',
  '2': [
    {
      '1': 'players',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.PhotoThemePlayer',
      '10': 'players'
    },
  ],
};

/// Descriptor for `GetPhotoThemePlayersEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPhotoThemePlayersEventOutDescriptor =
    $convert.base64Decode(
        'ChxHZXRQaG90b1RoZW1lUGxheWVyc0V2ZW50T3V0EjUKB3BsYXllcnMYASADKAsyGy5nZW5lcm'
        'F0ZWQuUGhvdG9UaGVtZVBsYXllclIHcGxheWVycw==');

@$core.Deprecated('Use setTournamentPhotoThemeEventDescriptor instead')
const SetTournamentPhotoThemeEvent$json = {
  '1': 'SetTournamentPhotoThemeEvent',
  '2': [
    {
      '1': 'themeId',
      '3': 1,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'themeId',
      '17': true
    },
  ],
  '8': [
    {'1': '_themeId'},
  ],
};

/// Descriptor for `SetTournamentPhotoThemeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setTournamentPhotoThemeEventDescriptor =
    $convert.base64Decode(
        'ChxTZXRUb3VybmFtZW50UGhvdG9UaGVtZUV2ZW50Eh0KB3RoZW1lSWQYASABKAVIAFIHdGhlbW'
        'VJZIgBAUIKCghfdGhlbWVJZA==');

@$core.Deprecated('Use setClubPhotoThemeEventDescriptor instead')
const SetClubPhotoThemeEvent$json = {
  '1': 'SetClubPhotoThemeEvent',
  '2': [
    {
      '1': 'themeId',
      '3': 1,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'themeId',
      '17': true
    },
  ],
  '8': [
    {'1': '_themeId'},
  ],
};

/// Descriptor for `SetClubPhotoThemeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setClubPhotoThemeEventDescriptor =
    $convert.base64Decode(
        'ChZTZXRDbHViUGhvdG9UaGVtZUV2ZW50Eh0KB3RoZW1lSWQYASABKAVIAFIHdGhlbWVJZIgBAU'
        'IKCghfdGhlbWVJZA==');

@$core.Deprecated('Use setTournamentDesignEventDescriptor instead')
const SetTournamentDesignEvent$json = {
  '1': 'SetTournamentDesignEvent',
  '2': [
    {
      '1': 'designKey',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'designKey',
      '17': true
    },
  ],
  '8': [
    {'1': '_designKey'},
  ],
};

/// Descriptor for `SetTournamentDesignEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setTournamentDesignEventDescriptor =
    $convert.base64Decode(
        'ChhTZXRUb3VybmFtZW50RGVzaWduRXZlbnQSIQoJZGVzaWduS2V5GAEgASgJSABSCWRlc2lnbk'
        'tleYgBAUIMCgpfZGVzaWduS2V5');

@$core.Deprecated('Use addPlayerToThemeEventDescriptor instead')
const AddPlayerToThemeEvent$json = {
  '1': 'AddPlayerToThemeEvent',
  '2': [
    {'1': 'playerId', '3': 1, '4': 1, '5': 5, '10': 'playerId'},
  ],
};

/// Descriptor for `AddPlayerToThemeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addPlayerToThemeEventDescriptor =
    $convert.base64Decode(
        'ChVBZGRQbGF5ZXJUb1RoZW1lRXZlbnQSGgoIcGxheWVySWQYASABKAVSCHBsYXllcklk');

@$core.Deprecated('Use addPlayersFromTournamentEventDescriptor instead')
const AddPlayersFromTournamentEvent$json = {
  '1': 'AddPlayersFromTournamentEvent',
  '2': [
    {'1': 'tournamentId', '3': 1, '4': 1, '5': 5, '10': 'tournamentId'},
  ],
};

/// Descriptor for `AddPlayersFromTournamentEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addPlayersFromTournamentEventDescriptor =
    $convert.base64Decode(
        'Ch1BZGRQbGF5ZXJzRnJvbVRvdXJuYW1lbnRFdmVudBIiCgx0b3VybmFtZW50SWQYASABKAVSDH'
        'RvdXJuYW1lbnRJZA==');

@$core.Deprecated('Use addPlayersFromTournamentEventOutDescriptor instead')
const AddPlayersFromTournamentEventOut$json = {
  '1': 'AddPlayersFromTournamentEventOut',
  '2': [
    {'1': 'addedCount', '3': 1, '4': 1, '5': 5, '10': 'addedCount'},
  ],
};

/// Descriptor for `AddPlayersFromTournamentEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addPlayersFromTournamentEventOutDescriptor =
    $convert.base64Decode(
        'CiBBZGRQbGF5ZXJzRnJvbVRvdXJuYW1lbnRFdmVudE91dBIeCgphZGRlZENvdW50GAEgASgFUg'
        'phZGRlZENvdW50');

@$core.Deprecated('Use addPlayersEventDescriptor instead')
const AddPlayersEvent$json = {
  '1': 'AddPlayersEvent',
  '2': [
    {
      '1': 'players',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.Player',
      '10': 'players'
    },
  ],
};

/// Descriptor for `AddPlayersEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addPlayersEventDescriptor = $convert.base64Decode(
    'Cg9BZGRQbGF5ZXJzRXZlbnQSKwoHcGxheWVycxgBIAMoCzIRLmdlbmVyYXRlZC5QbGF5ZXJSB3'
    'BsYXllcnM=');

@$core.Deprecated('Use addPlayersEventOutDescriptor instead')
const AddPlayersEventOut$json = {
  '1': 'AddPlayersEventOut',
  '2': [
    {'1': 'addedCount', '3': 1, '4': 1, '5': 5, '10': 'addedCount'},
  ],
};

/// Descriptor for `AddPlayersEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addPlayersEventOutDescriptor = $convert.base64Decode(
    'ChJBZGRQbGF5ZXJzRXZlbnRPdXQSHgoKYWRkZWRDb3VudBgBIAEoBVIKYWRkZWRDb3VudA==');

@$core.Deprecated('Use refereeAssignmentDescriptor instead')
const RefereeAssignment$json = {
  '1': 'RefereeAssignment',
  '2': [
    {'1': 'table', '3': 1, '4': 1, '5': 5, '10': 'table'},
    {
      '1': 'referee',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'referee'
    },
  ],
};

/// Descriptor for `RefereeAssignment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refereeAssignmentDescriptor = $convert.base64Decode(
    'ChFSZWZlcmVlQXNzaWdubWVudBIUCgV0YWJsZRgBIAEoBVIFdGFibGUSKwoHcmVmZXJlZRgCIA'
    'EoCzIRLmdlbmVyYXRlZC5QbGF5ZXJSB3JlZmVyZWU=');

@$core.Deprecated('Use setRefereeEventDescriptor instead')
const SetRefereeEvent$json = {
  '1': 'SetRefereeEvent',
  '2': [
    {'1': 'table', '3': 1, '4': 1, '5': 5, '10': 'table'},
    {
      '1': 'referee',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'referee'
    },
  ],
};

/// Descriptor for `SetRefereeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setRefereeEventDescriptor = $convert.base64Decode(
    'Cg9TZXRSZWZlcmVlRXZlbnQSFAoFdGFibGUYASABKAVSBXRhYmxlEisKB3JlZmVyZWUYAiABKA'
    'syES5nZW5lcmF0ZWQuUGxheWVyUgdyZWZlcmVl');

@$core.Deprecated('Use deleteRefereeEventDescriptor instead')
const DeleteRefereeEvent$json = {
  '1': 'DeleteRefereeEvent',
  '2': [
    {'1': 'table', '3': 1, '4': 1, '5': 5, '10': 'table'},
  ],
};

/// Descriptor for `DeleteRefereeEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteRefereeEventDescriptor = $convert
    .base64Decode('ChJEZWxldGVSZWZlcmVlRXZlbnQSFAoFdGFibGUYASABKAVSBXRhYmxl');

@$core.Deprecated('Use getRefereesEventOutDescriptor instead')
const GetRefereesEventOut$json = {
  '1': 'GetRefereesEventOut',
  '2': [
    {
      '1': 'assignments',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.RefereeAssignment',
      '10': 'assignments'
    },
  ],
};

/// Descriptor for `GetRefereesEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getRefereesEventOutDescriptor = $convert.base64Decode(
    'ChNHZXRSZWZlcmVlc0V2ZW50T3V0Ej4KC2Fzc2lnbm1lbnRzGAEgAygLMhwuZ2VuZXJhdGVkLl'
    'JlZmVyZWVBc3NpZ25tZW50Ugthc3NpZ25tZW50cw==');

@$core.Deprecated('Use substitutePlayerEventDescriptor instead')
const SubstitutePlayerEvent$json = {
  '1': 'SubstitutePlayerEvent',
  '2': [
    {'1': 'oldPlayerId', '3': 1, '4': 1, '5': 5, '10': 'oldPlayerId'},
    {'1': 'newPlayerId', '3': 2, '4': 1, '5': 5, '10': 'newPlayerId'},
    {'1': 'games', '3': 3, '4': 3, '5': 5, '10': 'games'},
  ],
};

/// Descriptor for `SubstitutePlayerEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List substitutePlayerEventDescriptor = $convert.base64Decode(
    'ChVTdWJzdGl0dXRlUGxheWVyRXZlbnQSIAoLb2xkUGxheWVySWQYASABKAVSC29sZFBsYXllck'
    'lkEiAKC25ld1BsYXllcklkGAIgASgFUgtuZXdQbGF5ZXJJZBIUCgVnYW1lcxgDIAMoBVIFZ2Ft'
    'ZXM=');

@$core.Deprecated('Use obsSceneMappingDescriptor instead')
const ObsSceneMapping$json = {
  '1': 'ObsSceneMapping',
  '2': [
    {'1': 'day', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'day', '17': true},
    {'1': 'night', '3': 2, '4': 1, '5': 9, '9': 1, '10': 'night', '17': true},
    {
      '1': 'breakPhase',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'breakPhase',
      '17': true
    },
  ],
  '8': [
    {'1': '_day'},
    {'1': '_night'},
    {'1': '_breakPhase'},
  ],
};

/// Descriptor for `ObsSceneMapping`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List obsSceneMappingDescriptor = $convert.base64Decode(
    'Cg9PYnNTY2VuZU1hcHBpbmcSFQoDZGF5GAEgASgJSABSA2RheYgBARIZCgVuaWdodBgCIAEoCU'
    'gBUgVuaWdodIgBARIjCgpicmVha1BoYXNlGAMgASgJSAJSCmJyZWFrUGhhc2WIAQFCBgoEX2Rh'
    'eUIICgZfbmlnaHRCDQoLX2JyZWFrUGhhc2U=');

@$core.Deprecated('Use obsStateDescriptor instead')
const ObsState$json = {
  '1': 'ObsState',
  '2': [
    {'1': 'connected', '3': 1, '4': 1, '5': 8, '10': 'connected'},
    {'1': 'controlLevel', '3': 2, '4': 1, '5': 5, '10': 'controlLevel'},
    {'1': 'scenes', '3': 3, '4': 3, '5': 9, '10': 'scenes'},
    {
      '1': 'currentScene',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'currentScene',
      '17': true
    },
  ],
  '8': [
    {'1': '_currentScene'},
  ],
};

/// Descriptor for `ObsState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List obsStateDescriptor = $convert.base64Decode(
    'CghPYnNTdGF0ZRIcCgljb25uZWN0ZWQYASABKAhSCWNvbm5lY3RlZBIiCgxjb250cm9sTGV2ZW'
    'wYAiABKAVSDGNvbnRyb2xMZXZlbBIWCgZzY2VuZXMYAyADKAlSBnNjZW5lcxInCgxjdXJyZW50'
    'U2NlbmUYBCABKAlIAFIMY3VycmVudFNjZW5liAEBQg8KDV9jdXJyZW50U2NlbmU=');

@$core.Deprecated('Use gameStreamDescriptor instead')
const GameStream$json = {
  '1': 'GameStream',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'tableNumber', '3': 2, '4': 1, '5': 5, '10': 'tableNumber'},
    {
      '1': 'viewerUrl',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'viewerUrl',
      '17': true
    },
    {'1': 'active', '3': 4, '4': 1, '5': 8, '10': 'active'},
    {'1': 'startedAt', '3': 5, '4': 1, '5': 9, '10': 'startedAt'},
  ],
  '8': [
    {'1': '_viewerUrl'},
  ],
};

/// Descriptor for `GameStream`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gameStreamDescriptor = $convert.base64Decode(
    'CgpHYW1lU3RyZWFtEg4KAmlkGAEgASgFUgJpZBIgCgt0YWJsZU51bWJlchgCIAEoBVILdGFibG'
    'VOdW1iZXISIQoJdmlld2VyVXJsGAMgASgJSABSCXZpZXdlclVybIgBARIWCgZhY3RpdmUYBCAB'
    'KAhSBmFjdGl2ZRIcCglzdGFydGVkQXQYBSABKAlSCXN0YXJ0ZWRBdEIMCgpfdmlld2VyVXJs');

@$core.Deprecated('Use gameStreamAdminDescriptor instead')
const GameStreamAdmin$json = {
  '1': 'GameStreamAdmin',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'tableNumber', '3': 2, '4': 1, '5': 5, '10': 'tableNumber'},
    {
      '1': 'viewerUrl',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'viewerUrl',
      '17': true
    },
    {
      '1': 'rtmpServerUrl',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'rtmpServerUrl',
      '17': true
    },
    {
      '1': 'rtmpKey',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'rtmpKey',
      '17': true
    },
    {'1': 'active', '3': 6, '4': 1, '5': 8, '10': 'active'},
    {'1': 'startedAt', '3': 7, '4': 1, '5': 9, '10': 'startedAt'},
    {
      '1': 'broadcastToken',
      '3': 8,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'broadcastToken',
      '17': true
    },
  ],
  '8': [
    {'1': '_viewerUrl'},
    {'1': '_rtmpServerUrl'},
    {'1': '_rtmpKey'},
    {'1': '_broadcastToken'},
  ],
};

/// Descriptor for `GameStreamAdmin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gameStreamAdminDescriptor = $convert.base64Decode(
    'Cg9HYW1lU3RyZWFtQWRtaW4SDgoCaWQYASABKAVSAmlkEiAKC3RhYmxlTnVtYmVyGAIgASgFUg'
    't0YWJsZU51bWJlchIhCgl2aWV3ZXJVcmwYAyABKAlIAFIJdmlld2VyVXJsiAEBEikKDXJ0bXBT'
    'ZXJ2ZXJVcmwYBCABKAlIAVINcnRtcFNlcnZlclVybIgBARIdCgdydG1wS2V5GAUgASgJSAJSB3'
    'J0bXBLZXmIAQESFgoGYWN0aXZlGAYgASgIUgZhY3RpdmUSHAoJc3RhcnRlZEF0GAcgASgJUglz'
    'dGFydGVkQXQSKwoOYnJvYWRjYXN0VG9rZW4YCCABKAlIA1IOYnJvYWRjYXN0VG9rZW6IAQFCDA'
    'oKX3ZpZXdlclVybEIQCg5fcnRtcFNlcnZlclVybEIKCghfcnRtcEtleUIRCg9fYnJvYWRjYXN0'
    'VG9rZW4=');

@$core.Deprecated('Use setStreamEventDescriptor instead')
const SetStreamEvent$json = {
  '1': 'SetStreamEvent',
  '2': [
    {'1': 'tableNumber', '3': 1, '4': 1, '5': 5, '10': 'tableNumber'},
    {
      '1': 'viewerUrl',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'viewerUrl',
      '17': true
    },
    {
      '1': 'rtmpServerUrl',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'rtmpServerUrl',
      '17': true
    },
    {
      '1': 'rtmpKey',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'rtmpKey',
      '17': true
    },
  ],
  '8': [
    {'1': '_viewerUrl'},
    {'1': '_rtmpServerUrl'},
    {'1': '_rtmpKey'},
  ],
};

/// Descriptor for `SetStreamEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setStreamEventDescriptor = $convert.base64Decode(
    'Cg5TZXRTdHJlYW1FdmVudBIgCgt0YWJsZU51bWJlchgBIAEoBVILdGFibGVOdW1iZXISIQoJdm'
    'lld2VyVXJsGAIgASgJSABSCXZpZXdlclVybIgBARIpCg1ydG1wU2VydmVyVXJsGAMgASgJSAFS'
    'DXJ0bXBTZXJ2ZXJVcmyIAQESHQoHcnRtcEtleRgEIAEoCUgCUgdydG1wS2V5iAEBQgwKCl92aW'
    'V3ZXJVcmxCEAoOX3J0bXBTZXJ2ZXJVcmxCCgoIX3J0bXBLZXk=');

@$core.Deprecated('Use startVkStreamEventDescriptor instead')
const StartVkStreamEvent$json = {
  '1': 'StartVkStreamEvent',
  '2': [
    {'1': 'tableNumber', '3': 1, '4': 1, '5': 5, '10': 'tableNumber'},
  ],
};

/// Descriptor for `StartVkStreamEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startVkStreamEventDescriptor = $convert.base64Decode(
    'ChJTdGFydFZrU3RyZWFtRXZlbnQSIAoLdGFibGVOdW1iZXIYASABKAVSC3RhYmxlTnVtYmVy');

@$core.Deprecated('Use getStreamsOutDescriptor instead')
const GetStreamsOut$json = {
  '1': 'GetStreamsOut',
  '2': [
    {
      '1': 'streams',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.GameStream',
      '10': 'streams'
    },
  ],
};

/// Descriptor for `GetStreamsOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getStreamsOutDescriptor = $convert.base64Decode(
    'Cg1HZXRTdHJlYW1zT3V0Ei8KB3N0cmVhbXMYASADKAsyFS5nZW5lcmF0ZWQuR2FtZVN0cmVhbV'
    'IHc3RyZWFtcw==');

@$core.Deprecated('Use getStreamsAdminOutDescriptor instead')
const GetStreamsAdminOut$json = {
  '1': 'GetStreamsAdminOut',
  '2': [
    {
      '1': 'streams',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.GameStreamAdmin',
      '10': 'streams'
    },
  ],
};

/// Descriptor for `GetStreamsAdminOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getStreamsAdminOutDescriptor = $convert.base64Decode(
    'ChJHZXRTdHJlYW1zQWRtaW5PdXQSNAoHc3RyZWFtcxgBIAMoCzIaLmdlbmVyYXRlZC5HYW1lU3'
    'RyZWFtQWRtaW5SB3N0cmVhbXM=');

@$core.Deprecated('Use clubSeatingContentDescriptor instead')
const ClubSeatingContent$json = {
  '1': 'ClubSeatingContent',
  '2': [
    {
      '1': 'roles',
      '3': 1,
      '4': 3,
      '5': 14,
      '6': '.generated.PlayerRole',
      '10': 'roles'
    },
    {
      '1': 'status',
      '3': 2,
      '4': 3,
      '5': 14,
      '6': '.generated.PlayerStatus',
      '10': 'status'
    },
    {'1': 'images', '3': 3, '4': 3, '5': 9, '10': 'images'},
    {'1': 'names', '3': 4, '4': 3, '5': 9, '10': 'names'},
    {
      '1': 'broadcastPhase',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.generated.BroadcastPhase',
      '10': 'broadcastPhase'
    },
    {'1': 'soundEnabled', '3': 6, '4': 1, '5': 8, '10': 'soundEnabled'},
    {
      '1': 'obsScenes',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.generated.ObsSceneMapping',
      '10': 'obsScenes'
    },
    {
      '1': 'obs',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.generated.ObsState',
      '10': 'obs'
    },
    {'1': 'fouls', '3': 9, '4': 3, '5': 5, '10': 'fouls'},
    {'1': 'technicalFouls', '3': 10, '4': 3, '5': 8, '10': 'technicalFouls'},
  ],
};

/// Descriptor for `ClubSeatingContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubSeatingContentDescriptor = $convert.base64Decode(
    'ChJDbHViU2VhdGluZ0NvbnRlbnQSKwoFcm9sZXMYASADKA4yFS5nZW5lcmF0ZWQuUGxheWVyUm'
    '9sZVIFcm9sZXMSLwoGc3RhdHVzGAIgAygOMhcuZ2VuZXJhdGVkLlBsYXllclN0YXR1c1IGc3Rh'
    'dHVzEhYKBmltYWdlcxgDIAMoCVIGaW1hZ2VzEhQKBW5hbWVzGAQgAygJUgVuYW1lcxJBCg5icm'
    '9hZGNhc3RQaGFzZRgFIAEoDjIZLmdlbmVyYXRlZC5Ccm9hZGNhc3RQaGFzZVIOYnJvYWRjYXN0'
    'UGhhc2USIgoMc291bmRFbmFibGVkGAYgASgIUgxzb3VuZEVuYWJsZWQSOAoJb2JzU2NlbmVzGA'
    'cgASgLMhouZ2VuZXJhdGVkLk9ic1NjZW5lTWFwcGluZ1IJb2JzU2NlbmVzEiUKA29icxgIIAEo'
    'CzITLmdlbmVyYXRlZC5PYnNTdGF0ZVIDb2JzEhQKBWZvdWxzGAkgAygFUgVmb3VscxImCg50ZW'
    'NobmljYWxGb3VscxgKIAMoCFIOdGVjaG5pY2FsRm91bHM=');

@$core.Deprecated('Use changeClubSeatingContentDescriptor instead')
const ChangeClubSeatingContent$json = {
  '1': 'ChangeClubSeatingContent',
  '2': [
    {'1': 'player', '3': 1, '4': 1, '5': 5, '9': 0, '10': 'player', '17': true},
    {
      '1': 'playerId',
      '3': 2,
      '4': 1,
      '5': 5,
      '9': 1,
      '10': 'playerId',
      '17': true
    },
    {
      '1': 'role',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.generated.PlayerRole',
      '9': 2,
      '10': 'role',
      '17': true
    },
    {
      '1': 'status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.generated.PlayerStatus',
      '9': 3,
      '10': 'status',
      '17': true
    },
    {
      '1': 'broadcastPhase',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.generated.BroadcastPhase',
      '9': 4,
      '10': 'broadcastPhase',
      '17': true
    },
    {
      '1': 'soundEnabled',
      '3': 6,
      '4': 1,
      '5': 8,
      '9': 5,
      '10': 'soundEnabled',
      '17': true
    },
    {
      '1': 'obsScenes',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.generated.ObsSceneMapping',
      '9': 6,
      '10': 'obsScenes',
      '17': true
    },
    {'1': 'fouls', '3': 8, '4': 1, '5': 5, '9': 7, '10': 'fouls', '17': true},
    {
      '1': 'technicalFoul',
      '3': 9,
      '4': 1,
      '5': 8,
      '9': 8,
      '10': 'technicalFoul',
      '17': true
    },
  ],
  '8': [
    {'1': '_player'},
    {'1': '_playerId'},
    {'1': '_role'},
    {'1': '_status'},
    {'1': '_broadcastPhase'},
    {'1': '_soundEnabled'},
    {'1': '_obsScenes'},
    {'1': '_fouls'},
    {'1': '_technicalFoul'},
  ],
};

/// Descriptor for `ChangeClubSeatingContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changeClubSeatingContentDescriptor = $convert.base64Decode(
    'ChhDaGFuZ2VDbHViU2VhdGluZ0NvbnRlbnQSGwoGcGxheWVyGAEgASgFSABSBnBsYXllcogBAR'
    'IfCghwbGF5ZXJJZBgCIAEoBUgBUghwbGF5ZXJJZIgBARIuCgRyb2xlGAMgASgOMhUuZ2VuZXJh'
    'dGVkLlBsYXllclJvbGVIAlIEcm9sZYgBARI0CgZzdGF0dXMYBCABKA4yFy5nZW5lcmF0ZWQuUG'
    'xheWVyU3RhdHVzSANSBnN0YXR1c4gBARJGCg5icm9hZGNhc3RQaGFzZRgFIAEoDjIZLmdlbmVy'
    'YXRlZC5Ccm9hZGNhc3RQaGFzZUgEUg5icm9hZGNhc3RQaGFzZYgBARInCgxzb3VuZEVuYWJsZW'
    'QYBiABKAhIBVIMc291bmRFbmFibGVkiAEBEj0KCW9ic1NjZW5lcxgHIAEoCzIaLmdlbmVyYXRl'
    'ZC5PYnNTY2VuZU1hcHBpbmdIBlIJb2JzU2NlbmVziAEBEhkKBWZvdWxzGAggASgFSAdSBWZvdW'
    'xziAEBEikKDXRlY2huaWNhbEZvdWwYCSABKAhICFINdGVjaG5pY2FsRm91bIgBAUIJCgdfcGxh'
    'eWVyQgsKCV9wbGF5ZXJJZEIHCgVfcm9sZUIJCgdfc3RhdHVzQhEKD19icm9hZGNhc3RQaGFzZU'
    'IPCg1fc291bmRFbmFibGVkQgwKCl9vYnNTY2VuZXNCCAoGX2ZvdWxzQhAKDl90ZWNobmljYWxG'
    'b3Vs');

@$core.Deprecated('Use clubTranslationKeyEventOutDescriptor instead')
const ClubTranslationKeyEventOut$json = {
  '1': 'ClubTranslationKeyEventOut',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
  ],
};

/// Descriptor for `ClubTranslationKeyEventOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clubTranslationKeyEventOutDescriptor =
    $convert.base64Decode(
        'ChpDbHViVHJhbnNsYXRpb25LZXlFdmVudE91dBIQCgNrZXkYASABKAlSA2tleQ==');

@$core.Deprecated('Use broadcastCredentialsOutDescriptor instead')
const BroadcastCredentialsOut$json = {
  '1': 'BroadcastCredentialsOut',
  '2': [
    {'1': 'tableNumber', '3': 1, '4': 1, '5': 5, '10': 'tableNumber'},
    {'1': 'rtmpServerUrl', '3': 2, '4': 1, '5': 9, '10': 'rtmpServerUrl'},
    {'1': 'rtmpKey', '3': 3, '4': 1, '5': 9, '10': 'rtmpKey'},
    {
      '1': 'breakPlaceholderImageUrl',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'breakPlaceholderImageUrl',
      '17': true
    },
    {
      '1': 'brandImageUrl',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'brandImageUrl',
      '17': true
    },
    {
      '1': 'overlayDesignKey',
      '3': 6,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'overlayDesignKey',
      '17': true
    },
  ],
  '8': [
    {'1': '_breakPlaceholderImageUrl'},
    {'1': '_brandImageUrl'},
    {'1': '_overlayDesignKey'},
  ],
};

/// Descriptor for `BroadcastCredentialsOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List broadcastCredentialsOutDescriptor = $convert.base64Decode(
    'ChdCcm9hZGNhc3RDcmVkZW50aWFsc091dBIgCgt0YWJsZU51bWJlchgBIAEoBVILdGFibGVOdW'
    '1iZXISJAoNcnRtcFNlcnZlclVybBgCIAEoCVINcnRtcFNlcnZlclVybBIYCgdydG1wS2V5GAMg'
    'ASgJUgdydG1wS2V5Ej8KGGJyZWFrUGxhY2Vob2xkZXJJbWFnZVVybBgEIAEoCUgAUhhicmVha1'
    'BsYWNlaG9sZGVySW1hZ2VVcmyIAQESKQoNYnJhbmRJbWFnZVVybBgFIAEoCUgBUg1icmFuZElt'
    'YWdlVXJsiAEBEi8KEG92ZXJsYXlEZXNpZ25LZXkYBiABKAlIAlIQb3ZlcmxheURlc2lnbktleY'
    'gBAUIbChlfYnJlYWtQbGFjZWhvbGRlckltYWdlVXJsQhAKDl9icmFuZEltYWdlVXJsQhMKEV9v'
    'dmVybGF5RGVzaWduS2V5');

@$core.Deprecated('Use setStreamSettingsEventDescriptor instead')
const SetStreamSettingsEvent$json = {
  '1': 'SetStreamSettingsEvent',
  '2': [
    {
      '1': 'breakPlaceholderImageUrl',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'breakPlaceholderImageUrl',
      '17': true
    },
    {
      '1': 'brandImageUrl',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'brandImageUrl',
      '17': true
    },
  ],
  '8': [
    {'1': '_breakPlaceholderImageUrl'},
    {'1': '_brandImageUrl'},
  ],
};

/// Descriptor for `SetStreamSettingsEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setStreamSettingsEventDescriptor = $convert.base64Decode(
    'ChZTZXRTdHJlYW1TZXR0aW5nc0V2ZW50Ej8KGGJyZWFrUGxhY2Vob2xkZXJJbWFnZVVybBgBIA'
    'EoCUgAUhhicmVha1BsYWNlaG9sZGVySW1hZ2VVcmyIAQESKQoNYnJhbmRJbWFnZVVybBgCIAEo'
    'CUgBUg1icmFuZEltYWdlVXJsiAEBQhsKGV9icmVha1BsYWNlaG9sZGVySW1hZ2VVcmxCEAoOX2'
    'JyYW5kSW1hZ2VVcmw=');

@$core.Deprecated('Use streamSettingsOutDescriptor instead')
const StreamSettingsOut$json = {
  '1': 'StreamSettingsOut',
  '2': [
    {
      '1': 'breakPlaceholderImageUrl',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'breakPlaceholderImageUrl',
      '17': true
    },
    {
      '1': 'brandImageUrl',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'brandImageUrl',
      '17': true
    },
  ],
  '8': [
    {'1': '_breakPlaceholderImageUrl'},
    {'1': '_brandImageUrl'},
  ],
};

/// Descriptor for `StreamSettingsOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamSettingsOutDescriptor = $convert.base64Decode(
    'ChFTdHJlYW1TZXR0aW5nc091dBI/ChhicmVha1BsYWNlaG9sZGVySW1hZ2VVcmwYASABKAlIAF'
    'IYYnJlYWtQbGFjZWhvbGRlckltYWdlVXJsiAEBEikKDWJyYW5kSW1hZ2VVcmwYAiABKAlIAVIN'
    'YnJhbmRJbWFnZVVybIgBAUIbChlfYnJlYWtQbGFjZWhvbGRlckltYWdlVXJsQhAKDl9icmFuZE'
    'ltYWdlVXJs');

@$core.Deprecated('Use checklistItemDescriptor instead')
const ChecklistItem$json = {
  '1': 'ChecklistItem',
  '2': [
    {
      '1': 'key',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.generated.ChecklistItemKey',
      '10': 'key'
    },
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.generated.ChecklistItemStatus',
      '10': 'status'
    },
    {
      '1': 'current',
      '3': 3,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'current',
      '17': true
    },
    {'1': 'total', '3': 4, '4': 1, '5': 5, '9': 1, '10': 'total', '17': true},
    {'1': 'unavailable', '3': 5, '4': 1, '5': 8, '10': 'unavailable'},
  ],
  '8': [
    {'1': '_current'},
    {'1': '_total'},
  ],
};

/// Descriptor for `ChecklistItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checklistItemDescriptor = $convert.base64Decode(
    'Cg1DaGVja2xpc3RJdGVtEi0KA2tleRgBIAEoDjIbLmdlbmVyYXRlZC5DaGVja2xpc3RJdGVtS2'
    'V5UgNrZXkSNgoGc3RhdHVzGAIgASgOMh4uZ2VuZXJhdGVkLkNoZWNrbGlzdEl0ZW1TdGF0dXNS'
    'BnN0YXR1cxIdCgdjdXJyZW50GAMgASgFSABSB2N1cnJlbnSIAQESGQoFdG90YWwYBCABKAVIAV'
    'IFdG90YWyIAQESIAoLdW5hdmFpbGFibGUYBSABKAhSC3VuYXZhaWxhYmxlQgoKCF9jdXJyZW50'
    'QggKBl90b3RhbA==');

@$core.Deprecated('Use tournamentChecklistOutDescriptor instead')
const TournamentChecklistOut$json = {
  '1': 'TournamentChecklistOut',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.generated.ChecklistItem',
      '10': 'items'
    },
    {'1': 'isFsm', '3': 2, '4': 1, '5': 8, '10': 'isFsm'},
  ],
};

/// Descriptor for `TournamentChecklistOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tournamentChecklistOutDescriptor =
    $convert.base64Decode(
        'ChZUb3VybmFtZW50Q2hlY2tsaXN0T3V0Ei4KBWl0ZW1zGAEgAygLMhguZ2VuZXJhdGVkLkNoZW'
        'NrbGlzdEl0ZW1SBWl0ZW1zEhQKBWlzRnNtGAIgASgIUgVpc0ZzbQ==');

@$core.Deprecated('Use setChecklistDismissedEventDescriptor instead')
const SetChecklistDismissedEvent$json = {
  '1': 'SetChecklistDismissedEvent',
  '2': [
    {
      '1': 'keys',
      '3': 1,
      '4': 3,
      '5': 14,
      '6': '.generated.ChecklistItemKey',
      '10': 'keys'
    },
    {'1': 'dismissed', '3': 2, '4': 1, '5': 8, '10': 'dismissed'},
  ],
};

/// Descriptor for `SetChecklistDismissedEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setChecklistDismissedEventDescriptor =
    $convert.base64Decode(
        'ChpTZXRDaGVja2xpc3REaXNtaXNzZWRFdmVudBIvCgRrZXlzGAEgAygOMhsuZ2VuZXJhdGVkLk'
        'NoZWNrbGlzdEl0ZW1LZXlSBGtleXMSHAoJZGlzbWlzc2VkGAIgASgIUglkaXNtaXNzZWQ=');

@$core.Deprecated('Use notificationCoverageOutDescriptor instead')
const NotificationCoverageOut$json = {
  '1': 'NotificationCoverageOut',
  '2': [
    {'1': 'isFsm', '3': 1, '4': 1, '5': 8, '10': 'isFsm'},
    {'1': 'total', '3': 2, '4': 1, '5': 5, '10': 'total'},
    {'1': 'reachable', '3': 3, '4': 1, '5': 5, '10': 'reachable'},
    {'1': 'telegram', '3': 4, '4': 1, '5': 5, '10': 'telegram'},
    {'1': 'vk', '3': 5, '4': 1, '5': 5, '10': 'vk'},
    {'1': 'push', '3': 6, '4': 1, '5': 5, '10': 'push'},
    {
      '1': 'unreachable',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.generated.UnreachablePlayer',
      '10': 'unreachable'
    },
    {'1': 'unavailable', '3': 8, '4': 1, '5': 8, '10': 'unavailable'},
  ],
};

/// Descriptor for `NotificationCoverageOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationCoverageOutDescriptor = $convert.base64Decode(
    'ChdOb3RpZmljYXRpb25Db3ZlcmFnZU91dBIUCgVpc0ZzbRgBIAEoCFIFaXNGc20SFAoFdG90YW'
    'wYAiABKAVSBXRvdGFsEhwKCXJlYWNoYWJsZRgDIAEoBVIJcmVhY2hhYmxlEhoKCHRlbGVncmFt'
    'GAQgASgFUgh0ZWxlZ3JhbRIOCgJ2axgFIAEoBVICdmsSEgoEcHVzaBgGIAEoBVIEcHVzaBI+Cg'
    't1bnJlYWNoYWJsZRgHIAMoCzIcLmdlbmVyYXRlZC5VbnJlYWNoYWJsZVBsYXllclILdW5yZWFj'
    'aGFibGUSIAoLdW5hdmFpbGFibGUYCCABKAhSC3VuYXZhaWxhYmxl');

@$core.Deprecated('Use unreachablePlayerDescriptor instead')
const UnreachablePlayer$json = {
  '1': 'UnreachablePlayer',
  '2': [
    {
      '1': 'player',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.generated.Player',
      '10': 'player'
    },
    {'1': 'hasFsmNickname', '3': 2, '4': 1, '5': 8, '10': 'hasFsmNickname'},
  ],
};

/// Descriptor for `UnreachablePlayer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unreachablePlayerDescriptor = $convert.base64Decode(
    'ChFVbnJlYWNoYWJsZVBsYXllchIpCgZwbGF5ZXIYASABKAsyES5nZW5lcmF0ZWQuUGxheWVyUg'
    'ZwbGF5ZXISJgoOaGFzRnNtTmlja25hbWUYAiABKAhSDmhhc0ZzbU5pY2tuYW1l');
