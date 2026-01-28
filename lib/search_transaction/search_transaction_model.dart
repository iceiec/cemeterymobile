import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'search_transaction_widget.dart' show SearchTransactionWidget;
import 'package:flutter/material.dart';

class SearchTransactionModel extends FlutterFlowModel<SearchTransactionWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  // State field(s) for filtering
  String selectedMonth = 'All';
  String selectedDeceased = 'Deceased Names';
  String searchQuery = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }

  // Method to filter transactions
  List<TransactionsRecord> filterTransactions(List<TransactionsRecord> transactions, Map<String, String> deceasedNames) {
    List<TransactionsRecord> filtered = transactions;

    // First, filter out hidden transactions
    filtered = filtered.where((transaction) => !transaction.isHidden).toList();

    // Filter by month
    if (selectedMonth != 'All') {
      int monthIndex = _getMonthIndex(selectedMonth);
      filtered = filtered.where((transaction) {
        return transaction.transactionDate?.month == monthIndex;
      }).toList();
    }

    // Filter by deceased
    if (selectedDeceased != 'Deceased Names') {
      filtered = filtered.where((transaction) {
        final deceasedName = deceasedNames[transaction.loc] ?? '';
        return deceasedName == selectedDeceased;
      }).toList();
    }

    // Filter by search query (includes deceased name)
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((transaction) {
        final query = searchQuery.toLowerCase();
        final deceasedName = deceasedNames[transaction.loc] ?? '';
        return transaction.tId.toLowerCase().contains(query) ||
               transaction.paymenttype.toLowerCase().contains(query) ||
               transaction.type.toLowerCase().contains(query) ||
               transaction.loc.toLowerCase().contains(query) ||
               transaction.amount.toString().contains(query) ||
               deceasedName.toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  int _getMonthIndex(String monthName) {
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months.indexOf(monthName) + 1;
  }

  List<String> getMonthOptions() {
    return [
      'All',
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
  }

  List<String> getDeceasedOptions(Map<String, String> deceasedNames) {
    // Get unique deceased names from the map
    Set<String> uniqueNames = deceasedNames.values.where((name) => name.isNotEmpty && name != 'Not specified').toSet();
    List<String> sortedNames = uniqueNames.toList()..sort();
    return ['Deceased Names', ...sortedNames];
  }
}
