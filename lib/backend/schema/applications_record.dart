import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ApplicationsRecord extends FirestoreRecord {
  ApplicationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "studentName" field.
  String? _studentName;
  String get studentName => _studentName ?? '';
  bool hasStudentName() => _studentName != null;

  // "studentEmail" field.
  String? _studentEmail;
  String get studentEmail => _studentEmail ?? '';
  bool hasStudentEmail() => _studentEmail != null;

  // "studentPhone" field.
  String? _studentPhone;
  String get studentPhone => _studentPhone ?? '';
  bool hasStudentPhone() => _studentPhone != null;

  // "motivationLetter" field.
  String? _motivationLetter;
  String get motivationLetter => _motivationLetter ?? '';
  bool hasMotivationLetter() => _motivationLetter != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "studentLastname" field.
  String? _studentLastname;
  String get studentLastname => _studentLastname ?? '';
  bool hasStudentLastname() => _studentLastname != null;

  // "companyname" field.
  String? _companyname;
  String get companyname => _companyname ?? '';
  bool hasCompanyname() => _companyname != null;

  // "jobtitle" field.
  String? _jobtitle;
  String get jobtitle => _jobtitle ?? '';
  bool hasJobtitle() => _jobtitle != null;

  // "imagePath" field.
  String? _imagePath;
  String get imagePath => _imagePath ?? '';
  bool hasImagePath() => _imagePath != null;

  void _initializeFields() {
    _studentName = snapshotData['studentName'] as String?;
    _studentEmail = snapshotData['studentEmail'] as String?;
    _studentPhone = snapshotData['studentPhone'] as String?;
    _motivationLetter = snapshotData['motivationLetter'] as String?;
    _status = snapshotData['status'] as String?;
    _studentLastname = snapshotData['studentLastname'] as String?;
    _companyname = snapshotData['companyname'] as String?;
    _jobtitle = snapshotData['jobtitle'] as String?;
    _imagePath = snapshotData['imagePath'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Applications');

  static Stream<ApplicationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ApplicationsRecord.fromSnapshot(s));

  static Future<ApplicationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ApplicationsRecord.fromSnapshot(s));

  static ApplicationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ApplicationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ApplicationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ApplicationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ApplicationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ApplicationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createApplicationsRecordData({
  String? studentName,
  String? studentEmail,
  String? studentPhone,
  String? motivationLetter,
  String? status,
  String? studentLastname,
  String? companyname,
  String? jobtitle,
  String? imagePath,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'studentName': studentName,
      'studentEmail': studentEmail,
      'studentPhone': studentPhone,
      'motivationLetter': motivationLetter,
      'status': status,
      'studentLastname': studentLastname,
      'companyname': companyname,
      'jobtitle': jobtitle,
      'imagePath': imagePath,
    }.withoutNulls,
  );

  return firestoreData;
}

class ApplicationsRecordDocumentEquality
    implements Equality<ApplicationsRecord> {
  const ApplicationsRecordDocumentEquality();

  @override
  bool equals(ApplicationsRecord? e1, ApplicationsRecord? e2) {
    return e1?.studentName == e2?.studentName &&
        e1?.studentEmail == e2?.studentEmail &&
        e1?.studentPhone == e2?.studentPhone &&
        e1?.motivationLetter == e2?.motivationLetter &&
        e1?.status == e2?.status &&
        e1?.studentLastname == e2?.studentLastname &&
        e1?.companyname == e2?.companyname &&
        e1?.jobtitle == e2?.jobtitle &&
        e1?.imagePath == e2?.imagePath;
  }

  @override
  int hash(ApplicationsRecord? e) => const ListEquality().hash([
        e?.studentName,
        e?.studentEmail,
        e?.studentPhone,
        e?.motivationLetter,
        e?.status,
        e?.studentLastname,
        e?.companyname,
        e?.jobtitle,
        e?.imagePath
      ]);

  @override
  bool isValidKey(Object? o) => o is ApplicationsRecord;
}
