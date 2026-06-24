import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/legacy.dart';

final should_i_activate_blure = StateProvider<bool>((ref) => false);

// class one extends StateNotifier<AsyncValue<List<bool>>>{
//   one():super(AsyncValue.loading())
// }
