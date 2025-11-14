import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'a_i_page_message_model.dart';
export 'a_i_page_message_model.dart';

class AIPageMessageWidget extends StatefulWidget {
  const AIPageMessageWidget({
    super.key,
    String? forwardChat,
  }) : this.forwardChat = forwardChat ?? 'null';

  final String forwardChat;

  static String routeName = 'AIPageMessage';
  static String routePath = '/aIPageMessage';

  @override
  State<AIPageMessageWidget> createState() => _AIPageMessageWidgetState();
}

class _AIPageMessageWidgetState extends State<AIPageMessageWidget> {
  late AIPageMessageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AIPageMessageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.collectionUser = await actions.getUserInfo(
        currentUserReference,
        'User',
      );
      _model.collectionHealth = await actions.getUserInfo(
        currentUserReference,
        'health',
      );
      _model.collectionContact = await actions.getUserInfo(
        currentUserReference,
        'emergencyno',
      );
      if (widget.forwardChat != 'null') {
        _model.addToChatHistory(<String, dynamic>{
          'parts': <String, dynamic>{
            'text': widget.forwardChat,
          },
          'role': 'user',
        });
        safeSetState(() {});
        _model.isLoading = false;
        safeSetState(() {});
        _model.chatForward = await AIdmateCall.call(
          chatHistoryJson: _model.chatHistory,
        );

        _model.isLoading = true;
        safeSetState(() {});
        if ((_model.chatForward?.succeeded ?? true)) {
          _model.addToChatHistory(<String, dynamic>{
            'parts': <String, dynamic>{
              'text': AIdmateCall.aIresponse(
                (_model.chatForward?.jsonBody ?? ''),
              ),
            },
            'role': AIdmateCall.aIrole(
              (_model.chatForward?.jsonBody ?? ''),
            ),
          });
          safeSetState(() {});
        }
      } else {
        _model.addToChatHistory(<String, dynamic>{
          'parts': <String, dynamic>{
            'text':
                '👋 Hi there!  How can I assist you with your health concerns today? 😊',
          },
          'role': 'model',
        });
        safeSetState(() {});
      }
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }

    _model.usMessageTextController ??= TextEditingController();
    _model.usMessageFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(70.0),
          child: AppBar(
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FlutterFlowIconButton(
                  borderRadius: 30.0,
                  fillColor: Color(0x4EE0E3E7),
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.black,
                    size: 20.0,
                  ),
                  onPressed: () async {
                    context.pushNamed(
                      AIPageWidget.routeName,
                      extra: <String, dynamic>{
                        kTransitionInfoKey: TransitionInfo(
                          hasTransition: true,
                          transitionType: PageTransitionType.fade,
                          duration: Duration(milliseconds: 300),
                        ),
                      },
                    );
                  },
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Text(
                    'AI Chat',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          font: GoogleFonts.poppins(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                          color: Colors.black,
                          fontSize: 17.0,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                  ),
                ),
                FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 50.0,
                  fillColor: Color(0x4EE0E3E7),
                  icon: Icon(
                    Icons.map_outlined,
                    color: Colors.black,
                    size: 20.0,
                  ),
                  showLoadingIndicator: true,
                  onPressed: () async {
                    currentUserLocationValue = await getCurrentUserLocation(
                        defaultLocation: LatLng(0.0, 0.0));
                    _model.currentLocation = currentUserLocationValue;
                    safeSetState(() {});
                  },
                ),
              ],
            ),
            actions: [],
            centerTitle: true,
            toolbarHeight: 70.0,
            elevation: 0.0,
          ),
        ),
        body: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Color(0x00FFFFFF),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                        ),
                        child: ListView(
                          padding: EdgeInsets.fromLTRB(
                            0,
                            0,
                            0,
                            14.0,
                          ),
                          reverse: true,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          children: [
                            if (!_model.isLoading!)
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: Lottie.asset(
                                      'assets/jsons/aGmfuzSsUn.json',
                                      width: 70.0,
                                      height: 70.0,
                                      fit: BoxFit.fill,
                                      animate: true,
                                    ),
                                  ),
                                ],
                              ),
                            Builder(
                              builder: (context) {
                                final chatList = _model.chatHistory.toList();

                                return Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: List.generate(chatList.length,
                                      (chatListIndex) {
                                    final chatListItem =
                                        chatList[chatListIndex];
                                    return Builder(
                                      builder: (context) {
                                        if (functions.checkRole(getJsonField(
                                              chatListItem,
                                              r'''$.role''',
                                            ).toString()) ??
                                            false) {
                                          return Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Builder(
                                              builder: (context) {
                                                if (!functions.conditionChat(
                                                    getJsonField(
                                                      chatListItem,
                                                      r'''$.parts.text''',
                                                    ).toString(),
                                                    'NEARBYHOSPITAL')!) {
                                                  return Builder(
                                                    builder: (context) {
                                                      if (!functions.conditionChat(
                                                          getJsonField(
                                                            chatListItem,
                                                            r'''$.parts.text''',
                                                          ).toString(),
                                                          'CURRENTLOCATION')!) {
                                                        return Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      40.0,
                                                                      0.0),
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                              ),
                                                            ),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SingleChildScrollView(
                                                                  scrollDirection:
                                                                      Axis.horizontal,
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Container(
                                                                        width:
                                                                            40.0,
                                                                        height:
                                                                            40.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          borderRadius:
                                                                              BorderRadius.circular(100.0),
                                                                        ),
                                                                        child:
                                                                            Align(
                                                                          alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                EdgeInsets.all(8.0),
                                                                            child:
                                                                                FaIcon(
                                                                              FontAwesomeIcons.robot,
                                                                              color: Color(0xFFDE0808),
                                                                              size: 18.0,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            'AidMate',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Colors.black,
                                                                                  fontSize: 14.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          Text(
                                                                            dateTimeFormat(
                                                                              "relative",
                                                                              getCurrentTimestamp,
                                                                              locale: FFLocalizations.of(context).languageCode,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            12.0)),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                        .transparent,
                                                                  ),
                                                                  child:
                                                                      Container(
                                                                    child:
                                                                        MarkdownBody(
                                                                      data:
                                                                          getJsonField(
                                                                        chatListItem,
                                                                        r'''$.parts.text''',
                                                                      ).toString(),
                                                                      selectable:
                                                                          false,
                                                                      onTapLink: (_,
                                                                              url,
                                                                              __) =>
                                                                          launchURL(
                                                                              url!),
                                                                    ),
                                                                  ),
                                                                ),
                                                                if (chatListIndex !=
                                                                    0)
                                                                  SingleChildScrollView(
                                                                    scrollDirection:
                                                                        Axis.horizontal,
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .end,
                                                                      children:
                                                                          [
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            await actions.textTospeech(
                                                                              getJsonField(
                                                                                chatListItem,
                                                                                r'''$.parts.text''',
                                                                              ).toString(),
                                                                            );
                                                                          },
                                                                          child:
                                                                              Icon(
                                                                            Icons.volume_up_outlined,
                                                                            color:
                                                                                Color(0xFFA1A0A3),
                                                                            size:
                                                                                20.0,
                                                                          ),
                                                                        ),
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            await Clipboard.setData(ClipboardData(
                                                                                text: getJsonField(
                                                                              chatListItem,
                                                                              r'''$.parts.text''',
                                                                            ).toString()));
                                                                          },
                                                                          child:
                                                                              Icon(
                                                                            Icons.copy_all,
                                                                            color:
                                                                                Color(0xFFA1A0A3),
                                                                            size:
                                                                                20.0,
                                                                          ),
                                                                        ),
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            _model.chatHistory =
                                                                                functions.restartChat(chatListIndex, _model.chatHistory.toList())!.toList().cast<dynamic>();
                                                                            safeSetState(() {});
                                                                            _model.isLoading =
                                                                                false;
                                                                            safeSetState(() {});
                                                                            _model.reStart =
                                                                                await AIdmateCall.call(
                                                                              chatHistoryJson: _model.chatHistory,
                                                                            );

                                                                            if ((_model.reStart?.succeeded ??
                                                                                true)) {
                                                                              _model.addToChatHistory(<String, dynamic>{
                                                                                'parts': <String, dynamic>{
                                                                                  'text': AIdmateCall.aIresponse(
                                                                                    (_model.reStart?.jsonBody ?? ''),
                                                                                  ),
                                                                                },
                                                                                'role': AIdmateCall.aIrole(
                                                                                  (_model.reStart?.jsonBody ?? ''),
                                                                                ),
                                                                              });
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.addToChatHistory(<String, dynamic>{
                                                                                'parts': <String, dynamic>{
                                                                                  'text': 'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                                                                },
                                                                                'role': AIdmateCall.aIrole(
                                                                                  (_model.chatStored?.jsonBody ?? ''),
                                                                                ),
                                                                              });
                                                                              safeSetState(() {});
                                                                            }

                                                                            _model.isLoading =
                                                                                true;
                                                                            safeSetState(() {});

                                                                            safeSetState(() {});
                                                                          },
                                                                          child:
                                                                              Icon(
                                                                            Icons.replay_outlined,
                                                                            color:
                                                                                Color(0xFFA1A0A3),
                                                                            size:
                                                                                20.0,
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 14.0)),
                                                                    ),
                                                                  ),
                                                              ].divide(SizedBox(
                                                                  height:
                                                                      14.0)),
                                                            ),
                                                          ),
                                                        );
                                                      } else {
                                                        return Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      40.0,
                                                                      0.0),
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                              ),
                                                            ),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SingleChildScrollView(
                                                                  scrollDirection:
                                                                      Axis.horizontal,
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Container(
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          borderRadius:
                                                                              BorderRadius.circular(100.0),
                                                                        ),
                                                                        child:
                                                                            Align(
                                                                          alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                EdgeInsets.all(8.0),
                                                                            child:
                                                                                FaIcon(
                                                                              FontAwesomeIcons.robot,
                                                                              color: Color(0xFFDE0808),
                                                                              size: 18.0,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            'AidMate',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Colors.black,
                                                                                  fontSize: 14.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          Text(
                                                                            dateTimeFormat(
                                                                              "relative",
                                                                              getCurrentTimestamp,
                                                                              locale: FFLocalizations.of(context).languageCode,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            12.0)),
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    context
                                                                        .pushNamed(
                                                                      MapPageWidget
                                                                          .routeName,
                                                                      extra: <String,
                                                                          dynamic>{
                                                                        kTransitionInfoKey:
                                                                            TransitionInfo(
                                                                          hasTransition:
                                                                              true,
                                                                          transitionType:
                                                                              PageTransitionType.fade,
                                                                          duration:
                                                                              Duration(milliseconds: 300),
                                                                        ),
                                                                      },
                                                                    );
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Color(
                                                                          0x3EDDE1E3),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10.0),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children:
                                                                            [
                                                                          Align(
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, -1.0),
                                                                            child:
                                                                                Container(
                                                                              width: 40.0,
                                                                              height: 40.0,
                                                                              decoration: BoxDecoration(
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                borderRadius: BorderRadius.circular(24.0),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: EdgeInsets.all(3.0),
                                                                                child: AuthUserStreamWidget(
                                                                                  builder: (context) => Container(
                                                                                    width: 40.0,
                                                                                    height: 40.0,
                                                                                    clipBehavior: Clip.antiAlias,
                                                                                    decoration: BoxDecoration(
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                    child: Image.network(
                                                                                      valueOrDefault<String>(
                                                                                        currentUserPhoto,
                                                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/aidmate-7w66o6/assets/cy57bucu7f5r/logo.png',
                                                                                      ),
                                                                                      fit: BoxFit.cover,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Column(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Text(
                                                                                  'Your Current Address',
                                                                                  style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                        font: GoogleFonts.poppins(
                                                                                          fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                                Text(
                                                                                  valueOrDefault<String>(
                                                                                    functions.hospitalSinglechat(
                                                                                        getJsonField(
                                                                                          chatListItem,
                                                                                          r'''$.parts.text''',
                                                                                        ).toString(),
                                                                                        _model.chatHistoryMap.toList()),
                                                                                    'NA',
                                                                                  ),
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.poppins(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        color: Colors.black,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 14.0)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        context
                                                                            .pushNamed(
                                                                          MapPageWidget
                                                                              .routeName,
                                                                          extra: <String,
                                                                              dynamic>{
                                                                            kTransitionInfoKey:
                                                                                TransitionInfo(
                                                                              hasTransition: true,
                                                                              transitionType: PageTransitionType.fade,
                                                                              duration: Duration(milliseconds: 300),
                                                                            ),
                                                                          },
                                                                        );
                                                                      },
                                                                      child:
                                                                          Text(
                                                                        'View on map',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Icon(
                                                                      Icons
                                                                          .arrow_forward_ios,
                                                                      color: Color(
                                                                          0xFFA1A0A3),
                                                                      size:
                                                                          18.0,
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          12.0)),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  height:
                                                                      14.0)),
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  );
                                                } else {
                                                  return Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                40.0, 0.0),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  0.0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  0.0),
                                                          topLeft:
                                                              Radius.circular(
                                                                  0.0),
                                                          topRight:
                                                              Radius.circular(
                                                                  0.0),
                                                        ),
                                                      ),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            100.0),
                                                                  ),
                                                                  child: Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              8.0),
                                                                      child:
                                                                          FaIcon(
                                                                        FontAwesomeIcons
                                                                            .robot,
                                                                        color: Color(
                                                                            0xFFDE0808),
                                                                        size:
                                                                            18.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      'AidMate',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                Colors.black,
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      dateTimeFormat(
                                                                        "relative",
                                                                        getCurrentTimestamp,
                                                                        locale:
                                                                            FFLocalizations.of(context).languageCode,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 12.0)),
                                                            ),
                                                          ),
                                                          Text(
                                                            'Here is the list of nearby hospitals 🏥 based on your current location 📍.',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .black,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          Builder(
                                                            builder: (context) {
                                                              final hospitalList = functions
                                                                      .hospitalListchat(
                                                                          getJsonField(
                                                                            chatListItem,
                                                                            r'''$.parts.text''',
                                                                          ).toString(),
                                                                          _model.chatHistoryMap.toList())
                                                                      ?.where((e) => functions.mapRate(getJsonField(
                                                                            e,
                                                                            r'''$.user_ratings_total''',
                                                                          ))!)
                                                                      .toList()
                                                                      .sortedList(
                                                                          keyOf: (e) => functions.mapDistance(
                                                                              _model.currentLocation,
                                                                              getJsonField(
                                                                                e,
                                                                                r'''$.geometry.location.lat''',
                                                                              ),
                                                                              getJsonField(
                                                                                e,
                                                                                r'''$.geometry.location.lng''',
                                                                              ))!,
                                                                          desc: false)
                                                                      .toList() ??
                                                                  [];

                                                              return ListView
                                                                  .separated(
                                                                padding:
                                                                    EdgeInsets
                                                                        .zero,
                                                                primary: false,
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.vertical,
                                                                itemCount:
                                                                    hospitalList
                                                                        .length,
                                                                separatorBuilder: (_,
                                                                        __) =>
                                                                    SizedBox(
                                                                        height:
                                                                            14.0),
                                                                itemBuilder:
                                                                    (context,
                                                                        hospitalListIndex) {
                                                                  final hospitalListItem =
                                                                      hospitalList[
                                                                          hospitalListIndex];
                                                                  return InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      context
                                                                          .pushNamed(
                                                                        MapPageWidget
                                                                            .routeName,
                                                                        queryParameters:
                                                                            {
                                                                          'placeID':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              hospitalListItem,
                                                                              r'''$.place_id''',
                                                                            ).toString(),
                                                                            ParamType.String,
                                                                          ),
                                                                          'lat':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              hospitalListItem,
                                                                              r'''$.geometry.location.lat''',
                                                                            ),
                                                                            ParamType.double,
                                                                          ),
                                                                          'lng':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              hospitalListItem,
                                                                              r'''$.geometry.location.lng''',
                                                                            ),
                                                                            ParamType.double,
                                                                          ),
                                                                        }.withoutNulls,
                                                                        extra: <String,
                                                                            dynamic>{
                                                                          kTransitionInfoKey:
                                                                              TransitionInfo(
                                                                            hasTransition:
                                                                                true,
                                                                            transitionType:
                                                                                PageTransitionType.fade,
                                                                            duration:
                                                                                Duration(milliseconds: 300),
                                                                          ),
                                                                        },
                                                                      );
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0x3EDDE1E3),
                                                                        borderRadius:
                                                                            BorderRadius.circular(10.0),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            EdgeInsets.all(12.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children:
                                                                              [
                                                                            Container(
                                                                              width: 50.0,
                                                                              height: 50.0,
                                                                              decoration: BoxDecoration(
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                borderRadius: BorderRadius.circular(8.0),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: EdgeInsets.all(3.0),
                                                                                child: ClipRRect(
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                  child: Image.network(
                                                                                    valueOrDefault<String>(
                                                                                      functions.pictureLink(
                                                                                          getJsonField(
                                                                                            hospitalListItem,
                                                                                            r'''$.photos[0].photo_reference''',
                                                                                          ).toString(),
                                                                                          FFAppState().APIKeyMap,
                                                                                          200),
                                                                                      'https://static.vecteezy.com/system/resources/previews/000/580/411/original/hospital-logo-and-symbols-template-icons-vector.jpg',
                                                                                    ),
                                                                                    width: 200.0,
                                                                                    height: 200.0,
                                                                                    fit: BoxFit.cover,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Align(
                                                                                alignment: AlignmentDirectional(1.0, 0.0),
                                                                                child: Column(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    Text(
                                                                                      getJsonField(
                                                                                        hospitalListItem,
                                                                                        r'''$.name''',
                                                                                      ).toString(),
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            font: GoogleFonts.poppins(
                                                                                              fontWeight: FontWeight.normal,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                            color: Colors.black,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.normal,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                    RatingBarIndicator(
                                                                                      itemBuilder: (context, index) => Icon(
                                                                                        Icons.star_rounded,
                                                                                        color: Color(0xFFD8E431),
                                                                                      ),
                                                                                      direction: Axis.horizontal,
                                                                                      rating: valueOrDefault<double>(
                                                                                        functions.rateDouble(getJsonField(
                                                                                          hospitalListItem,
                                                                                          r'''$.rating''',
                                                                                        ).toString()),
                                                                                        0.1,
                                                                                      ),
                                                                                      unratedColor: Color(0x5CD8E431),
                                                                                      itemCount: 5,
                                                                                      itemSize: 14.0,
                                                                                    ),
                                                                                    Padding(
                                                                                      padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                                                                                      child: Row(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                                                        children: [
                                                                                          Column(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              Text(
                                                                                                'Distance',
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.normal,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      color: Color(0xFFA1A0A3),
                                                                                                      fontSize: 12.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.normal,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                              Text(
                                                                                                valueOrDefault<String>(
                                                                                                  functions.distanceType(functions.mapDistance(
                                                                                                      _model.currentLocation,
                                                                                                      getJsonField(
                                                                                                        hospitalListItem,
                                                                                                        r'''$.geometry.location.lat''',
                                                                                                      ),
                                                                                                      getJsonField(
                                                                                                        hospitalListItem,
                                                                                                        r'''$.geometry.location.lng''',
                                                                                                      ))),
                                                                                                  '0m',
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w500,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      color: Color(0xFFDE0808),
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                          SizedBox(
                                                                                            height: 30.0,
                                                                                            child: VerticalDivider(
                                                                                              thickness: 0.7,
                                                                                              color: Color(0xFFA1A0A3),
                                                                                            ),
                                                                                          ),
                                                                                          Align(
                                                                                            alignment: AlignmentDirectional(1.0, 0.0),
                                                                                            child: Row(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              children: [
                                                                                                Container(
                                                                                                  decoration: BoxDecoration(
                                                                                                    color: Color(0xFFFFEAEA),
                                                                                                    borderRadius: BorderRadius.circular(50.0),
                                                                                                  ),
                                                                                                  child: Align(
                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                    child: Padding(
                                                                                                      padding: EdgeInsets.all(10.0),
                                                                                                      child: Icon(
                                                                                                        Icons.phone,
                                                                                                        color: Color(0xFFDE0808),
                                                                                                        size: 15.0,
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                                Container(
                                                                                                  decoration: BoxDecoration(
                                                                                                    color: Color(0xFFFFEAEA),
                                                                                                    borderRadius: BorderRadius.circular(50.0),
                                                                                                  ),
                                                                                                  child: Align(
                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                    child: Padding(
                                                                                                      padding: EdgeInsets.all(10.0),
                                                                                                      child: Icon(
                                                                                                        Icons.location_on_outlined,
                                                                                                        color: Color(0xFFDE0808),
                                                                                                        size: 15.0,
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              ].divide(SizedBox(width: 12.0)),
                                                                                            ),
                                                                                          ),
                                                                                        ].divide(SizedBox(width: 14.0)),
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ].divide(SizedBox(width: 14.0)),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              );
                                                            },
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  context
                                                                      .pushNamed(
                                                                    MapPageWidget
                                                                        .routeName,
                                                                    extra: <String,
                                                                        dynamic>{
                                                                      kTransitionInfoKey:
                                                                          TransitionInfo(
                                                                        hasTransition:
                                                                            true,
                                                                        transitionType:
                                                                            PageTransitionType.fade,
                                                                        duration:
                                                                            Duration(milliseconds: 300),
                                                                      ),
                                                                    },
                                                                  );
                                                                },
                                                                child: Text(
                                                                  'View on map',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                              Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: Color(
                                                                    0xFFA1A0A3),
                                                                size: 18.0,
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 12.0)),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 14.0)),
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          );
                                        } else {
                                          return Align(
                                            alignment:
                                                AlignmentDirectional(1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      40.0, 0.0, 0.0, 0.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFE5E9EB),
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(10.0),
                                                    bottomRight:
                                                        Radius.circular(10.0),
                                                    topLeft:
                                                        Radius.circular(10.0),
                                                    topRight:
                                                        Radius.circular(0.0),
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          14.0, 8.0, 14.0, 8.0),
                                                  child: Text(
                                                    getJsonField(
                                                      chatListItem,
                                                      r'''$.parts.text''',
                                                    ).toString(),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: Colors.black,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                    );
                                  }).divide(SizedBox(height: 30.0)),
                                );
                              },
                            ),
                          ].divide(SizedBox(height: 14.0)),
                        ),
                      ),
                      if ((widget.forwardChat == 'null') &&
                          (_model.chatHistory.elementAtOrNull(1) == null) &&
                          !(isWeb
                              ? MediaQuery.viewInsetsOf(context).bottom > 0
                              : _isKeyboardVisible))
                        Align(
                          alignment: AlignmentDirectional(0.0, -1.0),
                          child: Lottie.asset(
                            'assets/jsons/VjfYjexnOy.json',
                            width: 500.0,
                            height: 350.0,
                            fit: BoxFit.contain,
                            animate: true,
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                    child: Builder(
                      builder: (context) {
                        final storeChat = FFAppState().Chat.toList();

                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(storeChat.length,
                                (storeChatIndex) {
                              final storeChatItem = storeChat[storeChatIndex];
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  _model.addToChatHistory(<String, dynamic>{
                                    'parts': <String, dynamic>{
                                      'text': getJsonField(
                                        storeChatItem,
                                        r'''$.message''',
                                      ),
                                    },
                                    'role': 'user',
                                  });
                                  safeSetState(() {});
                                  _model.isLoading = false;
                                  safeSetState(() {});
                                  _model.chatStored = await AIdmateCall.call(
                                    chatHistoryJson: _model.chatHistory,
                                    aboutUserinfo: _model.collectionUser,
                                    aboutUserHealth: _model.collectionHealth,
                                    aboutUserContact: _model.collectionContact,
                                  );

                                  if ((_model.chatStored?.succeeded ?? true)) {
                                    if (functions.conditionChat(
                                        AIdmateCall.aIresponse(
                                          (_model.chatStored?.jsonBody ?? ''),
                                        ),
                                        'NEARBYHOSPITAL')!) {
                                      _model.resultMapstored =
                                          await AIdmateMAPCall.call(
                                        latlng: functions.latlngString(
                                            _model.currentLocation),
                                      );

                                      if (AIdmateMAPCall.status(
                                            (_model.resultMapstored?.jsonBody ??
                                                ''),
                                          ) ==
                                          'OK') {
                                        _model.addToChatHistoryMap(<String,
                                            dynamic>{
                                          'NEARBYHOSPITAL${dateTimeFormat(
                                            "jms",
                                            getCurrentTimestamp,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          )}': getJsonField(
                                            (_model.resultMapstored?.jsonBody ??
                                                ''),
                                            r'''$.results''',
                                          ),
                                        });
                                        safeSetState(() {});
                                        _model
                                            .addToChatHistory(<String, dynamic>{
                                          'parts': <String, dynamic>{
                                            'text':
                                                'NEARBYHOSPITAL${dateTimeFormat(
                                              "jms",
                                              getCurrentTimestamp,
                                              locale:
                                                  FFLocalizations.of(context)
                                                      .languageCode,
                                            )}',
                                          },
                                          'role': AIdmateCall.aIrole(
                                            (_model.chatStored?.jsonBody ?? ''),
                                          ),
                                        });
                                        safeSetState(() {});
                                      } else {
                                        _model
                                            .addToChatHistory(<String, dynamic>{
                                          'parts': <String, dynamic>{
                                            'text':
                                                'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                          },
                                          'role': 'model',
                                        });
                                        safeSetState(() {});
                                      }
                                    } else {
                                      if (functions.conditionChat(
                                          AIdmateCall.aIresponse(
                                            (_model.chatStored?.jsonBody ?? ''),
                                          ),
                                          'CURRENTLOCATION')!) {
                                        _model.currentLocstored =
                                            await AIdmateCurrentlocationMAPCall
                                                .call(
                                          latlng: functions.latlngString(
                                              _model.currentLocation),
                                        );

                                        if (AIdmateCurrentlocationMAPCall
                                                .status(
                                              (_model.currentLocstored
                                                      ?.jsonBody ??
                                                  ''),
                                            ) ==
                                            'OK') {
                                          _model.addToChatHistoryMap(<String,
                                              dynamic>{
                                            'CURRENTLOCATION${dateTimeFormat(
                                              "jms",
                                              getCurrentTimestamp,
                                              locale:
                                                  FFLocalizations.of(context)
                                                      .languageCode,
                                            )}': AIdmateCurrentlocationMAPCall
                                                .currentNamecode(
                                              (_model.currentLocstored
                                                      ?.jsonBody ??
                                                  ''),
                                            ),
                                          });
                                          safeSetState(() {});
                                          _model.addToChatHistory(<String,
                                              dynamic>{
                                            'parts': <String, dynamic>{
                                              'text':
                                                  'CURRENTLOCATION${dateTimeFormat(
                                                "jms",
                                                getCurrentTimestamp,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )}',
                                            },
                                            'role': AIdmateCall.aIrole(
                                              (_model.chatStored?.jsonBody ??
                                                  ''),
                                            ),
                                          });
                                          safeSetState(() {});
                                        } else {
                                          _model.addToChatHistory(<String,
                                              dynamic>{
                                            'parts': <String, dynamic>{
                                              'text':
                                                  'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                            },
                                            'role': 'model',
                                          });
                                          safeSetState(() {});
                                        }
                                      } else {
                                        _model
                                            .addToChatHistory(<String, dynamic>{
                                          'parts': <String, dynamic>{
                                            'text': AIdmateCall.aIresponse(
                                              (_model.chatStored?.jsonBody ??
                                                  ''),
                                            ),
                                          },
                                          'role': AIdmateCall.aIrole(
                                            (_model.chatStored?.jsonBody ?? ''),
                                          ),
                                        });
                                        safeSetState(() {});
                                      }
                                    }
                                  } else {
                                    _model.addToChatHistory(<String, dynamic>{
                                      'parts': <String, dynamic>{
                                        'text':
                                            'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                      },
                                      'role': 'model',
                                    });
                                    safeSetState(() {});
                                  }

                                  _model.isLoading = true;
                                  safeSetState(() {});

                                  safeSetState(() {});
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    borderRadius: BorderRadius.circular(22.0),
                                    border: Border.all(
                                      color: Colors.transparent,
                                      width: 0.7,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        14.0, 8.0, 14.0, 8.0),
                                    child: Text(
                                      getJsonField(
                                        storeChatItem,
                                        r'''$.title''',
                                      ).toString(),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Colors.black,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              );
                            }).divide(SizedBox(width: 14.0)),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Form(
                      key: _model.formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              width: double.infinity,
                              child: TextFormField(
                                controller: _model.usMessageTextController,
                                focusNode: _model.usMessageFocusNode,
                                autofocus: false,
                                autofillHints: [AutofillHints.email],
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Message',
                                  labelStyle: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF57636C),
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0xFFF1F4F8),
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0xFFE0E3E7),
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0xFFE0E3E7),
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  filled: true,
                                  fillColor: Color(0xFFF1F4F8),
                                  prefixIcon: Icon(
                                    Icons.auto_awesome,
                                    color: FlutterFlowTheme.of(context).error,
                                    size: 15.0,
                                  ),
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF57636C),
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                                validator: _model
                                    .usMessageTextControllerValidator
                                    .asValidator(context),
                              ),
                            ),
                          ),
                          FlutterFlowIconButton(
                            borderRadius: 10.0,
                            buttonSize: 55.0,
                            fillColor: Color(0xFFDE0808),
                            icon: Icon(
                              Icons.near_me_outlined,
                              color: FlutterFlowTheme.of(context).info,
                              size: 24.0,
                            ),
                            showLoadingIndicator: true,
                            onPressed: () async {
                              if (_model.formKey.currentState == null ||
                                  !_model.formKey.currentState!.validate()) {
                                return;
                              }
                              _model.addToChatHistory(<String, dynamic>{
                                'parts': <String, dynamic>{
                                  'text': _model.usMessageTextController.text,
                                },
                                'role': 'user',
                              });
                              safeSetState(() {});
                              safeSetState(() {
                                _model.usMessageTextController?.clear();
                              });
                              _model.isLoading = false;
                              safeSetState(() {});
                              _model.mainChat = await AIdmateCall.call(
                                chatHistoryJson: _model.chatHistory,
                                aboutUserinfo: _model.collectionUser,
                                aboutUserHealth: _model.collectionHealth,
                                aboutUserContact: _model.collectionContact,
                              );

                              if ((_model.mainChat?.succeeded ?? true)) {
                                if (functions.conditionChat(
                                    AIdmateCall.aIresponse(
                                      (_model.mainChat?.jsonBody ?? ''),
                                    ),
                                    'NEARBYHOSPITAL')!) {
                                  _model.resultMapmain =
                                      await AIdmateMAPCall.call(
                                    latlng: functions
                                        .latlngString(_model.currentLocation),
                                  );

                                  if (AIdmateMAPCall.status(
                                        (_model.resultMapmain?.jsonBody ?? ''),
                                      ) ==
                                      'OK') {
                                    _model
                                        .addToChatHistoryMap(<String, dynamic>{
                                      'NEARBYHOSPITAL${dateTimeFormat(
                                        "jms",
                                        getCurrentTimestamp,
                                        locale: FFLocalizations.of(context)
                                            .languageCode,
                                      )}': getJsonField(
                                        (_model.resultMapmain?.jsonBody ?? ''),
                                        r'''$.results''',
                                      ),
                                    });
                                    safeSetState(() {});
                                    _model.addToChatHistory(<String, dynamic>{
                                      'parts': <String, dynamic>{
                                        'text': 'NEARBYHOSPITAL${dateTimeFormat(
                                          "jms",
                                          getCurrentTimestamp,
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        )}',
                                      },
                                      'role': AIdmateCall.aIrole(
                                        (_model.mainChat?.jsonBody ?? ''),
                                      ),
                                    });
                                    safeSetState(() {});
                                  } else {
                                    _model.addToChatHistory(<String, dynamic>{
                                      'parts': <String, dynamic>{
                                        'text':
                                            'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                      },
                                      'role': 'model',
                                    });
                                    safeSetState(() {});
                                  }
                                } else {
                                  if (functions.conditionChat(
                                      AIdmateCall.aIresponse(
                                        (_model.mainChat?.jsonBody ?? ''),
                                      ),
                                      'CURRENTLOCATION')!) {
                                    _model.currentLomain =
                                        await AIdmateCurrentlocationMAPCall
                                            .call(
                                      latlng: functions
                                          .latlngString(_model.currentLocation),
                                    );

                                    if (AIdmateCurrentlocationMAPCall.status(
                                          (_model.currentLomain?.jsonBody ??
                                              ''),
                                        ) ==
                                        'OK') {
                                      _model.addToChatHistoryMap(<String,
                                          dynamic>{
                                        'CURRENTLOCATION${dateTimeFormat(
                                          "jms",
                                          getCurrentTimestamp,
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        )}': AIdmateCurrentlocationMAPCall
                                            .currentNamecode(
                                          (_model.currentLomain?.jsonBody ??
                                              ''),
                                        ),
                                      });
                                      safeSetState(() {});
                                      _model.addToChatHistory(<String, dynamic>{
                                        'parts': <String, dynamic>{
                                          'text':
                                              'CURRENTLOCATION${dateTimeFormat(
                                            "jms",
                                            getCurrentTimestamp,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          )}',
                                        },
                                        'role': AIdmateCall.aIrole(
                                          (_model.mainChat?.jsonBody ?? ''),
                                        ),
                                      });
                                      safeSetState(() {});
                                    } else {
                                      _model.addToChatHistory(<String, dynamic>{
                                        'parts': <String, dynamic>{
                                          'text':
                                              'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                        },
                                        'role': 'model',
                                      });
                                      safeSetState(() {});
                                    }
                                  } else {
                                    if (functions.conditionChat(
                                        AIdmateCall.aIresponse(
                                          (_model.mainChat?.jsonBody ?? ''),
                                        ),
                                        '[Collection Contact]')!) {
                                      await EmergencynoRecord.collection
                                          .doc()
                                          .set(createEmergencynoRecordData(
                                            emName: functions
                                                .collValue(
                                                    AIdmateCall.aIresponse(
                                                  (_model.mainChat?.jsonBody ??
                                                      ''),
                                                ))
                                                ?.firstOrNull,
                                            emNumber: functions
                                                .collValue(
                                                    AIdmateCall.aIresponse(
                                                  (_model.mainChat?.jsonBody ??
                                                      ''),
                                                ))
                                                ?.lastOrNull,
                                            emTimestamp: getCurrentTimestamp,
                                            emUserREF: currentUserReference,
                                            emStatus: 'Active',
                                          ));
                                      _model.addToChatHistory(<String, dynamic>{
                                        'parts': <String, dynamic>{
                                          'text': 'Emergency Contact Added!',
                                        },
                                        'role': AIdmateCall.aIrole(
                                          (_model.mainChat?.jsonBody ?? ''),
                                        ),
                                      });
                                      safeSetState(() {});
                                    } else {
                                      if (functions.conditionChat(
                                          AIdmateCall.aIresponse(
                                            (_model.mainChat?.jsonBody ?? ''),
                                          ),
                                          '[Collection Health]')!) {
                                        _model
                                            .addToChatHistory(<String, dynamic>{
                                          'parts': <String, dynamic>{
                                            'text':
                                                'New Health Information Saved!',
                                          },
                                          'role': AIdmateCall.aIrole(
                                            (_model.mainChat?.jsonBody ?? ''),
                                          ),
                                        });
                                        safeSetState(() {});
                                      } else {
                                        _model
                                            .addToChatHistory(<String, dynamic>{
                                          'parts': <String, dynamic>{
                                            'text': AIdmateCall.aIresponse(
                                              (_model.mainChat?.jsonBody ?? ''),
                                            ),
                                          },
                                          'role': AIdmateCall.aIrole(
                                            (_model.mainChat?.jsonBody ?? ''),
                                          ),
                                        });
                                        safeSetState(() {});
                                      }
                                    }
                                  }
                                }
                              } else {
                                _model.addToChatHistory(<String, dynamic>{
                                  'parts': <String, dynamic>{
                                    'text':
                                        'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                  },
                                  'role': 'model',
                                });
                                safeSetState(() {});
                              }

                              _model.isLoading = true;
                              safeSetState(() {});

                              safeSetState(() {});
                            },
                          ),
                        ].divide(SizedBox(width: 14.0)),
                      ),
                    ),
                  ),
                ),
              ].divide(SizedBox(height: 14.0)),
            ),
          ),
        ),
      ),
    );
  }
}
