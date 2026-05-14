import 'package:flutter/widgets.dart';
import 'package:rxdart/rxdart.dart';

class BehaviorSubjectBuilder<T> extends StatelessWidget {
  final BehaviorSubject<T> subject;
  final AsyncWidgetBuilder<T> builder;
  final T? initialData;

  const BehaviorSubjectBuilder({
    super.key,
    required this.subject,
    required this.builder,
    this.initialData,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<T>(
      stream: subject.stream,
      initialData: subject.valueOrNull ?? initialData,
      builder: builder,
    );
  }
}
