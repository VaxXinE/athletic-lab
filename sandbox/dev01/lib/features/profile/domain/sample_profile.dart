/// Synthetic goal interests, not an approved change to goal priority or training.
enum FixtureGoal { adherence, recoverySport, hypertrophyStrength, powerSkill }
String fixtureGoalLabel(FixtureGoal goal) => switch(goal) {
  FixtureGoal.adherence => 'Konsistensi & waktu',
  FixtureGoal.recoverySport => 'Pemulihan & voli',
  FixtureGoal.hypertrophyStrength => 'Hipertrofi & kekuatan',
  FixtureGoal.powerSkill => 'Power & skill (opsional)',
};
class SampleProfile {
  static const timeChoices = [30,60,90]; // Examples only, not recommended budgets.
  int? _minutes;
  FixtureGoal? _interest;
  int _revision=0;
  int? get minutes=>_minutes;
  FixtureGoal? get interest=>_interest;
  int get revision=>_revision;
  bool setMinutes(int? minutes){
    if(minutes!=null&&!timeChoices.contains(minutes))return false;
    if(_minutes!=minutes){_minutes=minutes;_revision++;}
    return true;
  }
  void setInterest(FixtureGoal? value){
    if(_interest!=value){_interest=value;_revision++;}
  }
  void clear(){_minutes=null;_interest=null;_revision++;}
}
