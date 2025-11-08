import 'package:flutter/material.dart';

class DummyPage extends StatelessWidget {
  final ButtonInfo buttonInfo;
  const DummyPage({super.key, required this.buttonInfo});

  @override
  Widget build(BuildContext context) {
    return DummyCard(buttonInfo: buttonInfo);
  }
}

class DummyCard extends StatelessWidget {
  final ButtonInfo buttonInfo;
  const DummyCard({super.key, required this.buttonInfo});

  @override
  Widget build(BuildContext context) {
    return DummyBox(buttonInfo: buttonInfo);
  }
}

class DummyBox extends StatelessWidget {
  final ButtonInfo buttonInfo;
  const DummyBox({super.key, required this.buttonInfo});

  @override
  Widget build(BuildContext context) {
    return DummyButton(buttonInfo: buttonInfo);
  }
}

class DummyButton extends StatelessWidget {
  final ButtonInfo buttonInfo;
  const DummyButton({super.key, required this.buttonInfo});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(child: Text(buttonInfo.text), onPressed: () {});
  }
}

class ButtonInfo {
  final String text;
  const ButtonInfo(this.text);
}
