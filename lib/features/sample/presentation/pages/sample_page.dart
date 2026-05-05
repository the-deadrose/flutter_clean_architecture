import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../bloc/sample_bloc.dart';
import '../widgets/sample_list_item.dart';

class SamplePage extends StatelessWidget {
  const SamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sample')),
      body: BlocBuilder<SampleBloc, SampleState>(
        builder: (context, state) {
          return switch (state) {
            SampleInitial() => const SizedBox.shrink(),
            SampleLoading() => const LoadingView(),
            SampleLoaded(:final items) => items.isEmpty
                ? const Center(child: Text('No data available'))
                : RefreshIndicator(
                    onRefresh: () async {
                      context.read<SampleBloc>().add(const SampleRefreshRequested());
                    },
                    child: ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) => SampleListItem(entity: items[index]),
                    ),
                  ),
            SampleError(:final message) => ErrorView(
                message: message,
                onRetry: () => context.read<SampleBloc>().add(const SampleLoadRequested()),
              ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<SampleBloc>().add(const SampleRefreshRequested()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}