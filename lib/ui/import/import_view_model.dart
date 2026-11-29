import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/data/import/portfolio_xlsx_parser.dart';
import 'package:kharcha/data/import/xlsx_file_picker.dart';
import 'package:kharcha/data/repositories/import_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/import_planner.dart';
import 'package:kharcha/domain/models/import_plan.dart';
import 'package:kharcha/domain/models/import_result.dart';
import 'package:kharcha/domain/models/parsed_portfolio.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/ui/import/import_stage.dart';

class ImportViewModel extends ChangeNotifier {
  ImportViewModel({
    required this._picker,
    required this._imports,
    required this._investments,
  });

  final XlsxFilePicker _picker;
  final ImportRepository _imports;
  final InvestmentRepository _investments;

  ImportStage _stage = ImportStage.idle;
  ParsedPortfolio? _parsed;
  PortfolioData _existing = PortfolioData.empty;
  ImportPlan? _plan;
  final Map<String, int?> _overrides = {};
  ImportResult? _result;
  String? _errorMessage;
  bool _isBusy = false;
  bool _disposed = false;

  ImportStage get stage => _stage;
  ImportPlan? get plan => _plan;
  PortfolioData get existing => _existing;
  List<String> get sheetsRead => _parsed?.sheetsRead ?? const [];
  ImportResult? get result => _result;
  String? get errorMessage => _errorMessage;
  bool get isBusy => _isBusy;

  Future<void> pickAndRead() async {
    if (_isBusy) {
      return;
    }
    _isBusy = true;
    try {
      final bytes = await _picker.pick();
      if (bytes == null) {
        return;
      }
      _errorMessage = null;
      _stage = ImportStage.reading;
      _notify();
      final parsed = await PortfolioXlsxParser.parseInBackground(bytes);
      if (!parsed.canImport) {
        _errorMessage = parsed.errors.isNotEmpty
            ? parsed.errors.first
            : 'No holdings were found in this file.';
        _stage = ImportStage.idle;
        return;
      }
      _existing = await _investments.getPortfolioData();
      _parsed = parsed;
      _overrides.clear();
      _plan = ImportPlanner.plan(parsed, _existing);
      _stage = ImportStage.preview;
    } catch (e) {
      _errorMessage = userMessage(e);
      _stage = ImportStage.idle;
    } finally {
      _isBusy = false;
      _notify();
    }
  }

  void setTarget(String fileHoldingName, int? holdingId) {
    final parsed = _parsed;
    if (parsed == null) {
      return;
    }
    _overrides[fileHoldingName] = holdingId;
    _plan = ImportPlanner.plan(parsed, _existing, overrides: _overrides);
    _notify();
  }

  Future<void> confirmImport() async {
    final plan = _plan;
    if (_isBusy || plan == null) {
      return;
    }
    _isBusy = true;
    _errorMessage = null;
    _stage = ImportStage.importing;
    _notify();
    try {
      _result = await _imports.apply(plan);
      _stage = ImportStage.done;
    } catch (e) {
      _errorMessage = userMessage(e);
      _stage = ImportStage.preview;
    } finally {
      _isBusy = false;
      _notify();
    }
  }

  void reset() {
    _stage = ImportStage.idle;
    _parsed = null;
    _plan = null;
    _result = null;
    _errorMessage = null;
    _overrides.clear();
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
