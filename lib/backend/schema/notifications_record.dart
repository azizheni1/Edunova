import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationsRecord extends FirestoreRecord {
  NotificationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "is_a_like" field.
  bool? _isALike;
  bool get isALike => _isALike ?? false;
  bool hasIsALike() => _isALike != null;

  // "is_read" field.
  bool? _isRead;
  bool get isRead => _isRead ?? false;
  bool hasIsRead() => _isRead != null;

  // "postRef" field.
  DocumentReference? _postRef;
  DocumentReference? get postRef => _postRef;
  bool hasPostRef() => _postRef != null;

  // "made_by" field.
  DocumentReference? _madeBy;
  DocumentReference? get madeBy => _madeBy;
  bool hasMadeBy() => _madeBy != null;

  // "made_to" field.
  DocumentReference? _madeTo;
  DocumentReference? get madeTo => _madeTo;
  bool hasMadeTo() => _madeTo != null;

  // "time" field.
  DateTime? _time;
  DateTime? get time => _time;
  bool hasTime() => _time != null;

  void _initializeFields() {
    _isALike = snapshotData['is_a_like'] as bool?;
    _isRead = snapshotData['is_read'] as bool?;
    _postRef = snapshotData['postRef'] as DocumentReference?;
    _madeBy = snapshotData['made_by'] as DocumentReference?;
    _madeTo = snapshotData['made_to'] as DocumentReference?;
    _time = snapshotData['time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notifications');

  static Stream<NotificationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationsRecord.fromSnapshot(s));

  static Future<NotificationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NotificationsRecord.fromSnapshot(s));

  static NotificationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationsRecordData({
  bool? isALike,
  bool? isRead,
  DocumentReference? postRef,
  DocumentReference? madeBy,
  DocumentReference? madeTo,
  DateTime? time,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'is_a_like': isALike,
      'is_read': isRead,
      'postRef': postRef,
      'made_by': madeBy,
      'made_to': madeTo,
      'time': time,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationsRecordDocumentEquality
    implements Equality<NotificationsRecord> {
  const NotificationsRecordDocumentEquality();

  @override
  bool equals(NotificationsRecord? e1, NotificationsRecord? e2) {
    return e1?.isALike == e2?.isALike &&
        e1?.isRead == e2?.isRead &&
        e1?.postRef == e2?.postRef &&
        e1?.madeBy == e2?.madeBy &&
        e1?.madeTo == e2?.madeTo &&
        e1?.time == e2?.time;
  }

  @override
  int hash(NotificationsRecord? e) => const ListEquality()
      .hash([e?.isALike, e?.isRead, e?.postRef, e?.madeBy, e?.madeTo, e?.time]);

  @override
  bool isValidKey(Object? o) => o is NotificationsRecord;
}
