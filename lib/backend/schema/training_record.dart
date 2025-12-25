import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// this is the table of training.
class TrainingRecord extends FirestoreRecord {
  TrainingRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Task_Title" field.
  String? _taskTitle;
  String get taskTitle => _taskTitle ?? '';
  bool hasTaskTitle() => _taskTitle != null;

  // "Task_Description" field.
  String? _taskDescription;
  String get taskDescription => _taskDescription ?? '';
  bool hasTaskDescription() => _taskDescription != null;

  // "Select_Course" field.
  String? _selectCourse;
  String get selectCourse => _selectCourse ?? '';
  bool hasSelectCourse() => _selectCourse != null;

  // "Difficulty" field.
  int? _difficulty;
  int get difficulty => _difficulty ?? 0;
  bool hasDifficulty() => _difficulty != null;

  // "Date_Deadline" field.
  DateTime? _dateDeadline;
  DateTime? get dateDeadline => _dateDeadline;
  bool hasDateDeadline() => _dateDeadline != null;

  // "Point" field.
  int? _point;
  int get point => _point ?? 0;
  bool hasPoint() => _point != null;

  // "Submission_Type" field.
  String? _submissionType;
  String get submissionType => _submissionType ?? '';
  bool hasSubmissionType() => _submissionType != null;

  // "Details" field.
  String? _details;
  String get details => _details ?? '';
  bool hasDetails() => _details != null;

  // "Evaluation" field.
  String? _evaluation;
  String get evaluation => _evaluation ?? '';
  bool hasEvaluation() => _evaluation != null;

  // "UserReference" field.
  DocumentReference? _userReference;
  DocumentReference? get userReference => _userReference;
  bool hasUserReference() => _userReference != null;

  void _initializeFields() {
    _taskTitle = snapshotData['Task_Title'] as String?;
    _taskDescription = snapshotData['Task_Description'] as String?;
    _selectCourse = snapshotData['Select_Course'] as String?;
    _difficulty = castToType<int>(snapshotData['Difficulty']);
    _dateDeadline = snapshotData['Date_Deadline'] as DateTime?;
    _point = castToType<int>(snapshotData['Point']);
    _submissionType = snapshotData['Submission_Type'] as String?;
    _details = snapshotData['Details'] as String?;
    _evaluation = snapshotData['Evaluation'] as String?;
    _userReference = snapshotData['UserReference'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Training');

  static Stream<TrainingRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TrainingRecord.fromSnapshot(s));

  static Future<TrainingRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TrainingRecord.fromSnapshot(s));

  static TrainingRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TrainingRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TrainingRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TrainingRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TrainingRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TrainingRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTrainingRecordData({
  String? taskTitle,
  String? taskDescription,
  String? selectCourse,
  int? difficulty,
  DateTime? dateDeadline,
  int? point,
  String? submissionType,
  String? details,
  String? evaluation,
  DocumentReference? userReference,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Task_Title': taskTitle,
      'Task_Description': taskDescription,
      'Select_Course': selectCourse,
      'Difficulty': difficulty,
      'Date_Deadline': dateDeadline,
      'Point': point,
      'Submission_Type': submissionType,
      'Details': details,
      'Evaluation': evaluation,
      'UserReference': userReference,
    }.withoutNulls,
  );

  return firestoreData;
}

class TrainingRecordDocumentEquality implements Equality<TrainingRecord> {
  const TrainingRecordDocumentEquality();

  @override
  bool equals(TrainingRecord? e1, TrainingRecord? e2) {
    return e1?.taskTitle == e2?.taskTitle &&
        e1?.taskDescription == e2?.taskDescription &&
        e1?.selectCourse == e2?.selectCourse &&
        e1?.difficulty == e2?.difficulty &&
        e1?.dateDeadline == e2?.dateDeadline &&
        e1?.point == e2?.point &&
        e1?.submissionType == e2?.submissionType &&
        e1?.details == e2?.details &&
        e1?.evaluation == e2?.evaluation &&
        e1?.userReference == e2?.userReference;
  }

  @override
  int hash(TrainingRecord? e) => const ListEquality().hash([
        e?.taskTitle,
        e?.taskDescription,
        e?.selectCourse,
        e?.difficulty,
        e?.dateDeadline,
        e?.point,
        e?.submissionType,
        e?.details,
        e?.evaluation,
        e?.userReference
      ]);

  @override
  bool isValidKey(Object? o) => o is TrainingRecord;
}
