import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:form_widgets/Product_service.dart';
import 'package:form_widgets/gridstyel_logic.dart';
//import 'package:fllutter_aplication_1/main.dart';

import 'package:provider/provider.dart';
import 'product_model.dart';

import 'counter_logic.dart';
import 'detail_screen.dart';
import 'theme_logic.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showUpIcon = false;

  bool _gridStyle = true;

  @override
  void initState() {
    super.initState();
    _scroller.addListener(() {
      if (_scroller.position.pixels < 500) {
        setState(() {
          _showUpIcon = false;
        });
      } else {
        setState(() {
          _showUpIcon = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      floatingActionButton: _showUpIcon ? _buildFloating() : null,
      drawer: _buildDrawer(),
      body: _buildBody(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(backgroundColor: Theme.of(context).colorScheme.primary);
  }

  AppBar _buildAppBar() {
    bool dark = context.watch<ThemeLogic>().dark;
    _gridStyle = context.watch<GridstyleLogic>().gridStyle;
    return AppBar(
      title: Text("Home Screen"),
      actions: [
        IconButton(
          onPressed: () {
            context.read<ThemeLogic>().toggleDark();
          },
          icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
        ),
        IconButton(
          onPressed: () {
            context.read<CounterLogic>().decrease();
          },
          icon: Icon(Icons.remove),
        ),
        IconButton(
          onPressed: () {
            context.read<CounterLogic>().increase();
          },
          icon: Icon(Icons.add),
        ),
        IconButton(
          onPressed: () {
            // setState(() {
            //   _gridStyle = !_gridStyle;
            // });
            context.read<GridstyleLogic>().toggleStyle();
          },
          icon: Icon(_gridStyle ? Icons.list : Icons.grid_on),
        ),
      ],
    );
  }

  late Future<ProductModel> _futureData = ProductService().readApiData();

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = ProductService().readApiData();
          });
        },
        child: FutureBuilder<ProductModel>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(snapshot.error.toString()),
                  FilledButton(
                    onPressed: () {
                      setState(() {
                        _futureData = ProductService().readApiData();
                      });
                    },
                    child: const Text("RETRY"),
                  ),
                ],
              );
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildGridView(snapshot.data?.products);
            } else {
              return const CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }

  Widget _buildFloating() {
    return FloatingActionButton(
      onPressed: () {
        _scroller.animateTo(
          0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      },
      child: const Icon(Icons.arrow_upward),
    );
  }

  final _scroller = ScrollController();

  Widget _buildGridView(List<Product>? items) {
    if (items == null) {
      return const Center(child: Icon(Icons.list));
    }

    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    double screenWidth = MediaQuery.of(context).size.width;

    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
      ),
      controller: _scroller,
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _gridStyle ? (isLandscape ? 4 : 2) : 1,
        childAspectRatio: _gridStyle ? 3 / 5 : 4 / 3,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => DetailScreen(item)));
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: item.thumbnail,
                      placeholder: (_, __) => Container(color: Colors.grey),
                      errorWidget: (_, __, ___) =>
                          Container(color: Colors.grey.shade800),
                      width: double.maxFinite,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                   "Brand: ${item.brand}\nUSD ${item.price}",  
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.pink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}



// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:form_widgets/state_module/product_model.dart';
// import 'package:form_widgets/state_module/product_service.dart';
// import 'package:provider/provider.dart';

// import 'counter_logic.dart';
// import 'detail_screen.dart';
// import 'theme_logic.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int sum(int a, int b) {
//     return a + b;
//   }

//   Future<int> add(int a, int b) {
//     return Future.value(a + b);
//   }

//   @override
//   Widget build(BuildContext context) {
//     // add(20, 30).then((value) {
//     //   debugPrint("value = $value");
//     // });

//     // int s = sum(10, 20);
//     // debugPrint("s = $s");

//     return Scaffold(
//       appBar: _buildAppBar(),
//       drawer: _buildDrawer(),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildDrawer() {
//     return Drawer(backgroundColor: Theme.of(context).colorScheme.primary);
//   }

//   AppBar _buildAppBar() {
//     bool dark = context.watch<ThemeLogic>().dark;
//     return AppBar(
//       title: Text("Home Screen"),
//       actions: [
//         IconButton(
//           onPressed: () {
//             context.read<ThemeLogic>().toggleDark();
//           },
//           icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
//         ),
//         IconButton(
//           onPressed: () {
//             context.read<CounterLogic>().decrease();
//           },
//           icon: Icon(Icons.remove),
//         ),
//         IconButton(
//           onPressed: () {
//             context.read<CounterLogic>().increase();
//           },
//           icon: Icon(Icons.add),
//         ),
//         IconButton(
//           onPressed: () {
//             Navigator.of(
//               context,
//             ).push(MaterialPageRoute(builder: (context) => DetailScreen()));
//           },
//           icon: Icon(Icons.settings),
//         ),
//       ],
//     );
//   }

//   // Future<String> _readFakeData() {
//   //   return Future.delayed(Duration(seconds: 2), () {
//   //     return "Some Fake Data";
//   //   });
//   // }

//   // Future<String> _readRealData() async {
//   //   try {
//   //     http.Response response = await http.get(
//   //       Uri.parse("https://api.escuelajs.co/api/v1/products"),
//   //     );
//   //     if(response.statusCode == 200){
//   //       return response.body;
//   //     }else{
//   //       throw Exception("Error status code: ${response.statusCode}");
//   //     }
//   //   } catch (e) {
//   //     throw Exception(e.toString());
//   //   }
//   // }


//   late Future<List<ProductModel>> _futureData = ProductService().readApiData();

//   Widget _buildBody() {

//     return Center(
//       child: RefreshIndicator(
//         onRefresh: () async {
//           setState(() {
//             _futureData = ProductService().readApiData();
//           });
//         },
//         child: FutureBuilder<List<ProductModel>>(
//           future: _futureData,
//           builder: (context, snapshot) {
//             if (snapshot.hasError) {
//               return Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(snapshot.error.toString()),
//                   FilledButton(
//                     onPressed: () {
//                       setState(() {
//                         _futureData = ProductService().readApiData();
//                       });
//                     },
//                     child: Text("RETRY"),
//                   ),
//                 ],
//               );
//             }

//             if (snapshot.connectionState == ConnectionState.done) {
//               return _buildGridView(snapshot.data);
//             } else {
//               return CircularProgressIndicator();
//             }
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildGridView(List<ProductModel>? items) {
//     if (items == null) {
//       return Center(child: Icon(Icons.list));
//     }


//     return GridView.builder(
//       controller: _scroller,
//       physics: BouncingScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 3/5,
//       ),
//       itemCount: items.length,
//       itemBuilder: (context, index) {
//        final item = items[index];
//        return InkWell(
//        onTap: () {
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => DetailScreen(item)),
//         );
//       },
//       child: Card(
//           child: Column(
//             children: [
//               Expanded(
//                 child: ClipRRect(
//                   borderRadius: BorderRadiusGeometry.circular(8),
//                   child: CachedNetworkImage(
//                     imageUrl: item.images[0],
//                     placeholder: (_, _) => Container(color: Colors.grey,),
//                     errorWidget: (_, _, _) => Container(color: Colors.grey.shade800,),
//                     width: double.maxFinite,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
  
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text("${item.title}",maxLines: 1,overflow:  TextOverflow.ellipsis,),
//               ),
//               Container(
//                 width: double.maxFinite,
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text("USD ${item.price}",textAlign: TextAlign.right,
//                 style: TextStyle(
//                   color: Colors.red,fontWeight: FontWeight.bold, 
//                 ),
//               ),
//               )
//             ],
//           ),
//         ),
//        );
//       },
//     );
//   }
// }