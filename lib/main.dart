import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_application_1/create_chapter_request.dart';
import 'package:flutter_application_1/chapter_response_model.dart';
import 'package:flutter_application_1/my_http_client_impl.dart';
import 'package:flutter_application_1/my_request.dart';

import 'emoji_model.dart';
import 'get_random_emoji_request.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String? _coverPath;
  String? _theoryPath;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  Future<void> _pickCover() async {
    final res = await FilePicker.platform.pickFiles(type: FileType.image);
    if (res != null && res.files.single.path != null) {
      setState(() => _coverPath = res.files.single.path);
    }
  }

  Future<void> _pickTheory() async {
    final res = await FilePicker.platform.pickFiles(type: FileType.image);
    if (res != null && res.files.single.path != null) {
      setState(() => _theoryPath = res.files.single.path);
    }
  }

  Future<void> hitApi() async {
    if (_coverPath == null || _theoryPath == null) {
      debugPrint('Please pick both cover and theory files.');
      return;
    }

    const token =
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3ZTU0ODBjMGY2NTlkZDU3N2MzNGQ1NCIsImVtYWlsIjoiZW5na2h1a2FuQGdtYWlsLmNvbSIsInJvbGUiOiJVU0VSIiwiaWF0IjoxNzU2OTk4NjU0LCJleHAiOjE3NTk1OTA2NTR9.4wlOrLa7KhvaSkH_vvVtQqzVzWYi0c0OKVnnHcpQSi0';

    final exercises = [
      {
        "question": "What is the capital of France?",
        "a": "Berlin",
        "b": "Madrid",
        "c": "Paris",
        "d": "Rome",
        "solution": "Paris is the capital city of France.",
        "answer": "c",
      },
      {
        "question": "What is the capital of France?",
        "a": "Berlin",
        "b": "Madrid",
        "c": "Paris",
        "d": "Rome",
        "solution": "Paris is the capital city of France.",
        "answer": "c",
      },
    ];

    final myClient = MyHttpClientImpl();

    final either = await myClient.request<ChapterResponse>(
      CreateChapterRequest(
        token: token,
        chapterName: 'this is name',
        coverPath: _coverPath!,
        theoryPath: _theoryPath!,
        exercises: exercises,
      ),
    );
    either.fold((e) => debugPrint('Error: $e'), (r) {
      final res = r.data;
      if (res != null) {
        debugPrint('Success: ${res.success}');
        debugPrint('Message: ${res.message}');
        debugPrint('Chapter ID: ${res.data.id}');
        debugPrint('Cover URL: ${res.data.coverImage}');
        debugPrint('Theory URL: ${res.data.theory}');
      }
    });
  }


  // void hitApi() async {
  //   print("I am 1");
  //   final myClient = MyHttpClientImpl();
  //   print("I am 2");
  //   final response = await myClient.request<EmojiDto>(GetRandomEmojiRequest());
  //   print("I am 3");
  //   if (kDebugMode) {
  //     debugPrint('Response: $response');
  //   }
  // }









  @override
  void initState() {
    super.initState();

    print("I am initState");

    //hitApi();

    // final client = MyHttpClientImpl();
    // final request = MyRequestImpl(
    //   baseUrl: 'https://jsonplaceholder.typicode.com',
    //   endPoint: 'posts',
    //   method: HttpMethod.get,
    //   decoder: (data) => data,
    // );
    // client.request(request).then((either) {
    //   either.fold(
    //         (l) => debugPrint('Error: $l'),
    //         (r) => debugPrint('Response: ${r.data}'),
    //   );
    // });

    // final myClient = MyHttpClientImpl();
    // final response = await myClient.request<EmojiDto>(GetRandomEmojiRequest());

    // if (kDebugMode) {
    //   debugPrint('Response: $response');
    // }
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Pick files for cover and theory'),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _pickCover,
                  child: const Text('Pick Cover'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _pickTheory,
                  child: const Text('Pick Theory'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_coverPath != null)
              Column(
                children: [
                  const Text('Cover preview'),
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Image.file(File(_coverPath!), fit: BoxFit.cover),
                  ),
                ],
              ),
            const SizedBox(height: 12),
            if (_theoryPath != null)
              Column(
                children: [
                  const Text('Theory preview'),
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Image.file(File(_theoryPath!), fit: BoxFit.cover),
                  ),
                ],
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: hitApi,
              child: const Text('Upload Chapter'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: hitApi,
        tooltip: 'Upload',
        child: const Icon(Icons.cloud_upload),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
