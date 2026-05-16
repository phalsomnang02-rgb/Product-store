// import 'package:flutter/material.dart';
// import 'package:form_widgets/state_module/counter_logic.dart';
// import 'package:provider/provider.dart';

// class DetailScreen extends StatefulWidget {
//   const DetailScreen({super.key});

//   // int counter;

//   // DetailScreen(this.counter);

//   @override
//   State<DetailScreen> createState() => _DetailScreenState();
// }

// class _DetailScreenState extends State<DetailScreen> {

//   // int _counter = 0;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Detail Screen"),
//         actions: [
//           IconButton(
//             onPressed: () {
//               context.read<CounterLogic>().decrease();
//             }, icon: Icon(Icons.remove)),
//             IconButton(onPressed: () {
//               context.read<CounterLogic>().increase();
//             }, icon: Icon(Icons.add))
//         ],
//       ),
//       body: SingleChildScrollView(
//         physics: BouncingScrollPhysics(),
//         child: Text("Flutter is an open-source UI software development kit created by Google. It is used to build natively compiled, multi-platform applications for a variety of operating systems from a single codebase, including: Android, iOS, Web, Windows, macOS, and Linux desktop applications, and Embedded devices. Flutter utilizes the Dart programming language and provides a rich set of customizable widgets for creating high-performance, visually attractive user interfaces. ",
//         // style: TextStyle(fontSize: 18 + cnt)
//         ),
//       )
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class DetailScreen extends StatefulWidget {
//   // const DetailScreen({super.key});

//   int counter;

//   DetailScreen(this.counter, {super.key});

//   @override
//   State<DetailScreen> createState() => _DetailScreenState();
// }

// class _DetailScreenState extends State<DetailScreen> {
//   final int _counter = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Detail Screen")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   widget.counter--;
//                 });
//               },
//               child: Text("Decrease"),
//             ),
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   widget.counter++;
//                 });
//               },
//               child: Text("Increase"),
//             ),
//             Text("Counter: ${widget.counter}"),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'product_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatefulWidget {
  final Product item;

  const DetailScreen(this.item, {super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final item = widget.item;
    return Column(
      children: [
       _buildSlideshow(item.thumbnail),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              leading: const FaIcon(FontAwesomeIcons.book),
              title: Text(item.title),
              subtitle: Text(item.brand ?? 'Unknown brand'),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              leading: const FaIcon(FontAwesomeIcons.circleInfo),
              title: Text(item.description),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              leading: const FaIcon(FontAwesomeIcons.dollarSign),
              title: Text('\$${item.price.toStringAsFixed(2)}'),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              leading: const FaIcon(FontAwesomeIcons.tag),
              title: Text('Category: ${item.category}'),
              subtitle: Text('Stock: ${item.stock} · Rating: ${item.rating}'),
            ),
          ),
        ),
        
      ],
    );
  }

    Widget _buildSlideshow(String imageUrl) {
    return CarouselSlider.builder(
      itemCount: 1,
      options: CarouselOptions(aspectRatio: 4 / 2, viewportFraction: 0.5),
      itemBuilder: (context, index, viewIndex) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              placeholder: (_, _) => Container(color: Colors.grey),
              errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
