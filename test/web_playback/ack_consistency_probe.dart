import 'dart:async';
import '../../lib/web_playback/bookorbit_native_progress.dart';
const m='aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
Future<void> main() async {
 for(final field in ['assetId','positionMs','capturedAt']) {
  var confirmed=0,fail=0,calls=0;
  final p=BookOrbitNativeProgress(revision:0,put:(b)async {
   calls++;return {...b,'revision':1,field:field=='positionMs'?999:field=='assetId'?'other':'2099-01-01T00:00:00Z'};
  },read:()async=>null,locate:(s)=>{'assetId':'asset','positionMs':1000},manifestRevision:()=>m,reloadManifest:()async{},newOperationId:()=>'operation',isCurrent:()=>true,onConfirmed:()=>confirmed++,onFailure:(s){if(s==422)fail++;},retryDelay:const Duration(milliseconds:5));
  p.update(1);await p.flush();await Future<void>.delayed(const Duration(milliseconds:20));p.retire();
  if(confirmed!=0||fail!=1||calls!=1)throw StateError('inconsistent $field acknowledged: confirmations=$confirmed failures=$fail calls=$calls');
 }
 print('PASS mismatched asset/position/capture acknowledgements block without confirmation/replay');
}
