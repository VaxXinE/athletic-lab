import '../../workout/domain/training_values.dart';

/// Optional synthetic observations; not a user profile or progression signal.
class BodyMassEntry {
  const BodyMassEntry(this.sequence, this.grams);
  final int sequence, grams;
}
class SampleBodyMass {
  final _entries = <BodyMassEntry>[];
  String? _draft;
  List<BodyMassEntry> get entries => List.unmodifiable(_entries);
  BigInt? get latestDeltaGrams => _entries.length<2?null:
      BigInt.from(_entries.last.grams)-BigInt.from(_entries[_entries.length-2].grams);
  bool get pending => _draft != null;
  String get draft => _draft ?? '';
  bool prepare() {
    if(pending)return false;
    _draft='';return true;
  }
  bool edit(String value) {
    if(!pending || value.length>16)return false;
    _draft=value;return true;
  }
  bool capture() {
    if(!pending)return false;
    final grams=parseWhole(draft);
    // Positive mass representation only; no clinical bounds or target.
    if(grams==null || grams==0)return false;
    _entries.add(BodyMassEntry(_entries.length+1,grams));
    _draft=null;return true;
  }
  bool cancel() {
    if(!pending)return false;
    _draft=null;return true;
  }
  void clear(){_entries.clear();_draft=null;}
}
