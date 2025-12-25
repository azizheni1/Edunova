import '/backend/backend.dart';
import '/components/question_row_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'questions_quizz_model.dart';
export 'questions_quizz_model.dart';

class QuestionsQuizzWidget extends StatefulWidget {
  const QuestionsQuizzWidget({
    super.key,
    required this.refQUIZ,
  });

  final DocumentReference? refQUIZ;

  static String routeName = 'QuestionsQuizz';
  static String routePath = '/questionsQuizz';

  @override
  State<QuestionsQuizzWidget> createState() => _QuestionsQuizzWidgetState();
}

class _QuestionsQuizzWidgetState extends State<QuestionsQuizzWidget> {
  late QuestionsQuizzModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => QuestionsQuizzModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<QuestionsRecord>>(
      stream: queryQuestionsRecord(
        queryBuilder: (questionsRecord) => questionsRecord.where(
          'quizzRef',
          isEqualTo: widget.refQUIZ,
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<QuestionsRecord> questionsQuizzQuestionsRecordList =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: responsiveVisibility(
              context: context,
              desktop: false,
            )
                ? AppBar(
                    backgroundColor:
                        FlutterFlowTheme.of(context).primaryBackground,
                    automaticallyImplyLeading: false,
                    leading: FlutterFlowIconButton(
                      borderRadius: 20.0,
                      buttonSize: 40.0,
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        context.pushNamed(
                          EditQuizzWidget.routeName,
                          queryParameters: {
                            'quizREF': serializeParam(
                              widget.refQUIZ,
                              ParamType.DocumentReference,
                            ),
                          }.withoutNulls,
                        );
                      },
                    ),
                    title: Text(
                      'Edit Questions',
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                    ),
                    actions: [],
                    centerTitle: false,
                    elevation: 0.0,
                  )
                : null,
            body: SafeArea(
              top: true,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    StreamBuilder<List<QuestionsRecord>>(
                      stream: queryQuestionsRecord(
                        queryBuilder: (questionsRecord) =>
                            questionsRecord.where(
                          'quizzRef',
                          isEqualTo: widget.refQUIZ,
                        ),
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  FlutterFlowTheme.of(context).primary,
                                ),
                              ),
                            ),
                          );
                        }
                        List<QuestionsRecord> listViewQuestionsRecordList =
                            snapshot.data!;

                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          primary: false,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: listViewQuestionsRecordList.length,
                          separatorBuilder: (_, __) => SizedBox(height: 12.0),
                          itemBuilder: (context, listViewIndex) {
                            final listViewQuestionsRecord =
                                listViewQuestionsRecordList[listViewIndex];
                            return QuestionRowWidget(
                              key: Key(
                                  'Key3xe_${listViewIndex}_of_${listViewQuestionsRecordList.length}'),
                              questionText:
                                  listViewQuestionsRecord.questionText,
                              optionA: listViewQuestionsRecord.optionA,
                              optionB: listViewQuestionsRecord.optionB,
                              optionC: listViewQuestionsRecord.optionC,
                              optionD: listViewQuestionsRecord.optionD,
                              correctAnswer:
                                  listViewQuestionsRecord.correctAnswer,
                              questionDoc: listViewQuestionsRecord,
                            );
                          },
                        );
                      },
                    ),
                  ]
                      .divide(SizedBox(height: 16.0))
                      .addToStart(SizedBox(height: 16.0)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
