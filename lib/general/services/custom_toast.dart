import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class CToast {
  static void warning({
    required String msg,
  }) {
    toastification.show(
      type: ToastificationType.warning,
      title: Text(
        msg,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 300),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      // primaryColor: Colors.amber.shade200,
      // backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      showProgressBar: false,
    );
  }

  static void success({
    required String msg,
  }) {
    toastification.show(
      type: ToastificationType.success,
      title: Text(
        msg,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 300),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },

      // backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      showProgressBar: false,
    );
  }

  static void info({
    required String msg,
  }) {
    toastification.show(
      type: ToastificationType.info,
      title: Text(
        msg,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 300),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      // backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      showProgressBar: false,
    );
  }

  static void error({
    required String msg,
  }) {
    final String displayMsg = _mapToFriendlyNetworkMessage(msg);
    toastification.show(
      type: ToastificationType.error,
      title: Text(
        displayMsg,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 300),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      // primaryColor: Colors.red.shade400,
      // backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      showProgressBar: false,
    );
  }
}

String _mapToFriendlyNetworkMessage(String originalMessage) {
  final String lower = originalMessage.toLowerCase();
  const List<String> networkIndicators = [
    'service is currently unavailable',
    'service_not_available',
    'service not available',
    'network_error',
    'socketexception',
    'failed host lookup',
    'timed out',
    'timeout',
    'network is unreachable',
    'handshake error',
    'connection refused',
    'connection reset',
    'network request failed',
    'internet connection',
  ];

  for (final String indicator in networkIndicators) {
    if (lower.replaceAll(' ', '').contains(indicator.replaceAll(' ', ''))) {
      return 'Slow network, please connect network';
    }
  }
  return originalMessage;
}
