import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostRecord extends FirestoreRecord {
  PostRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "isPublic" field.
  bool? _isPublic;
  bool get isPublic => _isPublic ?? false;
  bool hasIsPublic() => _isPublic != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "groupId" field.
  DocumentReference? _groupId;
  DocumentReference? get groupId => _groupId;
  bool hasGroupId() => _groupId != null;

  // "authorId" field.
  DocumentReference? _authorId;
  DocumentReference? get authorId => _authorId;
  bool hasAuthorId() => _authorId != null;

  // "likes" field.
  List<DocumentReference>? _likes;
  List<DocumentReference> get likes => _likes ?? const [];
  bool hasLikes() => _likes != null;

  // "commentsRef" field.
  List<DocumentReference>? _commentsRef;
  List<DocumentReference> get commentsRef => _commentsRef ?? const [];
  bool hasCommentsRef() => _commentsRef != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  void _initializeFields() {
    _content = snapshotData['content'] as String?;
    _isPublic = snapshotData['isPublic'] as bool?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _groupId = snapshotData['groupId'] as DocumentReference?;
    _authorId = snapshotData['authorId'] as DocumentReference?;
    _likes = getDataList(snapshotData['likes']);
    _commentsRef = getDataList(snapshotData['commentsRef']);
    _image = snapshotData['image'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('post');

  static Stream<PostRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PostRecord.fromSnapshot(s));

  static Future<PostRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PostRecord.fromSnapshot(s));

  static PostRecord fromSnapshot(DocumentSnapshot snapshot) => PostRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PostRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PostRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PostRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PostRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPostRecordData({
  String? content,
  bool? isPublic,
  DateTime? createdAt,
  DocumentReference? groupId,
  DocumentReference? authorId,
  String? image,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'content': content,
      'isPublic': isPublic,
      'createdAt': createdAt,
      'groupId': groupId,
      'authorId': authorId,
      'image': image,
    }.withoutNulls,
  );

  return firestoreData;
}

class PostRecordDocumentEquality implements Equality<PostRecord> {
  const PostRecordDocumentEquality();

  @override
  bool equals(PostRecord? e1, PostRecord? e2) {
    const listEquality = ListEquality();
    return e1?.content == e2?.content &&
        e1?.isPublic == e2?.isPublic &&
        e1?.createdAt == e2?.createdAt &&
        e1?.groupId == e2?.groupId &&
        e1?.authorId == e2?.authorId &&
        listEquality.equals(e1?.likes, e2?.likes) &&
        listEquality.equals(e1?.commentsRef, e2?.commentsRef) &&
        e1?.image == e2?.image;
  }

  @override
  int hash(PostRecord? e) => const ListEquality().hash([
        e?.content,
        e?.isPublic,
        e?.createdAt,
        e?.groupId,
        e?.authorId,
        e?.likes,
        e?.commentsRef,
        e?.image
      ]);

  @override
  bool isValidKey(Object? o) => o is PostRecord;
}
