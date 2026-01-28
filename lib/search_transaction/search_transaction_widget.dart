import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'search_transaction_model.dart';
export 'search_transaction_model.dart';

class SearchTransactionWidget extends StatefulWidget {
  const SearchTransactionWidget({super.key});

  static String routeName = 'searchTransaction';
  static String routePath = '/searchTransaction';

  @override
  State<SearchTransactionWidget> createState() =>
      _SearchTransactionWidgetState();
}

class _SearchTransactionWidgetState extends State<SearchTransactionWidget>
    with TickerProviderStateMixin {
  late SearchTransactionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  // Cache for deceased names to prevent unnecessary reloading
  Map<String, String>? _cachedDeceasedNames;
  List<TransactionsRecord>? _lastTransactionsList;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SearchTransactionModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    
    // Listen to search text changes
    _model.textController!.addListener(() {
      setState(() {
        _model.searchQuery = _model.textController!.text;
      });
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<TransactionsRecord>>(
      stream: queryTransactionsRecord(
        queryBuilder: (transactionsRecord) => transactionsRecord
            .where(
              'uID',
              isEqualTo: currentUserReference?.id,
            )
            .orderBy('transaction_date', descending: true),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Color(0xFFF8F9FA),
            body: Center(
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
                      Icons.receipt_long_rounded,
                      size: 40.0,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'Loading Transactions...',
                    style: GoogleFonts.inter(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    'Please wait while we fetch your transaction history',
                    style: GoogleFonts.inter(
                      fontSize: 16.0,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        List<TransactionsRecord> searchTransactionTransactionsRecordList =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Color(0xFFF8F9FA),
            appBar: responsiveVisibility(
              context: context,
              tabletLandscape: false,
              desktop: false,
            )
                ? AppBar(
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
                      child: FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 16.0,
                        borderWidth: 0.0,
                        buttonSize: 48.0,
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: Color(0xFF1B5E20),
                          size: 24.0,
                        ),
                        onPressed: () async {
                          context.pop();
                        },
                      ),
                    ),
                    title: Text(
                      'Transaction History',
                      style: GoogleFonts.interTight(
                        fontSize: 24.0,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    actions: [],
                    centerTitle: true,
                    toolbarHeight: 80.0,
                  )
                : null,
            body: Builder(
              builder: (context) {
                // Check if we need to refresh deceased names
                if (_cachedDeceasedNames == null || 
                    _lastTransactionsList == null ||
                    !_areTransactionListsEqual(_lastTransactionsList!, searchTransactionTransactionsRecordList)) {
                  _lastTransactionsList = searchTransactionTransactionsRecordList;
                  _fetchAndCacheDeceasedNames(searchTransactionTransactionsRecordList);
                }
                
                final deceasedNames = _cachedDeceasedNames ?? {};
                final isLoading = _cachedDeceasedNames == null;
                
                return Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search Section
                    Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 0.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x08000000),
                        blurRadius: 12.0,
                        offset: Offset(0.0, 6.0),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: Color(0xFFE8F5E8),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Icon(
                                Icons.search_rounded,
                                color: Color(0xFF2E7D32),
                                size: 20.0,
                              ),
                            ),
                            SizedBox(width: 12.0),
                            Text(
                              'Search Transactions',
                              style: GoogleFonts.interTight(
                                fontSize: 18.0,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2E7D32),
                                letterSpacing: -0.3,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.0),
                        
                        // Month Filter Dropdown
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 14.0, vertical: 4.0),
                          decoration: BoxDecoration(
                            color: Color(0xFFF8F9FA),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0xFFE8F5E8),
                              width: 1.5,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _model.selectedMonth,
                              isExpanded: true,
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Color(0xFF2E7D32),
                                size: 20.0,
                              ),
                              style: GoogleFonts.inter(
                                fontSize: 15.0,
                                color: Color(0xFF424242),
                                fontWeight: FontWeight.w500,
                              ),
                              items: _model.getMonthOptions().map((String month) {
                                return DropdownMenuItem<String>(
                                  value: month,
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month_rounded,
                                        color: Color(0xFF2E7D32),
                                        size: 18.0,
                                      ),
                                      SizedBox(width: 10.0),
                                      Text(month),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  _model.selectedMonth = newValue ?? 'All';
                                });
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 16.0),
                        
                        // Deceased Filter Dropdown
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 14.0, vertical: 4.0),
                          decoration: BoxDecoration(
                            color: Color(0xFFF8F9FA),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0xFFE8F5E8),
                              width: 1.5,
                            ),
                          ),
                          child: isLoading
                              ? Padding(
                                  padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 16.0,
                                        height: 16.0,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.0,
                                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                                        ),
                                      ),
                                      SizedBox(width: 12.0),
                                      Text(
                                        'Loading deceased names...',
                                        style: GoogleFonts.inter(
                                          fontSize: 15.0,
                                          color: Color(0xFF757575),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _model.getDeceasedOptions(deceasedNames).contains(_model.selectedDeceased) 
                                        ? _model.selectedDeceased 
                                        : 'Deceased Names',
                                    isExpanded: true,
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Color(0xFF2E7D32),
                                      size: 20.0,
                                    ),
                                    style: GoogleFonts.inter(
                                      fontSize: 15.0,
                                      color: Color(0xFF424242),
                                      fontWeight: FontWeight.w500,
                                    ),
                                    items: _model.getDeceasedOptions(deceasedNames).map((String deceased) {
                                      return DropdownMenuItem<String>(
                                        value: deceased,
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.person_rounded,
                                              color: Color(0xFF2E7D32),
                                              size: 18.0,
                                            ),
                                            SizedBox(width: 10.0),
                                            Expanded(
                                              child: Text(
                                                deceased,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        _model.selectedDeceased = newValue ?? 'Deceased Names';
                                      });
                                    },
                                  ),
                                ),
                        ),
                        SizedBox(height: 16.0),
                        
                        // Search Field
                        TextFormField(
                          controller: _model.textController,
                          focusNode: _model.textFieldFocusNode,
                          obscureText: false,
                          decoration: InputDecoration(
                            isDense: false,
                            labelText: 'Search for transactions...',
                            labelStyle: GoogleFonts.inter(
                              fontSize: 15.0,
                              color: Color(0xFF757575),
                              fontWeight: FontWeight.w500,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFE8F5E8),
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFF2E7D32),
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFD32F2F),
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFD32F2F),
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            filled: true,
                            fillColor: Color(0xFFF8F9FA),
                            prefixIcon: Container(
                              margin: EdgeInsets.all(8.0),
                              padding: EdgeInsets.all(6.0),
                              decoration: BoxDecoration(
                                color: Color(0xFF2E7D32).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Icon(
                                Icons.search_outlined,
                                color: Color(0xFF2E7D32),
                                size: 18.0,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                          ),
                          style: GoogleFonts.inter(
                            fontSize: 15.0,
                            color: Color(0xFF424242),
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: null,
                          validator: _model.textControllerValidator.asValidator(context),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Filter Summary (only show if filters are active)
                if (_model.selectedMonth != 'All' || _model.selectedDeceased != 'Deceased Names' || _model.searchQuery.isNotEmpty)
                  Container(
                    width: double.infinity,
                    margin: EdgeInsetsDirectional.fromSTEB(24.0, 12.0, 24.0, 0.0),
                    padding: EdgeInsets.all(14.0),
                    decoration: BoxDecoration(
                      color: Color(0xFFE8F5E8),
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: Color(0xFF2E7D32).withOpacity(0.3),
                        width: 1.0,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.filter_list_rounded,
                          color: Color(0xFF2E7D32),
                          size: 18.0,
                        ),
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Active Filters:',
                                style: GoogleFonts.inter(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2E7D32),
                                ),
                              ),
                              SizedBox(height: 3.0),
                              Wrap(
                                spacing: 8.0,
                                runSpacing: 4.0,
                                children: [
                                  if (_model.selectedMonth != 'All')
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 3.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFF2E7D32),
                                        borderRadius: BorderRadius.circular(10.0),
                                      ),
                                      child: Text(
                                        'Month: ${_model.selectedMonth}',
                                        style: GoogleFonts.inter(
                                          fontSize: 11.0,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  if (_model.selectedDeceased != 'Deceased Names')
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 3.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFF2E7D32),
                                        borderRadius: BorderRadius.circular(10.0),
                                      ),
                                      child: Text(
                                        'Deceased: ${_model.selectedDeceased}',
                                        style: GoogleFonts.inter(
                                          fontSize: 11.0,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  if (_model.searchQuery.isNotEmpty)
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 3.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFF2E7D32),
                                        borderRadius: BorderRadius.circular(10.0),
                                      ),
                                      child: Text(
                                        'Search: "${_model.searchQuery}"',
                                        style: GoogleFonts.inter(
                                          fontSize: 11.0,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _model.selectedMonth = 'All';
                              _model.selectedDeceased = 'Deceased Names';
                              _model.searchQuery = '';
                              _model.textController?.clear();
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(6.0),
                            decoration: BoxDecoration(
                              color: Color(0xFF2E7D32),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: Icon(
                              Icons.clear_rounded,
                              color: Colors.white,
                              size: 14.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                
                // Transactions List
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
                    child: Builder(
                      builder: (context) {
                        final list = _model.filterTransactions(searchTransactionTransactionsRecordList.toList(), deceasedNames);

                        if (list.isEmpty) {
                          final hasFilters = _model.selectedMonth != 'All' || _model.selectedDeceased != 'Deceased Names' || _model.searchQuery.isNotEmpty;
                          final hasTransactions = searchTransactionTransactionsRecordList.isNotEmpty;
                          
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 120.0,
                                  height: 120.0,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF5F5F5),
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  child: Icon(
                                    hasFilters ? Icons.search_off_rounded : Icons.receipt_long_outlined,
                                    size: 60.0,
                                    color: Color(0xFFBDBDBD),
                                  ),
                                ),
                                SizedBox(height: 24.0),
                                Text(
                                  hasFilters ? 'No matching transactions found' : 'No transactions found',
                                  style: GoogleFonts.inter(
                                    fontSize: 22.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF757575),
                                  ),
                                ),
                                SizedBox(height: 8.0),
                                Text(
                                  hasFilters 
                                    ? 'Try adjusting your search criteria or filters'
                                    : 'Your transaction history will appear here',
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    color: Color(0xFF9E9E9E),
                                  ),
                                ),
                                SizedBox(height: 24.0),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE8F5E8),
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  child: Text(
                                    hasFilters && hasTransactions
                                      ? 'Clear filters to see all transactions'
                                      : 'Start by making your first payment',
                                    style: GoogleFonts.inter(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF1B5E20),
                                    ),
                                  ),
                                ),
                                if (hasFilters && hasTransactions) ...[
                                  SizedBox(height: 16.0),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      setState(() {
                                        _model.selectedMonth = 'All';
                                        _model.selectedDeceased = 'Deceased Names';
                                        _model.searchQuery = '';
                                        _model.textController?.clear();
                                      });
                                    },
                                    icon: Icon(
                                      Icons.clear_all_rounded,
                                      color: Colors.white,
                                      size: 18.0,
                                    ),
                                    label: Text(
                                      'Clear All Filters',
                                      style: GoogleFonts.inter(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xFF1B5E20),
                                      foregroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 20.0),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12.0),
                                      ),
                                      elevation: 2.0,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        }

                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          scrollDirection: Axis.vertical,
                          itemCount: list.length,
                          itemBuilder: (context, listIndex) {
                            final listItem = list[listIndex];
                            return _buildTransactionItem(listItem);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildTransactionItem(TransactionsRecord listItem) {
    return StreamBuilder<List<ContractRecord>>(
      stream: queryContractRecord(
        queryBuilder: (contractRecord) => contractRecord.where(
          'contractID',
          isEqualTo: int.tryParse(listItem.loc) ?? 0,
        ),
      ),
      builder: (context, contractSnapshot) {
        // Get current contract balance (outstanding debt)
        int currentBalance = 0;
        if (contractSnapshot.hasData && contractSnapshot.data!.isNotEmpty) {
          currentBalance = contractSnapshot.data!.first.balance;
        }
        
        // Get balance information from transaction record
        int balanceBeforePayment = listItem.balanceBeforePayment;
        int balanceAfterPayment = listItem.balanceAfterPayment;
        
        // Fallback: if new fields are not available, use remBalance calculation
        if (balanceBeforePayment == 0 && listItem.remBalance.isNotEmpty) {
          int remBalance = int.tryParse(listItem.remBalance) ?? 0;
          balanceBeforePayment = remBalance + listItem.amount;
          balanceAfterPayment = remBalance;
        } else if (balanceBeforePayment == 0) {
          // Final fallback: calculate from current balance
          balanceBeforePayment = currentBalance + listItem.amount;
          balanceAfterPayment = currentBalance;
        }
        
        return Container(
          margin: EdgeInsets.only(bottom: 16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 12.0,
                offset: Offset(0.0, 6.0),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Transaction Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Transaction Date',
                            style: GoogleFonts.inter(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF757575),
                              letterSpacing: 0.2,
                            ),
                          ),
                          SizedBox(height: 3.0),
                          Text(
                            valueOrDefault<String>(
                              dateTimeFormat("yMMMd", listItem.transactionDate),
                              'n/a',
                            ),
                            style: GoogleFonts.inter(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2E7D32),
                              letterSpacing: 0.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F5E8),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: Color(0xFF2E7D32),
                          width: 1.0,
                        ),
                      ),
                      child: Text(
                        listItem.paymenttype,
                        style: GoogleFonts.inter(
                          fontSize: 13.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.0),
                
                // Transaction Details
                Container(
                  padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: Color(0xFFE8F5E8),
                      width: 1.0,
                    ),
                  ),
                  child: Column(
                    children: [
                      _buildDetailRow('Transaction ID:', listItem.reference.id),
                      SizedBox(height: 16.0),
                      _buildDetailRow('Contract ID:', 
                          listItem.contractId.isNotEmpty
                              ? listItem.contractId
                              : (
                                  contractSnapshot.hasData && contractSnapshot.data!.isNotEmpty 
                                      ? contractSnapshot.data!.first.reference.id
                                      : contractSnapshot.connectionState == ConnectionState.waiting
                                          ? 'Loading...'
                                          : 'Not found'
                                )),
                      SizedBox(height: 16.0),
                      
                      _buildDetailRow('Payment Method:', _getPaymentMethodDisplay(listItem.paymentMethod)),
                      SizedBox(height: 16.0),
                      _buildDetailRow('Amount:', '₱${listItem.amount.toString()}'),
                      SizedBox(height: 16.0),
                       _buildDetailRow('Location:', listItem.loc),
                      SizedBox(height: 16.0),
                    
                      _buildDetailRow('Type:', listItem.type),
                      // Only show deceased and applicant information if type is not 'lot'
                      if (listItem.type.toLowerCase() != 'lot') ...[
                        SizedBox(height: 16.0),
                        _buildDetailRow('Deceased:', 
                            // Use deceased from transaction record first (faster)
                            listItem.deceased.isNotEmpty 
                                ? listItem.deceased
                                // Fall back to contract for old transactions
                                : (contractSnapshot.hasData && contractSnapshot.data!.isNotEmpty 
                                    ? (contractSnapshot.data!.first.latestDeceased.isNotEmpty 
                                        ? contractSnapshot.data!.first.latestDeceased 
                                        : 'Not specified')
                                    : 'Loading...')),
                        SizedBox(height: 16.0),
                        _buildDetailRow('Applicant:', 
                            // Use applicant from transaction record first (faster)
                            listItem.applicant.isNotEmpty 
                                ? listItem.applicant
                                // Fall back to contract for old transactions
                                : (contractSnapshot.hasData && contractSnapshot.data!.isNotEmpty 
                                    ? _getLatestApplicantName(contractSnapshot.data!.first)
                                    : 'Loading...')),
                      ],
                      
                      // Balance Information Section
                      SizedBox(height: 16.0),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14.0),
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F5E8),
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(
                            color: Color(0xFF2E7D32).withOpacity(0.3),
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.account_balance_wallet_rounded,
                                  size: 18.0,
                                  color: Color(0xFF2E7D32),
                                ),
                                SizedBox(width: 6.0),
                                Text(
                                  'Balance Information',
                                  style: GoogleFonts.inter(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2E7D32),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.0),
                            _buildBalanceRow('Balance Before Payment:', '₱${balanceBeforePayment.toString()}'),
                            SizedBox(height: 8.0),
                            _buildBalanceRow('Payment Amount:', '₱${listItem.amount.toString()}'),
                            SizedBox(height: 8.0),
                            _buildBalanceRow('Balance After Payment:', '₱${balanceAfterPayment.toString()}'),
                          ],
                        ),
                      ),
                      
                      // New Expiration Date Section (for renewal payments)
                      if (listItem.hasNewExpirationDate() && listItem.newExpirationDate != null) ...[
                        SizedBox(height: 16.0),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(14.0),
                          decoration: BoxDecoration(
                            color: Color(0xFFE8F5E8),
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                              color: Color(0xFF2E7D32).withOpacity(0.3),
                              width: 1.0,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_rounded,
                                    size: 18.0,
                                    color: Color(0xFF2E7D32),
                                  ),
                                  SizedBox(width: 6.0),
                                  Text(
                                    'Contract Renewal',
                                    style: GoogleFonts.inter(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2E7D32),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.0),
                              _buildBalanceRow('New Expiration Date:', dateTimeFormat("yMMMd", listItem.newExpirationDate!)),
                            ],
                          ),
                        ),
                      ],
                      
                      SizedBox(height: 16.0),
                      
                      // Action Buttons Row
                      Row(
                        children: [
                          // Print PDF Button
                          Expanded(
                            flex: 2,
                            child: ElevatedButton.icon(
                              onPressed: () => _generateAndPrintPDF(listItem),
                              icon: Icon(
                                Icons.print_rounded,
                                color: Colors.white,
                                size: 18.0,
                              ),
                              label: Text(
                                'Print Receipt',
                                style: GoogleFonts.inter(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF2E7D32),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 20.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                elevation: 2.0,
                              ),
                            ),
                          ),
                          
                          SizedBox(width: 10.0),
                          
                          // Remove Button (styled as delete)
                          Container(
                            width: 48.0,
                            height: 48.0,
                            child: ElevatedButton(
                              onPressed: () => _showHideConfirmationDialog(listItem),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFD32F2F),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                elevation: 2.0,
                              ),
                              child: Icon(
                                Icons.delete_rounded,
                                color: Colors.white,
                                size: 20.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110.0,
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFF757575),
              letterSpacing: 0.2,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 13.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2E7D32),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 130.0,
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFF757575),
              letterSpacing: 0.2,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 12.0,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2E7D32),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ],
    );
  }

  String _getPaymentMethodDisplay(String paymentMethod) {
    if (paymentMethod.isEmpty) {
      return 'Credit/Debit Card'; // Default fallback
    }
    
    switch (paymentMethod.toLowerCase()) {
      case 'paymongo':
        return 'PayMongo';
      case 'credit/debit card':
        return 'Stripe (Credit/Debit Card)';
      case 'card':
        return 'Stripe (Credit/Debit Card)';
      case 'stripe':
        return 'Stripe (Credit/Debit Card)';
      default:
        return paymentMethod; // Return as-is if not recognized
    }
  }

  String _getLatestApplicantName(ContractRecord contract) {
    // First try to get the latest applicant from the applicantName list
    if (contract.applicantName.isNotEmpty) {
      // Get the last (most recent) applicant from the list
      return contract.applicantName.last;
    }
    
    // Fall back to latestApplicant field
    if (contract.latestApplicant.isNotEmpty) {
      return contract.latestApplicant;
    }
    
    // Fall back to leessee
    if (contract.leessee.isNotEmpty) {
      return contract.leessee;
    }
    
    // Default fallback
    return 'N/A';
  }

  Future<Map<String, String>> _fetchDeceasedNames(List<TransactionsRecord> transactions) async {
    Map<String, String> deceasedNames = {};
    
    try {
      // First, get deceased names directly from transaction records (faster)
      for (final transaction in transactions) {
        if (transaction.deceased.isNotEmpty) {
          deceasedNames[transaction.loc] = transaction.deceased;
        }
      }
      
      // For backwards compatibility, fetch from contracts for transactions without deceased names
      Set<int> contractIdsWithoutDeceased = transactions
          .where((transaction) => transaction.deceased.isEmpty)
          .map((transaction) => int.tryParse(transaction.loc) ?? 0)
          .where((id) => id > 0)
          .toSet();
      
      if (contractIdsWithoutDeceased.isNotEmpty) {
        // Fetch contracts for transactions that don't have deceased names
        final contracts = await queryContractRecordOnce(
          queryBuilder: (contractRecord) => contractRecord.where(
            'contractID',
            whereIn: contractIdsWithoutDeceased.toList(),
          ),
        );
        
        // Map contract IDs to deceased names for old transactions
        for (final contract in contracts) {
          if (!deceasedNames.containsKey(contract.contractID.toString())) {
            deceasedNames[contract.contractID.toString()] = contract.latestDeceased.isNotEmpty 
                ? contract.latestDeceased 
                : 'Not specified';
          }
        }
      }
      
    } catch (e) {
      print('Error fetching deceased names: $e');
      // Return empty map on error, the UI will handle it gracefully
    }
    
    return deceasedNames;
  }

  Future<void> _generateAndPrintPDF(TransactionsRecord transaction) async {
    try {
      // Fetch current contract balance (outstanding debt)
      int currentBalance = 0;
      List<ContractRecord> contractQuery = [];
      try {
        contractQuery = await queryContractRecordOnce(
          queryBuilder: (contractRecord) => contractRecord.where(
            'contractID',
            isEqualTo: int.tryParse(transaction.loc) ?? 0,
          ),
        );
        if (contractQuery.isNotEmpty) {
          currentBalance = contractQuery.first.balance;
        }
      } catch (e) {
        // If contract not found, use 0
        currentBalance = 0;
      }
      
      // Get balance information from transaction record
      int balanceBeforePayment = transaction.balanceBeforePayment;
      int balanceAfterPayment = transaction.balanceAfterPayment;
      
      // Fallback: if new fields are not available, use remBalance calculation
      if (balanceBeforePayment == 0 && transaction.remBalance.isNotEmpty) {
        int remBalance = int.tryParse(transaction.remBalance) ?? 0;
        balanceBeforePayment = remBalance + transaction.amount;
        balanceAfterPayment = remBalance;
      } else if (balanceBeforePayment == 0) {
        // Final fallback: calculate from current balance
        balanceBeforePayment = currentBalance + transaction.amount;
        balanceAfterPayment = currentBalance;
      }
      
      // Create PDF document
      final pdf = pw.Document();
      
      // Add page to PDF
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Container(
              padding: pw.EdgeInsets.all(40.0),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Header
                  pw.Container(
                    width: double.infinity,
                    padding: pw.EdgeInsets.all(20.0),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey100,
                      borderRadius: pw.BorderRadius.circular(10.0),
                    ),
                    child: pw.Column(
                      children: [
                        pw.Text(
                          'CEMETERY PAYMENT RECEIPT',
                          style: pw.TextStyle(
                            fontSize: 24.0,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.green800,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                        pw.SizedBox(height: 10.0),
                        pw.Text(
                          'Official Transaction Document',
                          style: pw.TextStyle(
                            fontSize: 16.0,
                            color: PdfColors.grey700,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  
                  pw.SizedBox(height: 30.0),
                  
                  // Transaction Details
                  pw.Text(
                    'Transaction Details',
                    style: pw.TextStyle(
                      fontSize: 20.0,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.black,
                    ),
                  ),
                  pw.SizedBox(height: 20.0),
                  
                  _buildPDFDetailRow('Transaction ID:', transaction.reference.id),
                  _buildPDFDetailRow('Contract ID:', transaction.contractId.isNotEmpty
                      ? transaction.contractId
                      : (contractQuery.isNotEmpty 
                          ? contractQuery.first.reference.id
                          : 'Not available')),
                  _buildPDFDetailRow('Document ID:', contractQuery.isNotEmpty ? contractQuery.first.reference.id : 'Not available'),
                  _buildPDFDetailRow('Transaction Date:', dateTimeFormat("yMMMd", transaction.transactionDate)),
                  _buildPDFDetailRow('Payment Method:', _getPaymentMethodDisplay(transaction.paymentMethod)),
                  _buildPDFDetailRow('Amount:', '₱${transaction.amount.toString()}'),
                  _buildPDFDetailRow('Type:', transaction.type),
                  // Only show deceased and applicant information if type is not 'lot'
                  if (transaction.type.toLowerCase() != 'lot') ...[
                    _buildPDFDetailRow('Deceased:', transaction.deceased.isNotEmpty ? transaction.deceased : 'Not specified'),
                    _buildPDFDetailRow('Applicant:', transaction.applicant.isNotEmpty ? transaction.applicant : (contractQuery.isNotEmpty ? _getLatestApplicantName(contractQuery.first) : 'Not specified')),
                  ],
                  
                  // Balance Information in PDF
                  pw.SizedBox(height: 20.0),
                  pw.Container(
                    width: double.infinity,
                    padding: pw.EdgeInsets.all(16.0),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey100,
                      borderRadius: pw.BorderRadius.circular(8.0),
                      border: pw.Border.all(
                        color: PdfColors.grey400,
                        width: 1.0,
                      ),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Row(
                          children: [
                            pw.Text(
                              'Balance Information',
                              style: pw.TextStyle(
                                fontSize: 16.0,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                        pw.SizedBox(height: 12.0),
                        _buildPDFDetailRow('Balance Before Payment:', '₱${balanceBeforePayment.toString()}'),
                        _buildPDFDetailRow('Payment Amount:', '₱${transaction.amount.toString()}'),
                        _buildPDFDetailRow('Balance After Payment:', '₱${balanceAfterPayment.toString()}'),
                      ],
                    ),
                  ),
                  
                  pw.SizedBox(height: 30.0),
                  
                  // Payment Summary
                  pw.Container(
                    width: double.infinity,
                    padding: pw.EdgeInsets.all(20.0),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.green50,
                      borderRadius: pw.BorderRadius.circular(10.0),
                      border: pw.Border.all(
                        color: PdfColors.green200,
                        width: 2.0,
                      ),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Payment Summary',
                          style: pw.TextStyle(
                            fontSize: 18.0,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.green800,
                          ),
                        ),
                        pw.SizedBox(height: 15.0),
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              'Total Amount:',
                              style: pw.TextStyle(
                                fontSize: 16.0,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              '₱${transaction.amount.toString()}',
                              style: pw.TextStyle(
                                fontSize: 20.0,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.green800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  pw.SizedBox(height: 30.0),
                  
                  // Footer
                  pw.Container(
                    width: double.infinity,
                    padding: pw.EdgeInsets.all(20.0),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey100,
                      borderRadius: pw.BorderRadius.circular(10.0),
                    ),
                    child: pw.Column(
                      children: [
                        pw.Text(
                          'Thank you for your payment!',
                          style: pw.TextStyle(
                            fontSize: 16.0,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.green800,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                        pw.SizedBox(height: 10.0),
                        pw.Text(
                          'This document serves as your official receipt.',
                          style: pw.TextStyle(
                            fontSize: 14.0,
                            color: PdfColors.grey700,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                        pw.SizedBox(height: 15.0),
                        pw.Text(
                          'Generated on: ${dateTimeFormat("yMMMd 'at' h:mm a", DateTime.now())}',
                          style: pw.TextStyle(
                            fontSize: 12.0,
                            color: PdfColors.grey600,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
      
      // Get application documents directory
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'transaction_${transaction.reference.id}_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final file = File('${directory.path}/$fileName');
      
      // Write PDF to file
      await file.writeAsBytes(await pdf.save());
      
      // Share the PDF
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Transaction Receipt - ${transaction.reference.id}',
        subject: 'Cemetery Payment Receipt',
      );
      
    } catch (e) {
      // Log error
      print('Error generating PDF: $e');
    }
  }

  pw.Widget _buildPDFDetailRow(String label, String value) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 15.0),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 120.0,
            child: pw.Text(
              label,
              style: pw.TextStyle(
                fontSize: 14.0,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.black,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value,
              style: pw.TextStyle(
                fontSize: 14.0,
                color: PdfColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showHideConfirmationDialog(TransactionsRecord transaction) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Icon(
                  Icons.delete_rounded,
                  color: Color(0xFFD32F2F),
                  size: 24.0,
                ),
              ),
              SizedBox(width: 12.0),
              Expanded(
                child: Text(
                  'Remove from Transaction History',
                  style: GoogleFonts.inter(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B5E20),
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to remove this transaction from your history?',
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  color: Color(0xFF424242),
                ),
              ),
              SizedBox(height: 12.0),
              Container(
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: Color(0xFFFFB74D),
                    width: 1.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transaction Details:',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE65100),
                      ),
                    ),
                    SizedBox(height: 4.0),
                    Text(
                      'ID: TXN-${transaction.tId}',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        color: Color(0xFF424242),
                      ),
                    ),
                    Text(
                      'Amount: ₱${transaction.amount}',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        color: Color(0xFF424242),
                      ),
                    ),
                    Text(
                      'Date: ${dateTimeFormat("yMMMd", transaction.transactionDate)}',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        color: Color(0xFF424242),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.0),
              Text(
                'This transaction will be removed from your transaction history but will remain in the database.',
                style: GoogleFonts.inter(
                  fontSize: 14.0,
                  color: Color(0xFF757575),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF757575),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await _hideTransaction(transaction);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFD32F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              ),
              child: Text(
                'Remove from History',
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _hideTransaction(TransactionsRecord transaction) async {
    try {
      // Update the transaction to mark it as hidden
      await transaction.reference.update({
        'isHidden': true,
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: Colors.white,
                size: 20.0,
              ),
              SizedBox(width: 12.0),
              Expanded(
                child: Text(
                  'Transaction removed from history successfully',
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: Color(0xFF4CAF50),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          margin: EdgeInsets.all(16.0),
        ),
      );
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                Icons.error_rounded,
                color: Colors.white,
                size: 20.0,
              ),
              SizedBox(width: 12.0),
              Expanded(
                child: Text(
                  'Failed to remove transaction from history. Please try again.',
                  style: GoogleFonts.inter(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: Color(0xFFD32F2F),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          margin: EdgeInsets.all(16.0),
        ),
      );
    }
  }

  // Helper method to check if transaction lists are equal
  bool _areTransactionListsEqual(List<TransactionsRecord> list1, List<TransactionsRecord> list2) {
    if (list1.length != list2.length) return false;
    for (int i = 0; i < list1.length; i++) {
      if (list1[i].reference != list2[i].reference) return false;
    }
    return true;
  }

  // Helper method to fetch and cache deceased names
  void _fetchAndCacheDeceasedNames(List<TransactionsRecord> transactions) async {
    final names = await _fetchDeceasedNames(transactions);
    if (mounted) {
      setState(() {
        _cachedDeceasedNames = names;
      });
    }
  }

}
