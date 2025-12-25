import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class QuestionsRecord extends FirestoreRecord {
  QuestionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "questionText" field.
  String? _questionText;
  String get questionText => _questionText ?? '';
  bool hasQuestionText() => _questionText != null;

  // "correctAnswer" field.
  String? _correctAnswer;
  String get correctAnswer => _correctAnswer ?? '';
  bool hasCorrectAnswer() => _correctAnswer != null;

  // "quizzRef" field.
  DocumentReference? _quizzRef;
  DocumentReference? get quizzRef => _quizzRef;
  bool hasQuizzRef() => _quizzRef != null;

  // "optionA" field.
  String? _optionA;
  String get optionA => _optionA ?? '';
  bool hasOptionA() => _optionA != null;

  // "optionB" field.
  String? _optionB;
  String get optionB => _optionB ?? '';
  bool hasOptionB() => _optionB != null;

  // "optionC" field.
  String? _optionC;
  String get optionC => _optionC ?? '';
  bool hasOptionC() => _optionC != null;

  // "optionD" field.
  String? _optionD;
  String get optionD => _optionD ?? '';
  bool hasOptionD() => _optionD != null;

  void _initializeFields() {
    _questionText = snapshotData['questionText'] as String?;
    _correctAnswer = snapshotData['correctAnswer'] as String?;
    _quizzRef = snapshotData['quizzRef'] as DocumentReference?;
    _optionA = snapshotData['optionA'] as String?;
    _optionB = snapshotData['optionB'] as String?;
    _optionC = snapshotData['optionC'] as String?;
    _optionD = snapshotData['optionD'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Questions');

  static Stream<QuestionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => QuestionsRecord.fromSnapshot(s));

  static Future<QuestionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => QuestionsRecord.fromSnapshot(s));

  static QuestionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      QuestionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static QuestionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      QuestionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'QuestionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is QuestionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createQuestionsRecordData({
  String? questionText,
  String? correctAnswer,
  DocumentReference? quizzRef,
  String? optionA,
  String? optionB,
  String? optionC,
  String? optionD,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'questionText': questionText,
      'correctAnswer': correctAnswer,
      'quizzRef': quizzRef,
      'optionA': optionA,
      'optionB': optionB,
      'optionC': optionC,
      'optionD': optionD,
    }.withoutNulls,
  );

  return firestoreData;
}

class QuestionsRecordDocumentEquality implements Equality<QuestionsRecord> {
  const QuestionsRecordDocumentEquality();

  @override
  bool equals(QuestionsRecord? e1, QuestionsRecord? e2) {
    return e1?.questionText == e2?.questionText &&
        e1?.correctAnswer == e2?.correctAnswer &&
        e1?.quizzRef == e2?.quizzRef &&
        e1?.optionA == e2?.optionA &&
        e1?.optionB == e2?.optionB &&
        e1?.optionC == e2?.optionC &&
        e1?.optionD == e2?.optionD;
  }

  @override
  int hash(QuestionsRecord? e) => const ListEquality().hash([
        e?.questionText,
        e?.correctAnswer,
        e?.quizzRef,
        e?.optionA,
        e?.optionB,
        e?.optionC,
        e?.optionD
      ]);

  @override
  bool isValidKey(Object? o) => o is QuestionsRecord;
}
