import 'dart:async';
import '../../lib/web_playback/progress_failure.dart';
import '../../lib/web_playback/web_playback_session.dart';
void check(bool value, String label) { if (!value) throw StateError(label); }
Future<void> main() async {
  var count = 0;
  for (final pair in <(int,String,String?)>[(504,'{}','read-http'),(401,'{}','read-http'),(200,'{','read-invalid-json'),(200,'{}','read-invalid-progress'),(404,'{}',null)]) {
    try { final row = parseWebProgress(pair.$1, pair.$2); check(pair.$3 == null && row == null, 'only404'); }
    on WebProgressReadException catch(e) { check(e.reason == pair.$3 && e.status == pair.$1, 'classification'); }
    count++;
  }
  final valid = '{"currentTime":20,"duration":240,"isFinished":false}';
  check(parseWebProgress(200, valid)!['currentTime'] == 20, 'valid'); count++;
  for(final reason in ['read-http','read-timeout','read-transport','read-invalid-json','read-invalid-progress']) {
    var writes=0;
    final s=WebPlaybackSession(clock:()=>Duration.zero,readProgress:() async=>throw WebProgressReadException(reason:reason,status:reason=='read-http'?504:null), send:(p,t)async{writes++;return 200;});
    await s.checkpoint(force:true); await s.checkpoint(force:true);
    check(s.failureReason==reason && writes==0 && s.recoveryRequired,'session-$reason');count++;
  }
  for(final status in [504,null,404]) {
    var writes=0;
    final s=WebPlaybackSession(clock:()=>Duration.zero,send:(p,t)async{writes++;return status;});
    await s.checkpoint(force:true);await s.checkpoint(force:true);
    check(s.failureReason==(status==null?'write-unconfirmed':'write-http')&&s.failureStatus==status&&writes==1,'write');count++;
  }
  final s=WebPlaybackSession(clock:()=>Duration.zero,serverPosition:20,readProgress:()async=>{'currentTime':10},send:(p,t)async=>throw StateError('must not write'));
  await s.checkpoint(force:true);check(s.failureReason=='server-position-changed'&&s.failureStatus==409,'rewind');count++;
  final read = Completer<Map<String,dynamic>?>();var writes=0;
  final retired=WebPlaybackSession(clock:()=>Duration.zero,readProgress:()=>read.future,send:(p,t)async{writes++;return 200;});
  final flight=retired.checkpoint(force:true);retired.retire();read.complete({'currentTime':0});await flight;
  check(writes==0,'retired pending read cannot write');count++;
  final delayed=Completer<Map<String,dynamic>?>();
  final queued=WebPlaybackSession(clock:()=>Duration.zero,readProgress:()=>delayed.future,send:(p,t)async{writes++;return 200;});
  final first=queued.checkpoint(force:true);final second=queued.checkpoint(force:true);
  delayed.completeError(const WebProgressReadException(reason:'read-http',status:401));await first;await second;
  check(queued.failureReason=='read-http'&&queued.failureStatus==401&&writes==0,'first cause survives queued checkpoint');count++;
  for(final n in [0,99,600,999]){check(WebProgressReadException(status:n).status==null,'bounded status');count++;}
  print('PASS $count classification/session cases');
}
