import 'dart:async';
import '../../lib/web_playback/bookorbit_native_progress.dart';
void check(bool value, String label) { if (!value) throw StateError(label); }
const manifest = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
Map<String,dynamic> state(int revision, {String at='2026-01-01T00:00:00Z'}) => {'revision':revision,'assetId':'asset1','positionMs':1000,'capturedAt':at,'manifestRevision':manifest};
Future<void> main() async {
  var count=0;
  Future<void> test(String name, Future<void> Function() body) async {await body();count++;print('PASS $name');}
  BookOrbitNativeProgress make(Future<dynamic> Function(Map<String,dynamic>) put, {Future<dynamic> Function()? read, bool Function()? current, Future<void> Function()? reload, String Function()? revision}) => BookOrbitNativeProgress(revision:0,put:(body) async {
      final ack = await put(body);
      // Original synthetic success DTOs used fixed placeholder position/time.
      // Return a real-shaped ack for this request; malformed ack fixture stays malformed.
      return ack is Map<String,dynamic> && ack.containsKey('assetId')
          ? {...ack,'assetId':body['assetId'],'positionMs':body['positionMs'],'capturedAt':body['capturedAt']}
          : ack;
    },read:read??()async=>null,
    locate:(s)=>{'assetId':s>=10?'asset2':'asset1','positionMs':((s>=10?s-10:s)*1000).round().clamp(0,10000)},
    manifestRevision:revision??()=>manifest,reloadManifest:reload??()async{},newOperationId:()=> '00000000-0000-4000-8000-000000000001',isCurrent:current??()=>true,retryDelay:const Duration(milliseconds:10));
  await test('same paused position retains uncertain operation identity',()async{
    final calls=<Map<String,dynamic>>[];
    final p=make((b)async{calls.add(b);if(calls.length==1)throw StateError('lost');return state(1);});
    p.update(3,capturedAt:DateTime.parse('2026-01-01T00:00:00Z'));await p.flush();
    p.update(3,capturedAt:DateTime.parse('2026-01-01T00:00:01Z'));await p.flush();p.retire();
    check(calls[0].toString()==calls[1].toString(),'same sample changed uncertain mutation');
  });
  await test('healthy cached CAS and multipart milliseconds',()async{
    final calls=<Map<String,dynamic>>[];var gets=0;
    final p=make((b)async{calls.add(b);return state(calls.length);},read:()async{gets++;return null;});
    p.update(2);await p.flush();p.update(12.345);await p.flush();p.retire();
    check(gets==0&&calls.length==2&&calls[1]['baseRevision']==1&&calls[1]['assetId']=='asset2'&&calls[1]['positionMs']==2345,'healthy/mapping');
  });
  await test('response loss automatic stable retry once',()async{
    final calls=<Map<String,dynamic>>[];var mutations=0;String? receipt;
    final p=make((b)async{calls.add(b);if(receipt!=b['operationId']){receipt=b['operationId'];mutations++;throw StateError('response lost');}return state(1);});
    p.update(2);await p.flush();await Future<void>.delayed(const Duration(milliseconds:35));p.retire();
    check(calls.length==2&&mutations==1&&calls[0].toString()==calls[1].toString(),'stable dedup replay');
  });
  await test('repeated network drops recover without manual action',()async{
    var n=0;final p=make((b)async{if(++n<4)throw StateError('drop');return state(1);});
    p.update(3);await p.flush();await Future<void>.delayed(const Duration(milliseconds:65));
    check(n==4&&!p.dirty&&p.revision==1,'automatic recovery');p.retire();
  });
  await test('409 local newer reloads revision without changing media',()async{
    final calls=<Map<String,dynamic>>[];var gets=0;
    final p=make((b)async{calls.add(b);if(calls.length==1)throw const BookOrbitProgressHttp(409);return state(5);},read:()async{gets++;return state(4);});
    p.update(3,capturedAt:DateTime.parse('2026-01-02T00:00:00Z'));await p.flush();await p.flush();p.retire();
    check(gets==1&&calls[1]['baseRevision']==4&&calls[0]['operationId']==calls[1]['operationId'],'conflict newer');
  });
  await test('409 newer server settles local captured write',()async{
    var n=0;final p=make((b)async{n++;throw const BookOrbitProgressHttp(409);},read:()async=>state(4,at:'2026-01-03T00:00:00Z'));
    p.update(3,capturedAt:DateTime.parse('2026-01-02T00:00:00Z'));await p.flush();await p.flush();p.retire();check(n==1&&!p.dirty,'server wins');
  });
  await test('single flight coalesces latest without old ack erasing it',()async{
    var n=0;final held=Completer<dynamic>();final calls=<Map<String,dynamic>>[];
    final p=make((b)async{calls.add(b);if (++n==1) return await held.future; return state(2);});
    p.update(1);final f=p.flush();p.update(4);unawaited(p.flush());check(n==1,'overlap');held.complete(state(1));await f;await p.flush();p.retire();check(n==2&&calls[1]['positionMs']==4000,'latest n=$n calls=$calls status=${p.lastStatus}');
  });
  await test('retired late PUT cannot update or retry',()async{
    var n=0;final held=Completer<dynamic>();final p=make((b){n++;return held.future;});p.update(1);final f=p.flush();p.retire();held.complete(state(1));await f;await Future<void>.delayed(const Duration(milliseconds:25));check(n==1&&p.revision==0,'late PUT');
  });
  await test('retired late conflict GET cannot seed owner',()async{
    var active=true,n=0;final held=Completer<dynamic>();final p=make((b)async{n++;throw const BookOrbitProgressHttp(409);},read:()=>held.future,current:()=>active);
    p.update(1);final f=p.flush();await Future<void>.delayed(Duration.zero);active=false;held.complete(state(8));await f;p.retire();check(n==1&&p.revision==0,'late GET');
  });
  await test('malformed ack quarantines without retry',()async{
    var n=0;final p=make((b)async{n++;return {'revision':1};});p.update(1);await p.flush();await Future<void>.delayed(const Duration(milliseconds:25));p.retire();check(n==1&&p.lastStatus==422,'invalid ack');
  });
  await test('401 stops writes but not media',()async{
    var n=0;final p=make((b)async{n++;throw const BookOrbitProgressHttp(401);});p.update(1);await p.flush();p.update(2);await p.flush();p.retire();check(n==1,'authority');
  });
  await test('412 unchanged reload never resends stale manifest',()async{
    var n=0,reloads=0;final p=make((b)async{n++;throw const BookOrbitProgressHttp(412);},reload:()async{reloads++;});p.update(1);await p.flush();await Future<void>.delayed(const Duration(milliseconds:35));p.retire();check(n==1&&reloads>1,'stale PUT repeated: $n');
  });
  print('PASS $count native protocol cases (synthetic transport/receipt fixture)');
}
