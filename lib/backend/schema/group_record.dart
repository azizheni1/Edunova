import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GroupRecord extends FirestoreRecord {
  GroupRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "request_pendling" field.
  List<DocumentReference>? _requestPendling;
  List<DocumentReference> get requestPendling => _requestPendling ?? const [];
  bool hasRequestPendling() => _requestPendling != null;

  // "group_members" field.
  List<DocumentReference>? _groupMembers;
  List<DocumentReference> get groupMembers => _groupMembers ?? const [];
  bool hasGroupMembers() => _groupMembers != null;

  // "group_moderatos" field.
  List<DocumentReference>? _groupModeratos;
  List<DocumentReference> get groupModeratos => _groupModeratos ?? const [];
  bool hasGroupModeratos() => _groupModeratos != null;

  // "group_owned_by" field.
  DocumentReference? _groupOwnedBy;
  DocumentReference? get groupOwnedBy => _groupOwnedBy;
  bool hasGroupOwnedBy() => _groupOwnedBy != null;

  // "imgGroup" field.
  String? _imgGroup;
  String get imgGroup => _imgGroup ?? '';
  bool hasImgGroup() => _imgGroup != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _requestPendling = getDataList(snapshotData['request_pendling']);
    _groupMembers = getDataList(snapshotData['group_members']);
    _groupModeratos = getDataList(snapshotData['group_moderatos']);
    _groupOwnedBy = snapshotData['group_owned_by'] as DocumentReference?;
    _imgGroup = snapshotData['imgGroup'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('group');

  static Stream<GroupRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GroupRecord.fromSnapshot(s));

  static Future<GroupRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GroupRecord.fromSnapshot(s));

  static GroupRecord fromSnapshot(DocumentSnapshot snapshot) => GroupRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GroupRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GroupRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GroupRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GroupRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGroupRecordData({
  String? name,
  String? description,
  DateTime? createdAt,
  DocumentReference? groupOwnedBy,
  String? imgGroup,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'createdAt': createdAt,
      'group_owned_by': groupOwnedBy,
      'imgGroup': imgGroup,
    }.withoutNulls,
  );

  return firestoreData;
}

class GroupRecordDocumentEquality implements Equality<GroupRecord> {
  const GroupRecordDocumentEquality();

  @override
  bool equals(GroupRecord? e1, GroupRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.createdAt == e2?.createdAt &&
        listEquality.equals(e1?.requestPendling, e2?.requestPendling) &&
        listEquality.equals(e1?.groupMembers, e2?.groupMembers) &&
        listEquality.equals(e1?.groupModeratos, e2?.groupModeratos) &&
        e1?.groupOwnedBy == e2?.groupOwnedBy &&
        e1?.imgGroup == e2?.imgGroup;
  }

  @override
  int hash(GroupRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.createdAt,
        e?.requestPendling,
        e?.groupMembers,
        e?.groupModeratos,
        e?.groupOwnedBy,
        e?.imgGroup
      ]);

  @override
  bool isValidKey(Object? o) => o is GroupRecord;
}
