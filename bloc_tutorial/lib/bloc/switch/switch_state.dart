import 'package:equatable/equatable.dart';

//Equatable value-based equality check karne mein help karta hai.
class SwitchState extends Equatable {
  bool isSwitch;
  double slider;

  SwitchState({this.isSwitch = false, this.slider = 1.0});

  //copyWith existing state ki values ko preserve karte hue selected value update karna.
  SwitchState copyWith({bool? isSwitch, double? slider}) {
    return SwitchState(
      isSwitch: isSwitch ?? this.isSwitch,
      slider: slider ?? this.slider,
    );
  }

  @override
  List<Object?> get props => [isSwitch, slider];
}
