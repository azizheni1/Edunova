import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CoursesRecord extends FirestoreRecord {
  CoursesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "courseTitle" field.
  String? _courseTitle;
  String get courseTitle => _courseTitle ?? '';
  bool hasCourseTitle() => _courseTitle != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "courseDescription" field.
  String? _courseDescription;
  String get courseDescription => _courseDescription ?? '';
  bool hasCourseDescription() => _courseDescription != null;

  // "instructorName" field.
  String? _instructorName;
  String get instructorName => _instructorName ?? '';
  bool hasInstructorName() => _instructorName != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "duration" field.
  double? _duration;
  double get duration => _duration ?? 0.0;
  bool hasDuration() => _duration != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  void _initializeFields() {
    _courseTitle = snapshotData['courseTitle'] as String?;
    _category = snapshotData['category'] as String?;
    _courseDescription = snapshotData['courseDescription'] as String?;
    _instructorName = snapshotData['instructorName'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _duration = castToType<double>(snapshotData['duration']);
    _image = snapshotData['image'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Courses');

  static Stream<CoursesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CoursesRecord.fromSnapshot(s));

  static Future<CoursesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CoursesRecord.fromSnapshot(s));

  static CoursesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CoursesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CoursesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CoursesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CoursesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CoursesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCoursesRecordData({
  String? courseTitle,
  String? category,
  String? courseDescription,
  String? instructorName,
  double? price,
  double? duration,
  String? image,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'courseTitle': courseTitle,
      'category': category,
      'courseDescription': courseDescription,
      'instructorName': instructorName,
      'price': price,
      'duration': duration,
      'image': image,
    }.withoutNulls,
  );

  return firestoreData;
}

class CoursesRecordDocumentEquality implements Equality<CoursesRecord> {
  const CoursesRecordDocumentEquality();

  @override
  bool equals(CoursesRecord? e1, CoursesRecord? e2) {
    return e1?.courseTitle == e2?.courseTitle &&
        e1?.category == e2?.category &&
        e1?.courseDescription == e2?.courseDescription &&
        e1?.instructorName == e2?.instructorName &&
        e1?.price == e2?.price &&
        e1?.duration == e2?.duration &&
        e1?.image == e2?.image;
  }

  @override
  int hash(CoursesRecord? e) => const ListEquality().hash([
        e?.courseTitle,
        e?.category,
        e?.courseDescription,
        e?.instructorName,
        e?.price,
        e?.duration,
        e?.image
      ]);

  @override
  bool isValidKey(Object? o) => o is CoursesRecord;
}
