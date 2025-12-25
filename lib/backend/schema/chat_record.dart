import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChatRecord extends FirestoreRecord {
  ChatRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userAuth" field.
  DocumentReference? _userAuth;
  DocumentReference? get userAuth => _userAuth;
  bool hasUserAuth() => _userAuth != null;

  // "userOther" field.
  DocumentReference? _userOther;
  DocumentReference? get userOther => _userOther;
  bool hasUserOther() => _userOther != null;

  // "lastMessage" field.
  String? _lastMessage;
  String get lastMessage => _lastMessage ?? '';
  bool hasLastMessage() => _lastMessage != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "mssgTime" field.
  DateTime? _mssgTime;
  DateTime? get mssgTime => _mssgTime;
  bool hasMssgTime() => _mssgTime != null;

  // "isSeen" field.
  bool? _isSeen;
  bool get isSeen => _isSeen ?? false;
  bool hasIsSeen() => _isSeen != null;

  // "sender" field.
  DocumentReference? _sender;
  DocumentReference? get sender => _sender;
  bool hasSender() => _sender != null;

  void _initializeFields() {
    _userAuth = snapshotData['userAuth'] as DocumentReference?;
    _userOther = snapshotData['userOther'] as DocumentReference?;
    _lastMessage = snapshotData['lastMessage'] as String?;
    _user = snapshotData['user'] as DocumentReference?;
    _mssgTime = snapshotData['mssgTime'] as DateTime?;
    _isSeen = snapshotData['isSeen'] as bool?;
    _sender = snapshotData['sender'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('chat');

  static Stream<ChatRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChatRecord.fromSnapshot(s));

  static Future<ChatRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChatRecord.fromSnapshot(s));

  static ChatRecord fromSnapshot(DocumentSnapshot snapshot) => ChatRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChatRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChatRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChatRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChatRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChatRecordData({
  DocumentReference? userAuth,
  DocumentReference? userOther,
  String? lastMessage,
  DocumentReference? user,
  DateTime? mssgTime,
  bool? isSeen,
  DocumentReference? sender,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userAuth': userAuth,
      'userOther': userOther,
      'lastMessage': lastMessage,
      'user': user,
      'mssgTime': mssgTime,
      'isSeen': isSeen,
      'sender': sender,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChatRecordDocumentEquality implements Equality<ChatRecord> {
  const ChatRecordDocumentEquality();

  @override
  bool equals(ChatRecord? e1, ChatRecord? e2) {
    return e1?.userAuth == e2?.userAuth &&
        e1?.userOther == e2?.userOther &&
        e1?.lastMessage == e2?.lastMessage &&
        e1?.user == e2?.user &&
        e1?.mssgTime == e2?.mssgTime &&
        e1?.isSeen == e2?.isSeen &&
        e1?.sender == e2?.sender;
  }

  @override
  int hash(ChatRecord? e) => const ListEquality().hash([
        e?.userAuth,
        e?.userOther,
        e?.lastMessage,
        e?.user,
        e?.mssgTime,
        e?.isSeen,
        e?.sender
      ]);

  @override
  bool isValidKey(Object? o) => o is ChatRecord;
}
