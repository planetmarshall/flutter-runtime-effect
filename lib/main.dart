import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RuntimeBackdropEffect extends StatefulWidget {
  const RuntimeBackdropEffect({super.key});

  @override
  State<StatefulWidget> createState() => _RuntimeBackdropEffectWidgetState();
}

class _RuntimeBackdropEffectWidgetState extends State<RuntimeBackdropEffect> {
  late Future<FragmentProgram> _program;

  @override
  void initState() {
    super.initState();
    _program = FragmentProgram.fromAsset('assets/shaders/effect.glsl');
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image(image: const ExactAssetImage("assets/images/mandrill.jpg")),
              ClipRect(
                child: FutureBuilder(
                  future: _program,
                  builder:
                      (
                        BuildContext context,
                        AsyncSnapshot<FragmentProgram> program,
                      ) {
                        final container = Container(
                          alignment: Alignment.center,
                          width: 400.0,
                          height: 200.0,
                          child: const Text(
                            'Hello World',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                        );
                        if (program.hasData) {
                          return BackdropFilter(
                            filter: ImageFilter.shader(
                              program.data!.fragmentShader(),
                            ),
                            child: container,
                          );
                        }
                        return container;
                      },
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

class RuntimeEffectApp extends StatelessWidget {
  const RuntimeEffectApp({super.key});
  static const appTitle = 'Runtime Effect Example App';

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      home: Center(child: RuntimeBackdropEffect()),
    );
  }
}

void main() {
  runApp(const RuntimeEffectApp());
}
