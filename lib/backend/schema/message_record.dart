import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MessageRecord extends FirestoreRecord {
  MessageRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "messageOwner" field.
  DocumentReference? _messageOwner;
  DocumentReference? get messageOwner => _messageOwner;
  bool hasMessageOwner() => _messageOwner != null;

  // "chatRef" field.
  DocumentReference? _chatRef;
  DocumentReference? get chatRef => _chatRef;
  bool hasChatRef() => _chatRef != null;

  // "mssgTime" field.
  DateTime? _mssgTime;
  DateTime? get mssgTime => _mssgTime;
  bool hasMssgTime() => _mssgTime != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  void _initializeFields() {
    _messageOwner = snapshotData['messageOwner'] as DocumentReference?;
    _chatRef = snapshotData['chatRef'] as DocumentReference?;
    _mssgTime = snapshotData['mssgTime'] as DateTime?;
    _message = snapshotData['message'] as String?;
    _image = snapshotData['image'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('message');

  static Stream<MessageRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MessageRecord.fromSnapshot(s));

  static Future<MessageRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MessageRecord.fromSnapshot(s));

  static MessageRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MessageRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MessageRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MessageRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MessageRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MessageRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMessageRecordData({
  DocumentReference? messageOwner,
  DocumentReference? chatRef,
  DateTime? mssgTime,
  String? message,
  String? image,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'messageOwner': messageOwner,
      'chatRef': chatRef,
      'mssgTime': mssgTime,
      'message': message,
      'image': image,
    }.withoutNulls,
  );

  return firestoreData;
}

class MessageRecordDocumentEquality implements Equality<MessageRecord> {
  const MessageRecordDocumentEquality();

  @override
  bool equals(MessageRecord? e1, MessageRecord? e2) {
    return e1?.messageOwner == e2?.messageOwner &&
        e1?.chatRef == e2?.chatRef &&
        e1?.mssgTime == e2?.mssgTime &&
        e1?.message == e2?.message &&
        e1?.image == e2?.image;
  }

  @override
  int hash(MessageRecord? e) => const ListEquality()
      .hash([e?.messageOwner, e?.chatRef, e?.mssgTime, e?.message, e?.image]);

  @override
  bool isValidKey(Object? o) => o is MessageRecord;
}
