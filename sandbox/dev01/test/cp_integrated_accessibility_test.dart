import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/app_shell.dart';
import 'package:athletic_lab_dev01/app/navigation/context_registry.dart';
import 'package:athletic_lab_dev01/app/navigation/context_specimen.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/core/design/app_theme.dart';
import 'package:athletic_lab_dev01/core/design/lab_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Real coordinator paths, not production auth or real device verification.
Map<String, PreviewNavigation> contexts() {
  final out = <String,PreviewNavigation>{};
  void keep(PreviewNavigation n) { out[n.current]=n; }
  for(final root in [PreviewRoot.boot,PreviewRoot.locked,PreviewRoot.recovery,PreviewRoot.maintenance]){
    final n=PreviewNavigation();if(root!=PreviewRoot.boot)n.enterRoot(root);keep(n);
  }
  keep(PreviewNavigation()..openHelp());
  for(var i=0;i<3;i++){
    final n=PreviewNavigation()..beginSetup();
    for(var j=0;j<i;j++){n.nextSetup();}
    keep(n);
  }
  for(final branch in AppSection.values){
    final paths=<List<String>>[[]];
    final visited=<String>{};
    while(paths.isNotEmpty){
      final path=paths.removeAt(0);
      final n=PreviewNavigation()..openReadyFixture()..select(branch);
      if(branch==AppSection.workout){
        n.startOrResume();n.open('session-actions');n.finishFixture();n.back();
      }
      if(!path.every(n.open))continue;
      if(!visited.add(n.current))continue;
      keep(n);
      for(final id in labContexts[n.current]!.links){if(!visited.contains(id))paths.add([...path,id]);}
    }
  }
  for(final route in ['active','set-entry','rest','session-actions']){
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    if(route!='active')n.open(route);
    keep(n);
  }
  return out;
}
void main(){
  test('every IA key has a legal synthetic navigation specimen',(){
    expect(contexts().keys.toSet(),labContexts.keys.toSet());
    final n=PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    expect(n.canOpen('summary'),isFalse);expect(n.open('summary'),isFalse);
    n.startOrResume();n.open('rest');n.startRest(0);n.back();
    expect(n.rest.remainingAt(1000),isNull);
  });
  testWidgets('all non-root context surfaces at narrow large text and regular width, both themes',(tester)async{
    final all=contexts();
    final roots=PreviewNavigation.roots.values.toSet();
    expect(all.length,45);
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio=1;
    for(final brightness in Brightness.values){
      for(final spec in [(320.0,2.0),(390.0,1.0),(768.0,2.0)]){
        tester.view.physicalSize=Size(spec.$1,844);
        for(final entry in all.entries.where((e)=>!roots.contains(e.key))){
          await tester.pumpWidget(MaterialApp(
            key:ValueKey('${entry.key}-${brightness.name}-${spec.$1}'),
            theme:AppTheme.build(brightness),
            builder:(context,child)=>MediaQuery(data:MediaQuery.of(context).copyWith(textScaler:TextScaler.linear(spec.$2)),child:child!),
            home:Scaffold(body:ContextSpecimen(nav:entry.value,change:(callback){},now:()=>0)),
          ));
          await tester.pump();
          expect(find.text(labContexts[entry.key]!.label),findsWidgets,reason:entry.key);
          expect(tester.takeException(),isNull,reason:'${entry.key} ${brightness.name} ${spec.$1}');
        }
      }
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('five shell branches retain readable labels at large text, no overflow',(tester)async{
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio=1;tester.view.physicalSize=const Size(320,844);
    for(final brightness in Brightness.values){
      await tester.pumpWidget(MaterialApp(key:ValueKey(brightness),theme:AppTheme.build(brightness),
        builder:(context,child)=>MediaQuery(data:MediaQuery.of(context).copyWith(textScaler:TextScaler.linear(2)),child:child!),
        home:AppShell(themeMode:ThemeMode.system,onThemeChanged:(_){})));
      final ready=find.text('Buka contoh siap');
      await tester.ensureVisible(ready);await tester.tap(ready);await tester.pumpAndSettle();
      for(final label in ['Program','Latihan','Progres','Profil','Beranda']){
        final finder=find.widgetWithText(TextButton,label);
        await tester.tap(finder);await tester.pumpAndSettle();
        expect(tester.takeException(),isNull,reason:label);
      }
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('root branches render at the same six viewport/theme combinations as nested contexts',(tester)async{
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio=1;
    for(final brightness in Brightness.values){
      for(final spec in [(320.0,2.0),(390.0,1.0),(768.0,2.0)]){
        tester.view.physicalSize=Size(spec.$1,844);
        await tester.pumpWidget(MaterialApp(key:ValueKey('${brightness.name}-${spec.$1}'),
          theme:AppTheme.build(brightness),
          builder:(context,child)=>MediaQuery(data:MediaQuery.of(context).copyWith(textScaler:TextScaler.linear(spec.$2)),child:child!),
          home:AppShell(themeMode:ThemeMode.system,onThemeChanged:(_){})));
        final ready=find.text('Buka contoh siap');
        await tester.ensureVisible(ready);await tester.tap(ready);await tester.pumpAndSettle();
        for(final entry in const {'Program':'Program latihan','Latihan':'Latihan — preview','Progres':'Progres — preview','Profil':'Profil — preview','Beranda':'Hari ini'}.entries){
          await tester.tap(find.text(entry.key));await tester.pumpAndSettle();
          expect(find.text(entry.value),findsOneWidget);
          expect(tester.takeException(),isNull,reason:'${entry.key} ${brightness.name} ${spec.$1}');
        }
      }
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('large text selection wraps long label and reports chosen value',(tester)async{
    addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio=1;tester.view.physicalSize=const Size(320,844);
    String? picked;
    await tester.pumpWidget(MaterialApp(builder:(context,child)=>MediaQuery(
      data:MediaQuery.of(context).copyWith(textScaler:TextScaler.linear(2)),child:child!),
      home:Scaffold(body:LabSelection<String>(label:'Pilih slot',selected:null,
        options:const {'row':'Supported One-Arm DB Row · Set 2'},onSelected:(v)=>picked=v))));
    expect(find.byType(OutlinedButton),findsOneWidget);
    await tester.tap(find.byType(OutlinedButton));expect(picked,'row');
    expect(tester.takeException(),isNull);
  });
}
