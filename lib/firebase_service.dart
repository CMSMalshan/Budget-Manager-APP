import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _expensesCollection = 'expenses';

  // Add a new expense
  Future<void> addExpense(Map<String, dynamic> expense) async {
    await _firestore.collection(_expensesCollection).add(expense);
  }

  // Update an existing expense
  Future<void> updateExpense(String id, Map<String, dynamic> expense) async {
    await _firestore.collection(_expensesCollection).doc(id).update(expense);
  }

  // Delete an expense
  Future<void> deleteExpense(String id) async {
    await _firestore.collection(_expensesCollection).doc(id).delete();
  }

  // Get all expenses as a stream
  Stream<QuerySnapshot> getExpensesStream() {
    return _firestore
        .collection(_expensesCollection)
        .orderBy('date', descending: true)
        .snapshots();
  }

  // Get expenses for a specific month
  Stream<QuerySnapshot> getMonthExpensesStream(DateTime month) {
    final startOfMonth = DateTime(month.year, month.month, 1);
    final endOfMonth = DateTime(month.year, month.month + 1, 0, 23, 59, 59);

    return _firestore
        .collection(_expensesCollection)
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfMonth))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(endOfMonth))
        .orderBy('date', descending: true)
        .snapshots();
  }
}
