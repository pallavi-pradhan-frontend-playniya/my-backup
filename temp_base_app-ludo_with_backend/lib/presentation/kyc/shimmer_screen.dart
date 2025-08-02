import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShimmerEffectScreen(),
    );
  }
}

class ShimmerEffectScreen extends StatefulWidget {
  const ShimmerEffectScreen({super.key});

  @override
  State<ShimmerEffectScreen> createState() => _ShimmerEffectScreenState();
}

class _ShimmerEffectScreenState extends State<ShimmerEffectScreen> {
  bool enable = true;
  @override
  void initState() {
    loadData();
    super.initState();
  }

  loadData() async {
    await Future.delayed(Duration(seconds: 7));
    setState(() {
      enable = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shimmer Effect"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: ListView.builder(itemCount: 20,
              itemBuilder: (context, index) {
                if (enable) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    enabled: enable,
                    child: ListTile(
                      title: Container(
                        height: 10,
                        width: 100,
                        color: Colors.white,
                        child: Text("data"),
                      ),
                      subtitle: Container(
                        height: 10,
                        width: 100,
                        color: Colors.white,
                        child: Text("data"),
                      ),
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  );
                } else {
                  return ListTile(
                    title: Text("Pallavi"),
                    subtitle: Text("I am from bihar"),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.blue,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
