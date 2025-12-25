import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationStudentRecord extends FirestoreRecord {
  NotificationStudentRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "body" field.
  String? _body;
  String get body => _body ?? '';
  bool hasBody() => _body != null;

  // "isRead" field.
  bool? _isRead;
  bool get isRead => _isRead ?? false;
  bool hasIsRead() => _isRead != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _body = snapshotData['body'] as String?;
    _isRead = snapshotData['isRead'] as bool?;
    _type = snapshotData['type'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notificationStudent');

  static Stream<NotificationStudentRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationStudentRecord.fromSnapshot(s));

  static Future<NotificationStudentRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => NotificationStudentRecord.fromSnapshot(s));

  static NotificationStudentRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationStudentRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationStudentRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationStudentRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationStudentRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationStudentRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationStudentRecordData({
  String? title,
  String? body,
  bool? isRead,
  String? type,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'body': body,
      'isRead': isRead,
      'type': type,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationStudentRecordDocumentEquality
    implements Equality<NotificationStudentRecord> {
  const NotificationStudentRecordDocumentEquality();

  @override
  bool equals(NotificationStudentRecord? e1, NotificationStudentRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.body == e2?.body &&
        e1?.isRead == e2?.isRead &&
        e1?.type == e2?.type &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(NotificationStudentRecord? e) => const ListEquality()
      .hash([e?.title, e?.body, e?.isRead, e?.type, e?.createdAt]);

  @override
  bool isValidKey(Object? o) => o is NotificationStudentRecord;
}
