import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/providers/loading_text_provider.dart';
class LoadingText extends StatefulWidget {
  const LoadingText({super.key});
  @override
  State<LoadingText> createState() => _LoadingTextState();
}
class _LoadingTextState extends State<LoadingText> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      // ignore: use_build_context_synchronously
      context.read<LoadingTextProvider>().start();
    });
  }
  @override
  Widget build(BuildContext context) {
    final dots = context.watch<LoadingTextProvider>().dots;

    return Text(
      'Loading${'.' * dots}',
      style: Theme.of(context).textTheme.bodySmall,
    );
  }

  @override
  void dispose() {
    context.read<LoadingTextProvider>().stop();
    super.dispose();
  }
}
