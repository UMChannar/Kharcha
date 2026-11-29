import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/ui/common/resume_listener.dart';
import 'package:kharcha/ui/salary/salary_confirm_screen.dart';
import 'package:kharcha/ui/salary/salary_prompt_result.dart';
import 'package:kharcha/ui/salary/salary_prompt_view_model.dart';
import 'package:provider/provider.dart';

/// Asks about pending salary months on launch and on resume.
///
/// The gate is the `home:` of the root `MaterialApp`, so it lives inside the
/// app's single root Navigator. `Navigator.of(context)` is therefore the root
/// navigator and `ModalRoute.of(context)` is the home route: it is `isCurrent`
/// only while no other route (screen, dialog or sheet) is on top, which is
/// exactly the "do not interrupt" check.
class SalaryPromptGate extends StatefulWidget {
  const SalaryPromptGate({super.key, required this.child});

  final Widget child;

  @override
  State<SalaryPromptGate> createState() => _SalaryPromptGateState();
}

class _SalaryPromptGateState extends State<SalaryPromptGate> with RouteAware {
  late final SalaryPromptViewModel _vm;
  RouteObserver<ModalRoute<Object?>>? _observer;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    _vm = SalaryPromptViewModel(
      salary: context.read<SalaryRepository>(),
      clock: context.read<Clock>(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _check();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final observer = context.read<RouteObserver<ModalRoute<Object?>>>();
    final route = ModalRoute.of(context);
    if (route != null && !identical(observer, _observer)) {
      _observer?.unsubscribe(this);
      _observer = observer..subscribe(this, route);
    }
  }

  @override
  void dispose() {
    _observer?.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    _check();
  }

  bool _isIdle() =>
      !_vm.isShowing && (ModalRoute.of(context)?.isCurrent ?? true);

  /// Prompts for pending months one after another. [_checking] keeps resume
  /// and route-pop triggers from starting a second run while one is in flight,
  /// so this loop is the only place that chains or snoozes.
  Future<void> _check() async {
    if (_checking) {
      return;
    }
    _checking = true;
    try {
      while (mounted && _isIdle()) {
        final month = await _vm.nextMonthToPrompt();
        if (month == null || !mounted || !_isIdle()) {
          return;
        }
        _vm.isShowing = true;
        final result = await Navigator.of(context).push<SalaryPromptResult>(
          MaterialPageRoute<SalaryPromptResult>(
            fullscreenDialog: true,
            builder: (_) => SalaryConfirmScreen(month: month),
          ),
        );
        _vm.isShowing = false;
        if (result == null || result == SalaryPromptResult.remindLater) {
          _vm.snoozeForSession();
          return;
        }
      }
    } finally {
      _checking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResumeListener(onResume: _check, child: widget.child);
  }
}
