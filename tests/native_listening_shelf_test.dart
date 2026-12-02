import '../lib/services/native_listening_shelf.dart';
void main() {
  void check(bool v,String label){if(!v)throw StateError(label);print('PASS $label');}
  final old={'id':1,'libraryId':7,'title':'Old listened now','addedAt':1};
  final newBook={'id':2,'libraryId':7,'title':'New listened earlier','addedAt':999};
  final foreign={'id':3,'libraryId':8,'title':'Other library'};
  check(nativeListeningCards({'books':[foreign,old,newBook],'total':3},'7',2).map((c)=>c['id']).join(',')=='1,2','native order preserved after library filtering before limit');
  check(nativeListeningCards({'books':[old,old,newBook],'total':3},'7',50).length==2,'dedupe without reordering');
  check(nativeListeningCards({'books':[],'total':0},'7',50).isEmpty,'empty');
  check(nativeListeningCards({'books':[foreign],'total':1},'7',50).isEmpty,'no foreign library');
  check(nativeListeningCards({'books':[old,{'id':4},newBook],'total':3},'7',50).length==2,'missing library excluded');
  for(final invalid in <Map<String,dynamic>>[{}, {'books':null}, {'books':{}}, {'books':[true]}, {'books':[],'total':-1}]){
    var failed=false;try{nativeListeningCards(invalid,'7',50);}catch(_){failed=true;}check(failed,'malformed native response rejected $invalid');
  }
}
