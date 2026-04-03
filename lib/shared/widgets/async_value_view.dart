import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/shared/widgets/app_loading_indicator.dart';

class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    super.key,
    required this.value,
    required this.data,
    this.loadingLabel,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      loading: () => Center(
        child: AppLoadingIndicator(label: loadingLabel),
      ),
      error: (error, _) => Center(
        child: Text(error.toString(), textAlign: TextAlign.center),
      ),
    );
  }
}
