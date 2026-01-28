import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'lista_model.dart';
export 'lista_model.dart';

class ListaWidget extends StatefulWidget {
  const ListaWidget({
    super.key,
    required this.contractid,
  });

  final int? contractid;

  @override
  State<ListaWidget> createState() => _ListaWidgetState();
}

class _ListaWidgetState extends State<ListaWidget> {
  late ListaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListaModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: StreamBuilder<List<ContractRecord>>(
          stream: queryContractRecord(
            queryBuilder: (contractRecord) => contractRecord.where(
              'contractID',
              isEqualTo: widget!.contractid,
            ),
            singleRecord: true,
          ),
          builder: (context, snapshot) {
            // Customize what your widget looks like when it's loading.
            if (!snapshot.hasData) {
              return Center(
                child: Container(
                  padding: EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 12.0,
                        color: Color(0x1A000000),
                        offset: Offset(0.0, 4.0),
                        spreadRadius: 0.0,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 60.0,
                        height: 60.0,
                        child: CircularProgressIndicator(
                          strokeWidth: 3.0,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.0),
                      Text(
                        'Loading deceased information...',
                        style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                          color: FlutterFlowTheme.of(context).secondaryText,
                          fontSize: 16.0,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            List<ContractRecord> dropdown10UserListContractRecordList =
                snapshot.data!;
            // Return an empty Container when the item does not exist.
            if (snapshot.data!.isEmpty) {
              return Container(
                padding: EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12.0,
                      color: Color(0x1A000000),
                      offset: Offset(0.0, 4.0),
                      spreadRadius: 0.0,
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 48.0,
                      color: FlutterFlowTheme.of(context).secondaryText,
                    ),
                    SizedBox(height: 16.0),
                    Text(
                      'No deceased information found',
                      style: FlutterFlowTheme.of(context).titleMedium.copyWith(
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                    ),
                  ],
                ),
              );
            }
            final dropdown10UserListContractRecord =
                dropdown10UserListContractRecordList.isNotEmpty
                    ? dropdown10UserListContractRecordList.first
                    : null;

            return Container(
              width: 400.0,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20.0,
                    color: Color(0x1A000000),
                    offset: Offset(0.0, 8.0),
                    spreadRadius: 0.0,
                  )
                ],
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(
                  color: FlutterFlowTheme.of(context).alternate.withOpacity(0.2),
                  width: 1.0,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primary.withOpacity(0.05),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.list_alt_rounded,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 28.0,
                            ),
                            SizedBox(width: 12.0),
                            Text(
                              'Deceased List',
                              style: FlutterFlowTheme.of(context).headlineSmall.copyWith(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                fontSize: 24.0,
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Contract ID: ${widget.contractid}',
                          style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                            color: FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Content Section
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Builder(
                            builder: (context) {
                              final name = dropdown10UserListContractRecord
                                      ?.decFullName
                                      ?.toList() ??
                                  [];

                              if (name.isEmpty) {
                                return Container(
                                  padding: EdgeInsets.all(32.0),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.person_off_outlined,
                                        size: 48.0,
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                      ),
                                      SizedBox(height: 16.0),
                                      Text(
                                        'No deceased persons found',
                                        style: FlutterFlowTheme.of(context).titleMedium.copyWith(
                                          color: FlutterFlowTheme.of(context).secondaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: name.length,
                                separatorBuilder: (context, index) => SizedBox(height: 16.0),
                                itemBuilder: (context, nameIndex) {
                                  final nameItem = name[nameIndex];
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context).primaryBackground,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context).alternate.withOpacity(0.3),
                                        width: 1.0,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 8.0,
                                          color: Color(0x0A000000),
                                          offset: Offset(0.0, 2.0),
                                          spreadRadius: 0.0,
                                        )
                                      ],
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Deceased Name Section
                                          Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(8.0),
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(context).primary.withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(8.0),
                                                ),
                                                child: Icon(
                                                  Icons.person_outline,
                                                  color: FlutterFlowTheme.of(context).primary,
                                                  size: 20.0,
                                                ),
                                              ),
                                              SizedBox(width: 12.0),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Name of Deceased',
                                                      style: FlutterFlowTheme.of(context).bodySmall.copyWith(
                                                        color: FlutterFlowTheme.of(context).secondaryText,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.5,
                                                      ),
                                                    ),
                                                    SizedBox(height: 4.0),
                                                    Text(
                                                      nameItem,
                                                      style: FlutterFlowTheme.of(context).titleMedium.copyWith(
                                                        fontFamily: 'Inter',
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 18.0,
                                                        color: FlutterFlowTheme.of(context).primaryText,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          
                                          SizedBox(height: 20.0),
                                          
                                          // Date of Death Section
                                          Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(8.0),
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(context).tertiary.withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(8.0),
                                                ),
                                                child: Icon(
                                                  Icons.calendar_today_outlined,
                                                  color: FlutterFlowTheme.of(context).tertiary,
                                                  size: 20.0,
                                                ),
                                              ),
                                              SizedBox(width: 12.0),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Date of Death',
                                                      style: FlutterFlowTheme.of(context).bodySmall.copyWith(
                                                        color: FlutterFlowTheme.of(context).secondaryText,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.5,
                                                      ),
                                                    ),
                                                    SizedBox(height: 4.0),
                                                    Text(
                                                      valueOrDefault<String>(
                                                        dateTimeFormat(
                                                          "yMMMd",
                                                          dropdown10UserListContractRecord
                                                              ?.dateofdeath
                                                              ?.elementAtOrNull(nameIndex),
                                                        ),
                                                        'N/A',
                                                      ),
                                                      style: FlutterFlowTheme.of(context).titleMedium.copyWith(
                                                        fontFamily: 'Inter',
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 18.0,
                                                        color: FlutterFlowTheme.of(context).primaryText,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Footer Section
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20.0),
                        bottomRight: Radius.circular(20.0),
                      ),
                      border: Border(
                        top: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate.withOpacity(0.2),
                          width: 1.0,
                        ),
                      ),
                    ),
                    child: MouseRegion(
                      opaque: false,
                      cursor: SystemMouseCursors.click ?? MouseCursor.defer,
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.safePop();
                        },
                        borderRadius: BorderRadius.circular(12.0),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
                          decoration: BoxDecoration(
                            color: _model.mouseRegionHovered!
                                ? FlutterFlowTheme.of(context).primary.withOpacity(0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: _model.mouseRegionHovered!
                                  ? FlutterFlowTheme.of(context).primary.withOpacity(0.3)
                                  : FlutterFlowTheme.of(context).alternate.withOpacity(0.3),
                              width: 1.0,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.arrow_back_rounded,
                                color: _model.mouseRegionHovered!
                                    ? FlutterFlowTheme.of(context).primary
                                    : FlutterFlowTheme.of(context).secondaryText,
                                size: 20.0,
                              ),
                              SizedBox(width: 8.0),
                              Text(
                                'Go Back',
                                style: FlutterFlowTheme.of(context).titleMedium.copyWith(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w600,
                                  color: _model.mouseRegionHovered!
                                      ? FlutterFlowTheme.of(context).primary
                                      : FlutterFlowTheme.of(context).secondaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      onEnter: ((event) async {
                        safeSetState(() => _model.mouseRegionHovered = true);
                      }),
                      onExit: ((event) async {
                        safeSetState(() => _model.mouseRegionHovered = false);
                      }),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
