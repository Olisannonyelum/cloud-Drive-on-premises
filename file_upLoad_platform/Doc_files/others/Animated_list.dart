// // import 'package:flutter/material.dart';
// // import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// // class Animated_List extends StatefulWidget {
// //   const Animated_List({super.key});

// //   @override
// //   State<Animated_List> createState() => _Animated_ListState();
// // }

// // class _Animated_ListState extends State<Animated_List> {
// //   List _Items = ['Enugu', 'Jos'];
// //   GlobalKey<AnimatedListState> _animatedlist_key = GlobalKey();

// //   void add_to_list() {
// //     int index = _Items.length;
// //     // _Items.add('value ${_Items.length}');
// //     _Items.insert(index, 'value ${_Items.length}');
// //     _animatedlist_key.currentState!.insertItem(index);
// //   }

// //   void delete_on_list({required int index}) {
// //     String removed = _Items[index];
// //     _Items.removeAt(index);
// //     _animatedlist_key.currentState!.removeItem(index, (context, animation) {
// //       return SizeTransition(
// //         sizeFactor: animation,
// //         child: ListTile(
// //           title: Text("removed Item"),
// //           // trailing: IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
// //         ),
// //       );
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Center(
// //         child: AnimatedList(
// //           key: _animatedlist_key,
// //           initialItemCount: _Items.length,
// //           itemBuilder: (context, index, animation) => SizeTransition(
// //             sizeFactor: animation,
// //             child: ListTile(
// //               title: Text(_Items[index]),
// //               trailing: IconButton(
// //                 onPressed: () {
// //                   this.delete_on_list(index: index);
// //                 },
// //                 icon: Icon(Icons.delete),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //       floatingActionButton: IconButton(
// //         onPressed: () {
// //           add_to_list();
// //         },
// //         icon: FaIcon(FontAwesomeIcons.plus, size: 50),
// //       ),
// //     );
// //   }
// // }

