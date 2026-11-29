import 'package:kharcha/core/money/basis_points.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_rule_target.dart';
import 'package:kharcha/domain/models/allocation_targets.dart';
import 'package:kharcha/domain/models/salary_draft.dart';
import 'package:kharcha/domain/models/salary_draft_line.dart';

class AllocationCalculator {
  const AllocationCalculator._();

  static int amountFor({
    required AllocationAmountType type,
    required int? fixedPaisa,
    required int? basisPoints,
    required int? salaryPaisa,
  }) {
    return switch (type) {
      AllocationAmountType.fixed => fixedPaisa ?? 0,
      AllocationAmountType.percentOfSalary => BasisPoints.applyTo(
        salaryPaisa ?? 0,
        basisPoints ?? 0,
      ),
    };
  }

  static SalaryDraft buildDraft({
    required YearMonth month,
    required DateTime salaryDate,
    required int? salaryPaisa,
    required List<AllocationRule> rules,
    required AllocationTargets targets,
  }) {
    final active = rules.where((r) => r.active).toList()
      ..sort((a, b) {
        final byKind = a.kind.index.compareTo(b.kind.index);
        if (byKind != 0) {
          return byKind;
        }
        final byOrder = a.sortOrder.compareTo(b.sortOrder);
        return byOrder != 0 ? byOrder : a.id.compareTo(b.id);
      });
    return SalaryDraft(
      month: month,
      salaryDate: salaryDate,
      salaryPaisa: salaryPaisa,
      lines: [
        for (final rule in active)
          _line(rule, salaryPaisa: salaryPaisa, targets: targets),
      ],
    );
  }

  static SalaryDraftLine _line(
    AllocationRule rule, {
    required int? salaryPaisa,
    required AllocationTargets targets,
  }) {
    final targetId = rule.targetId;
    final label = targetId == null
        ? null
        : targets.labelFor(rule.kind, targetId);
    return SalaryDraftLine(
      ruleId: rule.id,
      name: rule.name,
      kind: rule.kind,
      targetId: targetId ?? 0,
      targetLabel: label,
      percentBasisPoints:
          rule.amountType == AllocationAmountType.percentOfSalary
          ? rule.percentBasisPoints
          : null,
      amountPaisa: amountFor(
        type: rule.amountType,
        fixedPaisa: rule.fixedAmountPaisa,
        basisPoints: rule.percentBasisPoints,
        salaryPaisa: salaryPaisa,
      ),
      included: label != null,
    );
  }

  static SalaryDraft withSalary(SalaryDraft draft, int? salaryPaisa) {
    return SalaryDraft(
      month: draft.month,
      salaryDate: draft.salaryDate,
      salaryPaisa: salaryPaisa,
      lines: [
        for (final line in draft.lines)
          if (line.percentBasisPoints != null && !line.manuallyEdited)
            line.copyWith(
              amountPaisa: BasisPoints.applyTo(
                salaryPaisa ?? 0,
                line.percentBasisPoints!,
              ),
            )
          else
            line,
      ],
    );
  }

  static SalaryDraft withLineAmount(SalaryDraft draft, int index, int paisa) {
    return _replace(
      draft,
      index,
      (l) => l.copyWith(amountPaisa: paisa, manuallyEdited: true),
    );
  }

  static SalaryDraft withLineIncluded(
    SalaryDraft draft,
    int index,
    bool included,
  ) {
    return _replace(draft, index, (l) => l.copyWith(included: included));
  }

  static SalaryDraft _replace(
    SalaryDraft draft,
    int index,
    SalaryDraftLine Function(SalaryDraftLine) change,
  ) {
    final lines = [...draft.lines];
    lines[index] = change(lines[index]);
    return draft.copyWith(lines: lines);
  }

  static List<String> validate(SalaryDraft draft) {
    final problems = <String>[];
    final salary = draft.salaryPaisa;
    if (salary == null || salary <= 0) {
      problems.add("Enter this month's salary");
    }
    final included = draft.lines.where((l) => l.included);
    for (final line in included) {
      if (!line.targetAvailable) {
        problems.add(
          '"${line.name}" points to something that was removed. '
          'Edit the rule or untick it.',
        );
      }
    }
    for (final line in included) {
      if (line.amountPaisa <= 0) {
        problems.add('Enter an amount for "${line.name}" or untick it');
      }
    }
    if (salary != null && draft.allocatedPaisa > salary) {
      problems.add(
        'Allocations are '
        '${MoneyFormatter.format(draft.allocatedPaisa - salary)} '
        'more than the salary',
      );
    }
    return problems;
  }
}
