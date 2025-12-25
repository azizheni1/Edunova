import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InternershipRecord extends FirestoreRecord {
  InternershipRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "jobTitle" field.
  String? _jobTitle;
  String get jobTitle => _jobTitle ?? '';
  bool hasJobTitle() => _jobTitle != null;

  // "company" field.
  String? _company;
  String get company => _company ?? '';
  bool hasCompany() => _company != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "requirements" field.
  String? _requirements;
  String get requirements => _requirements ?? '';
  bool hasRequirements() => _requirements != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "minSalary" field.
  double? _minSalary;
  double get minSalary => _minSalary ?? 0.0;
  bool hasMinSalary() => _minSalary != null;

  // "maSalary" field.
  double? _maSalary;
  double get maSalary => _maSalary ?? 0.0;
  bool hasMaSalary() => _maSalary != null;

  // "deadline" field.
  String? _deadline;
  String get deadline => _deadline ?? '';
  bool hasDeadline() => _deadline != null;

  // "duration" field.
  String? _duration;
  String get duration => _duration ?? '';
  bool hasDuration() => _duration != null;

  // "imagePath" field.
  String? _imagePath;
  String get imagePath => _imagePath ?? '';
  bool hasImagePath() => _imagePath != null;

  void _initializeFields() {
    _jobTitle = snapshotData['jobTitle'] as String?;
    _company = snapshotData['company'] as String?;
    _category = snapshotData['category'] as String?;
    _description = snapshotData['description'] as String?;
    _requirements = snapshotData['requirements'] as String?;
    _location = snapshotData['location'] as String?;
    _minSalary = castToType<double>(snapshotData['minSalary']);
    _maSalary = castToType<double>(snapshotData['maSalary']);
    _deadline = snapshotData['deadline'] as String?;
    _duration = snapshotData['duration'] as String?;
    _imagePath = snapshotData['imagePath'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Internership');

  static Stream<InternershipRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InternershipRecord.fromSnapshot(s));

  static Future<InternershipRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => InternershipRecord.fromSnapshot(s));

  static InternershipRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InternershipRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InternershipRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InternershipRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InternershipRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InternershipRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInternershipRecordData({
  String? jobTitle,
  String? company,
  String? category,
  String? description,
  String? requirements,
  String? location,
  double? minSalary,
  double? maSalary,
  String? deadline,
  String? duration,
  String? imagePath,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'jobTitle': jobTitle,
      'company': company,
      'category': category,
      'description': description,
      'requirements': requirements,
      'location': location,
      'minSalary': minSalary,
      'maSalary': maSalary,
      'deadline': deadline,
      'duration': duration,
      'imagePath': imagePath,
    }.withoutNulls,
  );

  return firestoreData;
}

class InternershipRecordDocumentEquality
    implements Equality<InternershipRecord> {
  const InternershipRecordDocumentEquality();

  @override
  bool equals(InternershipRecord? e1, InternershipRecord? e2) {
    return e1?.jobTitle == e2?.jobTitle &&
        e1?.company == e2?.company &&
        e1?.category == e2?.category &&
        e1?.description == e2?.description &&
        e1?.requirements == e2?.requirements &&
        e1?.location == e2?.location &&
        e1?.minSalary == e2?.minSalary &&
        e1?.maSalary == e2?.maSalary &&
        e1?.deadline == e2?.deadline &&
        e1?.duration == e2?.duration &&
        e1?.imagePath == e2?.imagePath;
  }

  @override
  int hash(InternershipRecord? e) => const ListEquality().hash([
        e?.jobTitle,
        e?.company,
        e?.category,
        e?.description,
        e?.requirements,
        e?.location,
        e?.minSalary,
        e?.maSalary,
        e?.deadline,
        e?.duration,
        e?.imagePath
      ]);

  @override
  bool isValidKey(Object? o) => o is InternershipRecord;
}
