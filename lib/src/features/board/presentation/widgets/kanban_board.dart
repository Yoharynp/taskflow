import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/features/board/presentation/providers/board_provider.dart';
import 'package:taskflow/src/features/board/presentation/widgets/board_column.dart';
import 'package:taskflow/src/shared/widgets/custom_scrollbar.dart';
class AppBreakpoints {
  static const double mobile = 600;
  static const double desktop = 1200;
  
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobile;
}

class KanbanBoard extends ConsumerStatefulWidget {
  const KanbanBoard({super.key});

  @override
  ConsumerState<KanbanBoard> createState() => _KanbanBoardState();
}

class _KanbanBoardState extends ConsumerState<KanbanBoard> {
  final ScrollController _scrollController = ScrollController();
  Timer? _autoScrollTimer;

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _stopAutoScroll() {
    _autoScrollTimer?.cancel();
  }

  @override
  Widget build(BuildContext context) {    
    final boardState = ref.watch(filteredBoardProvider);
    
    final isMobile = AppBreakpoints.isMobile(context);
    final columnWidth = isMobile ? 280.0 : AppSizes.columnWidth;
    final padding = isMobile ? AppSizes.s12 : AppSizes.s24;
    
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(padding),
          child: boardState.when(
            data: (columns) => CustomScrollbar(
              controller: _scrollController,
              axis: Axis.horizontal,
              child: SingleChildScrollView(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,                
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final column in columns) ...[                      
                      SizedBox(
                        width: columnWidth,
                        child: BoardColumn(column: column),
                      ),
                      const SizedBox(width: AppSizes.s16),
                    ],
                  ],
                ),
              ),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 50,
          child: DragTarget(
            onWillAcceptWithDetails: (details) {                
              return true;
            },
            onLeave: (_) => _stopAutoScroll(),
            builder: (_, __, ___) => const SizedBox.expand(),
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          bottom: 0,
          width: 50,
          child: DragTarget(
            onWillAcceptWithDetails: (details) {              
              return true;
            },
            onLeave: (_) => _stopAutoScroll(),
            builder: (_, __, ___) => const SizedBox.expand(),
          ),
        ),
      ],
    );
  }
}
