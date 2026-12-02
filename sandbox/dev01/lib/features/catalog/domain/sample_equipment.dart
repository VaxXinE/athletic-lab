/// Synthetic component arithmetic, not a solver, rating verification or clearance.
enum FixtureRatingBasis { unknown, totalMass, addedMass }
enum FixtureGearFact { handle, collar, plate }
class SampleEquipment {
  static const choices = <FixtureGearFact,List<int>>{
    FixtureGearFact.handle: [1000,1500],
    FixtureGearFact.collar: [100,200],
    FixtureGearFact.plate: [500,1000],
  };
  final _masses = <FixtureGearFact,int?>{};
  int? mass(FixtureGearFact fact) => _masses[fact];
  int? _plateCount;
  int? get plateCount => _plateCount;
  bool setPlateCount(int? value) {
    if(value!=null&&!const [0,2,4,8].contains(value))return false;
    if(_plateCount!=value){_plateCount=value;_revision++;}return true;
  }
  // One homogeneous plate lot; arithmetic availability only, not fit/clearance.
  bool? platesEnough({required bool twoHandles}) {
    if(_pairs==null||_plateCount==null)return null;
    return _plateCount! >= _pairs!*2*(twoHandles?2:1);
  }
  int? _pairs;
  int? get pairs => _pairs;
  FixtureRatingBasis _basis = FixtureRatingBasis.unknown;
  FixtureRatingBasis get basis => _basis;
  int _revision = 0;
  int get revision => _revision;
  bool setMass(FixtureGearFact fact, int? value) {
    if(value != null && !choices[fact]!.contains(value)) return false;
    if(mass(fact)==value) return true;
    _masses[fact]=value; _revision++; return true;
  }
  bool setPairs(int? value) {
    if(value != null && !const [0,1,2].contains(value)) return false;
    if(_pairs!=value){_pairs=value;_revision++;} return true;
  }
  void setBasis(FixtureRatingBasis value) {
    if(_basis!=value){_basis=value;_revision++;}
  }
  /// One handle + two collars + one plate per side per pair.
  /// Zero pairs does not need a plate mass. Unknown required fact -> null.
  int? get assembledGrams {
    final handle=mass(FixtureGearFact.handle), collar=mass(FixtureGearFact.collar),
      plate=mass(FixtureGearFact.plate), pairs=_pairs;
    if(handle==null || collar==null || pairs==null || (pairs>0 && plate==null)) return null;
    return handle+2*collar+2*pairs*(plate??0);
  }
  bool get canPrescribe => false;
  void clear(){_masses.clear();_pairs=null;_plateCount=null;_basis=FixtureRatingBasis.unknown;_revision++;}
}
