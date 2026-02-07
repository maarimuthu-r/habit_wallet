import 'package:flutter/material.dart';
import 'package:habit_wallet/presentation/transactions/transaction_detail.dart';

class DeepLinkHandler {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? "");

    if (uri.pathSegments.length == 2 && uri.pathSegments.first == "tx") {
      final id = uri.pathSegments[1];
      return MaterialPageRoute(
        builder: (_) => TransactionDetailScreen(transactionId: id),
      );
    }
    return null;
  }
}
