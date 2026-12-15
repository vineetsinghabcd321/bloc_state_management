import 'package:bloc_tutorial/bloc/image_picker/image_picker_event.dart';
import 'package:bloc_tutorial/bloc/image_picker/image_picker_state.dart';
import 'package:bloc_tutorial/utils/image_picker_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {
  final ImagePickerUtils imagePickerUtils;
  ImagePickerBloc(this.imagePickerUtils) : super(const ImagePickerState()) {
    on<CameraCapture>(_cameraCapture);
    on<GalleryImagePicker>(_galleryPicker);
  }

  void _cameraCapture(
    CameraCapture event,
    Emitter<ImagePickerState> emit,
  ) async {
    XFile? file = await imagePickerUtils.cameraCapture();
    //copyWith(file: file) → Current state ki copy banata hai aur
    //usmein file ki new value set karta hai.
    //emit() ka matlab hai BLoC ko batana ki ab new state aa gayi hai.
    emit(state.copyWith(file: file));
  }

  void _galleryPicker(
    GalleryImagePicker event,
    Emitter<ImagePickerState> emit,
  ) async {
    XFile? file = await imagePickerUtils.pickImageFromGallery();
    emit(state.copyWith(file: file));
  }
}
