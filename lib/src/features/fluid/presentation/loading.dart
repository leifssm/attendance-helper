import 'package:attendance_helper/src/components/info_card.dart';
import 'package:attendance_helper/src/features/fluid/domain/fluid.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

typedef SuccessfulComponentBuilder<T> = Widget Function(T value);
typedef ComponentBuilder = Widget Function();
typedef ErrorComponentBuilder =
    Widget Function(Object error, StackTrace? stackTrace);

Widget _defaultLoadingBuilder() {
  return const Center(child: CircularProgressIndicator());
}

Widget _defaultErrorBuilder(Object error, StackTrace? stackTrace) {
  return InfoCard.error(error.toString());
}

class Loading<T> extends StatelessWidget {
  static final logger = Logger();

  final Rx<Fluid<T>> value;
  final SuccessfulComponentBuilder<T> builder;
  final ComponentBuilder loadingBuilder;
  final ComponentBuilder waitingBuilder;
  final ErrorComponentBuilder errorBuilder;
  final bool showOnlySuccess;

  const Loading({
    super.key,
    required this.value,
    required this.builder,
    this.showOnlySuccess = false,
    this.errorBuilder = _defaultErrorBuilder,
    this.loadingBuilder = _defaultLoadingBuilder,
    this.waitingBuilder = Loading.empty,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (value.value.isError) {
        logger.e(
          'Error in Loading widget',
          error: value.error,
          stackTrace: value.stackTrace,
        );
      }
      if (showOnlySuccess && !value.isSuccess) {
        return Loading.empty();
      }
      return switch (value.value.status) {
        FluidStatus.success => builder(value.value.successGet),
        FluidStatus.loading => loadingBuilder(),
        FluidStatus.waiting => waitingBuilder(),
        FluidStatus.error => errorBuilder(value.error!, value.stackTrace),
      };
    });
  }

  static Widget empty() {
    return const SizedBox.shrink();
  }
}
