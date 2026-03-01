import '../../../export.dart';

enum RequestState { begin, loading, error, empty, success }

extension RequestStateX on RequestState {
  bool get isBegin => RequestState.begin == this;

  bool get isLoading => RequestState.loading == this;

  bool get isSuccess => RequestState.success == this;

  bool get isEmpty => RequestState.empty == this;

  bool get isError => RequestState.error == this;
}

//animation
const int animation = 450;
const int halfAnimation = 300;
const int delay = 75;
const double scaleFactor = .9;
Curve curves = Curves.easeInOut;

Duration animationDuration = const Duration(milliseconds: animation);
Duration halfAnimationDuration = const Duration(milliseconds: halfAnimation);
Duration delayDuration = const Duration(milliseconds: delay);