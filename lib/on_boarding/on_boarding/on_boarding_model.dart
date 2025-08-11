import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'on_boarding_widget.dart' show OnBoardingWidget;
import 'package:flutter/material.dart';

class OnBoardingModel extends FlutterFlowModel<OnBoardingWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Banner widget.
  PageController? bannerController;

  int get bannerCurrentIndex => bannerController != null &&
          bannerController!.hasClients &&
          bannerController!.page != null
      ? bannerController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
