import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class BeneficiaryContractsWidget extends StatefulWidget {
  const BeneficiaryContractsWidget({
    super.key,
    required this.beneficiaryEmail,
  });

  final String beneficiaryEmail;

  static String routeName = 'BeneficiaryContracts';
  static String routePath = '/beneficiary-contracts';

  @override
  State<BeneficiaryContractsWidget> createState() => _BeneficiaryContractsWidgetState();
}

class _BeneficiaryContractsWidgetState extends State<BeneficiaryContractsWidget> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 0,
        shadowColor: Color(0x0A000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20.0),
            bottomRight: Radius.circular(20.0),
          ),
        ),
        leading: Container(
          margin: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
          decoration: BoxDecoration(
            color: Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: Color(0xFFE8F5E8),
              width: 1.0,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16.0),
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              context.safePop();
            },
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: Icon(
                Icons.arrow_back_rounded,
                color: Color(0xFF1B5E20),
                size: 24.0,
              ),
            ),
          ),
        ),
        title: Text(
          'My Contracts',
          style: GoogleFonts.interTight(
            fontSize: 24.0,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1B5E20),
          ),
        ),
        centerTitle: false,
        toolbarHeight: 80.0,
      ),
      body: StreamBuilder<List<RegisteredDeceasedUserRecord>>(
        stream: queryRegisteredDeceasedUserRecord(
          queryBuilder: (registeredDeceasedUserRecord) =>
              registeredDeceasedUserRecord
                  .where('add', isEqualTo: 'beneficiary')
                  .where('regisEmail', arrayContains: widget.beneficiaryEmail),
        ),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80.0,
                    height: 80.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8F5E8),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Icon(
                      Icons.description_rounded,
                      size: 40.0,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'Loading Contracts...',
                    style: GoogleFonts.inter(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    'Please wait while we fetch your contracts',
                    style: GoogleFonts.inter(
                      fontSize: 16.0,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            );
          }

          List<RegisteredDeceasedUserRecord> contracts = snapshot.data!;

          if (contracts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120.0,
                    height: 120.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Icon(
                      Icons.description_rounded,
                      size: 60.0,
                      color: Color(0xFFBDBDBD),
                    ),
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'No Contracts Available',
                    style: GoogleFonts.inter(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF757575),
                    ),
                  ),
                  SizedBox(height: 12.0),
                  Text(
                    'You don\'t have access to any contracts yet',
                    style: GoogleFonts.inter(
                      fontSize: 16.0,
                      color: Color(0xFFBDBDBD),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.0),
                  Text(
                    'Contact the contract owner to be added as a beneficiary',
                    style: GoogleFonts.inter(
                      fontSize: 14.0,
                      color: Color(0xFF1B5E20),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1B5E20),
                          Color(0xFF2E7D32),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20.0),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x20000000),
                          blurRadius: 20.0,
                          offset: Offset(0.0, 10.0),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Icon(
                            Icons.description_rounded,
                            size: 32.0,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 16.0),
                        Text(
                          'Welcome, Beneficiary!',
                          style: GoogleFonts.interTight(
                            fontSize: 24.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'You have access to ${contracts.length} contract${contracts.length == 1 ? '' : 's'}',
                          style: GoogleFonts.inter(
                            fontSize: 16.0,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.0),
                  
                  // Contracts List
                  Text(
                    'Available Contracts',
                    style: GoogleFonts.interTight(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 16.0),
                  
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: contracts.length,
                    itemBuilder: (context, index) {
                      final contract = contracts[index];
                      return Container(
                        margin: EdgeInsets.only(bottom: 16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x0A000000),
                              blurRadius: 16.0,
                              offset: Offset(0.0, 8.0),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Contract Header
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12.0),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE8F5E8),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    child: Icon(
                                      Icons.location_on_rounded,
                                      color: Color(0xFF1B5E20),
                                      size: 24.0,
                                    ),
                                  ),
                                  SizedBox(width: 16.0),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Contract #${contract.contractID}',
                                          style: GoogleFonts.inter(
                                            fontSize: 18.0,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF1B5E20),
                                          ),
                                        ),
                                        SizedBox(height: 4.0),
                                        Text(
                                          contract.registeredDeceased ?? 'Unknown Deceased',
                                          style: GoogleFonts.inter(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF424242),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.0),
                              
                              // Contract Details
                              _buildContractDetail('Applicant:', contract.applicants ?? 'N/A'),
                              SizedBox(height: 12.0),
                              _buildContractDetail('Date of Death:', 
                                contract.deceasedDateOfDeath != null 
                                  ? dateTimeFormat("yMMMd", contract.deceasedDateOfDeath)
                                  : 'N/A'),
                              SizedBox(height: 12.0),
                              _buildContractDetail('Expiration Date:', 
                                contract.deceasedDateOfExpiration != null 
                                  ? dateTimeFormat("yMMMd", contract.deceasedDateOfExpiration)
                                  : 'N/A'),
                              SizedBox(height: 20.0),
                              
                              // Action Buttons
                              Row(
                                children: [
                                  // View Contract Details
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        // Navigate to contract details
                                        context.pushNamed(
                                          'PayDeceaseWidget',
                                          queryParameters: {
                                            'contractID': contract.contractID?.toString(),
                                          },
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF1B5E20),
                                        foregroundColor: Colors.white,
                                        elevation: 0.0,
                                        shadowColor: Colors.transparent,
                                        padding: EdgeInsets.symmetric(vertical: 16.0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.visibility_rounded,
                                            size: 20.0,
                                          ),
                                          SizedBox(width: 8.0),
                                          Text(
                                            'View Details',
                                            style: GoogleFonts.inter(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.0),
                                  // Pay Contract
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        // Navigate to payment page
                                        context.pushNamed(
                                          'PayDeceaseWidget',
                                          queryParameters: {
                                            'contractID': contract.contractID?.toString(),
                                          },
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF4CAF50),
                                        foregroundColor: Colors.white,
                                        elevation: 0.0,
                                        shadowColor: Colors.transparent,
                                        padding: EdgeInsets.symmetric(vertical: 16.0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.payment_rounded,
                                            size: 20.0,
                                          ),
                                          SizedBox(width: 8.0),
                                          Text(
                                            'Pay Now',
                                            style: GoogleFonts.inter(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContractDetail(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120.0,
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFF757575),
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
              color: Color(0xFF424242),
            ),
          ),
        ),
      ],
    );
  }
}
