import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class QuizzInfoRecord extends FirestoreRecord {
  QuizzInfoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "totalQuestions" field.
  int? _totalQuestions;
  int get totalQuestions => _totalQuestions ?? 0;
  bool hasTotalQuestions() => _totalQuestions != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _description = snapshotData['description'] as String?;
    _totalQuestions = castToType<int>(snapshotData['totalQuestions']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('QuizzInfo');

  static Stream<QuizzInfoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => QuizzInfoRecord.fromSnapshot(s));

  static Future<QuizzInfoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => QuizzInfoRecord.fromSnapshot(s));

  static QuizzInfoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      QuizzInfoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static QuizzInfoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      QuizzInfoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'QuizzInfoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is QuizzInfoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createQuizzInfoRecordData({
  String? title,
  String? description,
  int? totalQuestions,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'description': description,
      'totalQuestions': totalQuestions,
    }.withoutNulls,
  );

  return firestoreData;
}

class QuizzInfoRecordDocumentEquality implements Equality<QuizzInfoRecord> {
  const QuizzInfoRecordDocumentEquality();

  @override
  bool equals(QuizzInfoRecord? e1, QuizzInfoRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.totalQuestions == e2?.totalQuestions;
  }

  @override
  int hash(QuizzInfoRecord? e) =>
      const ListEquality().hash([e?.title, e?.description, e?.totalQuestions]);

  @override
  bool isValidKey(Object? o) => o is QuizzInfoRecord;
}
