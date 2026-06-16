import 'package:flutter_riverpod/legacy.dart';
import 'package:recipie_app/data/dummy_data_one.dart';

final allsabahStateProvider = StateProvider((_) => 'Allsabah' );

final dummyDataStateProvider = StateProvider((_) {
  var items = DummyDataOne.data_1 ;
  // var items = [] ;
  return items ;
});

final favoriteCousinDataStateProvider = StateProvider((_) {
  // var items = DummyDataOne.data_1 ;
  List<Map<String,dynamic>> items = [] ;
  return items ;
});
