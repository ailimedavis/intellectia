import 'package:flutter/material.dart';

showInfoSnackbar({
  required BuildContext context,
  required title,
  bool showOK = true,
  bool isShortDuration = false,
}) {
  _showSnackbar(
    context: context,
    title: title,
    showOK: showOK,
    color: 0,
    isShortDuration: isShortDuration,
  );
}

showSuccessSnackbar({
  required BuildContext context,
  required title,
  bool showOK = true,
  bool isShortDuration = false,
}) {
  _showSnackbar(
    context: context,
    title: title,
    showOK: showOK,
    color: 1,
    isShortDuration: isShortDuration,
  );
}

showErrorSnackbar({
  required BuildContext context,
  required title,
  bool showOK = true,
  bool isShortDuration = false,
}) {
  _showSnackbar(
    context: context,
    title: title,
    showOK: showOK,
    color: 2,
    isShortDuration: isShortDuration,
  );
}

_showSnackbar(
    {required BuildContext context,
    required title,
    required bool showOK,
    required bool isShortDuration,
    required int color}) {
  SnackBar snackBar = SnackBar(
    content: Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w700,
      ),
    ),
    duration: (isShortDuration)
        ? const Duration(seconds: 1)
        : const Duration(seconds: 2),
    backgroundColor: (color == 0)
        ? null
        : (color == 1)
            ? Colors.green[900]
            : Colors.red[900],
    action: (showOK)
        ? SnackBarAction(
            label: "OK",
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          )
        : null,
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
