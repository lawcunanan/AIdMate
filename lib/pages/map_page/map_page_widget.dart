import '/backend/api_requests/api_calls.dart';
import '/components/appbar/appbar_widget.dart';
import '/components/hospital_details/hospital_details_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/permissions_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'map_page_model.dart';
export 'map_page_model.dart';

class MapPageWidget extends StatefulWidget {
  const MapPageWidget({
    super.key,
    String? placeID,
    this.lat,
    this.lng,
  }) : this.placeID = placeID ?? '';

  final String placeID;
  final double? lat;
  final double? lng;

  static String routeName = 'MapPage';
  static String routePath = '/mapPage';

  @override
  State<MapPageWidget> createState() => _MapPageWidgetState();
}

class _MapPageWidgetState extends State<MapPageWidget> {
  late MapPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MapPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      if (widget.placeID != '') {
        _model.paramHospitaldetails = await AIdmatePlacedetailsMAPCall.call(
          placeId: widget.placeID,
        );

        _model.lat = widget.lat;
        _model.lng = widget.lng;
        safeSetState(() {});
        await _model.googleMapsController.future.then(
          (c) => c.animateCamera(
            CameraUpdate.newLatLng(functions
                .mapReturnLatLng(_model.lat, _model.lng)!
                .toGoogleMaps()),
          ),
        );
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          barrierColor: Colors.transparent,
          useSafeArea: true,
          context: context,
          builder: (context) {
            return GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Padding(
                padding: MediaQuery.viewInsetsOf(context),
                child: HospitalDetailsWidget(
                  placeDetails: AIdmatePlacedetailsMAPCall.result(
                    (_model.paramHospitaldetails?.jsonBody ?? ''),
                  ),
                  pictureList: AIdmatePlacedetailsMAPCall.photos(
                    (_model.paramHospitaldetails?.jsonBody ?? ''),
                  ),
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));
      }
      await requestPermission(locationPermission);
      if (await getPermissionStatus(locationPermission)) {
        _model.currentLocation = currentUserLocationValue;
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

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
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(75.0),
          child: AppBar(
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.appbarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: AppbarWidget(),
                ),
              ],
            ),
            actions: [],
            centerTitle: false,
            toolbarHeight: 75.0,
            elevation: 0.0,
          ),
        ),
        body: Stack(
          children: [
            Builder(builder: (context) {
              final _googleMapMarker =
                  ((_model.lat == null) && (_model.lng == null)
                      ? (_model.currentLocation != null
                          ? _model.currentLocation
                          : FFAppState().current)
                      : functions.mapReturnLatLng(_model.lat, _model.lng));
              return FlutterFlowGoogleMap(
                controller: _model.googleMapsController,
                onCameraIdle: (latLng) => _model.googleMapsCenter = latLng,
                initialLocation: _model.googleMapsCenter ??=
                    _model.currentLocation != null
                        ? _model.currentLocation!
                        : FFAppState().current!,
                markers: [
                  if (_googleMapMarker != null)
                    FlutterFlowMarker(
                      _googleMapMarker.serialize(),
                      _googleMapMarker,
                    ),
                ],
                markerColor: GoogleMarkerColor.red,
                mapType: MapType.normal,
                style: GoogleMapStyle.standard,
                initialZoom: 14.0,
                allowInteraction: true,
                allowZoom: true,
                showZoomControls: false,
                showLocation: false,
                showCompass: false,
                showMapToolbar: false,
                showTraffic: false,
                centerMapOnMarkerTap: true,
              );
            }),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: PointerInterceptor(
                intercepting: isWeb,
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FFButtonWidget(
                                onPressed: () async {
                                  currentUserLocationValue =
                                      await getCurrentUserLocation(
                                          defaultLocation: LatLng(0.0, 0.0));
                                  await requestPermission(locationPermission);
                                  if (await getPermissionStatus(
                                      locationPermission)) {
                                    _model.lat = functions
                                        .mapDoubleLatLng(_model.currentLocation)
                                        ?.firstOrNull;
                                    _model.lng = functions
                                        .mapDoubleLatLng(_model.currentLocation)
                                        ?.lastOrNull;
                                    safeSetState(() {});
                                    await _model.googleMapsController.future
                                        .then(
                                      (c) => c.animateCamera(
                                        CameraUpdate.newLatLng(
                                            currentUserLocationValue!
                                                .toGoogleMaps()),
                                      ),
                                    );
                                  }
                                },
                                text: 'Current Location',
                                icon: Icon(
                                  Icons.my_location,
                                  size: 14.0,
                                ),
                                options: FFButtonOptions(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 11.0, 16.0, 11.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconColor: FlutterFlowTheme.of(context).error,
                                  color: Colors.white,
                                  textStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(24.0),
                                ),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  _model.resultMap = await AIdmateMAPCall.call(
                                    latlng: functions
                                        .latlngString(_model.currentLocation),
                                  );

                                  safeSetState(() {});
                                },
                                text: 'Hospital',
                                icon: FaIcon(
                                  FontAwesomeIcons.hospitalAlt,
                                  size: 14.0,
                                ),
                                options: FFButtonOptions(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 11.0, 16.0, 11.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconColor: FlutterFlowTheme.of(context).error,
                                  color: Colors.white,
                                  textStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(24.0),
                                ),
                              ),
                            ].divide(SizedBox(width: 14.0)),
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            final hospitalList = AIdmateMAPCall.hospitalList(
                                  (_model.resultMap?.jsonBody ?? ''),
                                )
                                    ?.where(
                                        (e) => functions.mapRate(getJsonField(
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

                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(hospitalList.length,
                                    (hospitalListIndex) {
                                  final hospitalListItem =
                                      hospitalList[hospitalListIndex];
                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.lat = getJsonField(
                                        hospitalListItem,
                                        r'''$.geometry.location.lat''',
                                      );
                                      _model.lng = getJsonField(
                                        hospitalListItem,
                                        r'''$.geometry.location.lng''',
                                      );
                                      safeSetState(() {});
                                      await _model.googleMapsController.future
                                          .then(
                                        (c) => c.animateCamera(
                                          CameraUpdate.newLatLng(functions
                                              .mapReturnLatLng(
                                                  _model.lat, _model.lng)!
                                              .toGoogleMaps()),
                                        ),
                                      );
                                      _model.placeDetails =
                                          await AIdmatePlacedetailsMAPCall.call(
                                        placeId: getJsonField(
                                          hospitalListItem,
                                          r'''$.place_id''',
                                        ).toString(),
                                      );

                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        barrierColor: Colors.transparent,
                                        useSafeArea: true,
                                        context: context,
                                        builder: (context) {
                                          return GestureDetector(
                                            onTap: () {
                                              FocusScope.of(context).unfocus();
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: HospitalDetailsWidget(
                                                placeDetails:
                                                    AIdmatePlacedetailsMAPCall
                                                        .result(
                                                  (_model.placeDetails
                                                          ?.jsonBody ??
                                                      ''),
                                                ),
                                                pictureList:
                                                    AIdmatePlacedetailsMAPCall
                                                        .photos(
                                                  (_model.placeDetails
                                                          ?.jsonBody ??
                                                      ''),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));

                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        border: Border.all(
                                          color: Colors.transparent,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(10.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.only(
                                                bottomLeft:
                                                    Radius.circular(8.0),
                                                bottomRight:
                                                    Radius.circular(0.0),
                                                topLeft: Radius.circular(8.0),
                                                topRight: Radius.circular(0.0),
                                              ),
                                              child: Image.network(
                                                valueOrDefault<String>(
                                                  functions.pictureLink(
                                                      getJsonField(
                                                        hospitalListItem,
                                                        r'''$.photos[0].photo_reference''',
                                                      ).toString(),
                                                      FFAppState().APIKeyMap,
                                                      80),
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/aidmate-7w66o6/assets/3noq1sqsu7eg/aidmate.png',
                                                ),
                                                width: 80.0,
                                                height: 80.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  1.0, 0.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    getJsonField(
                                                      hospitalListItem,
                                                      r'''$.name''',
                                                    ).toString(),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: Colors.black,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  RatingBarIndicator(
                                                    itemBuilder:
                                                        (context, index) =>
                                                            Icon(
                                                      Icons.star_rounded,
                                                      color: Color(0xFFD8E431),
                                                    ),
                                                    direction: Axis.horizontal,
                                                    rating:
                                                        valueOrDefault<double>(
                                                      functions.rateDouble(
                                                          valueOrDefault<
                                                              String>(
                                                        getJsonField(
                                                          hospitalListItem,
                                                          r'''$.rating''',
                                                        )?.toString(),
                                                        '0.1',
                                                      )),
                                                      0.1,
                                                    ),
                                                    unratedColor:
                                                        Color(0x5CD8E431),
                                                    itemCount: 5,
                                                    itemSize: 14.0,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 10.0,
                                                                0.0, 0.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              'Distance',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                functions.distanceType(functions
                                                                    .mapDistance(
                                                                        _model
                                                                            .currentLocation,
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
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFFDE0808),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(
                                                          height: 30.0,
                                                          child:
                                                              VerticalDivider(
                                                            thickness: 0.7,
                                                            color: Color(
                                                                0xFFA1A0A3),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  1.0, 0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Color(
                                                                      0xFFFFEAEA),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50.0),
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
                                                                            10.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .phone,
                                                                      color: Color(
                                                                          0xFFDE0808),
                                                                      size:
                                                                          15.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Color(
                                                                      0xFFFFEAEA),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50.0),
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
                                                                            10.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .location_on_outlined,
                                                                      color: Color(
                                                                          0xFFDE0808),
                                                                      size:
                                                                          15.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 12.0)),
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 14.0)),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 14.0)),
                                        ),
                                      ),
                                    ),
                                  );
                                }).divide(SizedBox(width: 14.0)),
                              ),
                            );
                          },
                        ),
                      ].divide(SizedBox(height: 14.0)),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
