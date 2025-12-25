import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SubmissionRecord extends FirestoreRecord {
  SubmissionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "trainingRef" field.
  DocumentReference? _trainingRef;
  DocumentReference? get trainingRef => _trainingRef;
  bool hasTrainingRef() => _trainingRef != null;

  // "studentRef" field.
  DocumentReference? _studentRef;
  DocumentReference? get studentRef => _studentRef;
  bool hasStudentRef() => _studentRef != null;

  // "submittedAt" field.
  DateTime? _submittedAt;
  DateTime? get submittedAt => _submittedAt;
  bool hasSubmittedAt() => _submittedAt != null;

  // "fileUrl" field.
  String? _fileUrl;
  String get fileUrl => _fileUrl ?? '';
  bool hasFileUrl() => _fileUrl != null;

  // "textAnswer" field.
  String? _textAnswer;
  String get textAnswer => _textAnswer ?? '';
  bool hasTextAnswer() => _textAnswer != null;

  // "submitted" field.
  String? _submitted;
  String get submitted => _submitted ?? '';
  bool hasSubmitted() => _submitted != null;

  // "score" field.
  int? _score;
  int get score => _score ?? 0;
  bool hasScore() => _score != null;

  // "plagiat" field.
  int? _plagiat;
  int get plagiat => _plagiat ?? 0;
  bool hasPlagiat() => _plagiat != null;

  void _initializeFields() {
    _trainingRef = snapshotData['trainingRef'] as DocumentReference?;
    _studentRef = snapshotData['studentRef'] as DocumentReference?;
    _submittedAt = snapshotData['submittedAt'] as DateTime?;
    _fileUrl = snapshotData['fileUrl'] as String?;
    _textAnswer = snapshotData['textAnswer'] as String?;
    _submitted = snapshotData['submitted'] as String?;
    _score = castToType<int>(snapshotData['score']);
    _plagiat = castToType<int>(snapshotData['plagiat']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('submission');

  static Stream<SubmissionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SubmissionRecord.fromSnapshot(s));

  static Future<SubmissionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SubmissionRecord.fromSnapshot(s));

  static SubmissionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SubmissionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SubmissionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SubmissionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SubmissionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SubmissionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSubmissionRecordData({
  DocumentReference? trainingRef,
  DocumentReference? studentRef,
  DateTime? submittedAt,
  String? fileUrl,
  String? textAnswer,
  String? submitted,
  int? score,
  int? plagiat,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'trainingRef': trainingRef,
      'studentRef': studentRef,
      'submittedAt': submittedAt,
      'fileUrl': fileUrl,
      'textAnswer': textAnswer,
      'submitted': submitted,
      'score': score,
      'plagiat': plagiat,
    }.withoutNulls,
  );

  return firestoreData;
}

class SubmissionRecordDocumentEquality implements Equality<SubmissionRecord> {
  const SubmissionRecordDocumentEquality();

  @override
  bool equals(SubmissionRecord? e1, SubmissionRecord? e2) {
    return e1?.trainingRef == e2?.trainingRef &&
        e1?.studentRef == e2?.studentRef &&
        e1?.submittedAt == e2?.submittedAt &&
        e1?.fileUrl == e2?.fileUrl &&
        e1?.textAnswer == e2?.textAnswer &&
        e1?.submitted == e2?.submitted &&
        e1?.score == e2?.score &&
        e1?.plagiat == e2?.plagiat;
  }

  @override
  int hash(SubmissionRecord? e) => const ListEquality().hash([
        e?.trainingRef,
        e?.studentRef,
        e?.submittedAt,
        e?.fileUrl,
        e?.textAnswer,
        e?.submitted,
        e?.score,
        e?.plagiat
      ]);

  @override
  bool isValidKey(Object? o) => o is SubmissionRecord;
}
