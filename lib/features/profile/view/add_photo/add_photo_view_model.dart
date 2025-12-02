import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'add_photo_view.dart' show AddPhotosView;
import 'package:flutter/material.dart';

class AddPhotosPageModel extends FlutterFlowModel<AddPhotosView> {
  ///  Local state fields for this page.

  List<FFUploadedFile> imagesList = [];
  void addToImagesList(FFUploadedFile item) => imagesList.add(item);
  void removeFromImagesList(FFUploadedFile item) => imagesList.remove(item);
  void removeAtIndexFromImagesList(int index) => imagesList.removeAt(index);
  void insertAtIndexInImagesList(int index, FFUploadedFile item) =>
      imagesList.insert(index, item);
  void updateImagesListAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      imagesList[index] = updateFn(imagesList[index]);

  List<String> myImageList = [
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/5zvxykhwr6ug/gcc1.png',
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/eqh0ei5z3wew/g4.png',
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/mpuxgvluq8fg/g3.png',
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/e7q90wmg0pbk/g2.png',
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/9d3vuwyvx3cy/g1.png',
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/er1tvdpavax9/gcc2.png'
  ];
  void addToMyImageList(String item) => myImageList.add(item);
  void removeFromMyImageList(String item) => myImageList.remove(item);
  void removeAtIndexFromMyImageList(int index) => myImageList.removeAt(index);
  void insertAtIndexInMyImageList(int index, String item) =>
      myImageList.insert(index, item);
  void updateMyImageListAtIndex(int index, Function(String) updateFn) =>
      myImageList[index] = updateFn(myImageList[index]);

  List<FFUploadedFile> multiList = [];
  void addToMultiList(FFUploadedFile item) => multiList.add(item);
  void removeFromMultiList(FFUploadedFile item) => multiList.remove(item);
  void removeAtIndexFromMultiList(int index) => multiList.removeAt(index);
  void insertAtIndexInMultiList(int index, FFUploadedFile item) =>
      multiList.insert(index, item);
  void updateMultiListAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      multiList[index] = updateFn(multiList[index]);

  int index = 0;

  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  bool isDataUploading_camaraImage = false;
  FFUploadedFile uploadedLocalFile_camaraImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool isDataUploading_galleryImage = false;
  List<FFUploadedFile> uploadedLocalFiles_galleryImage = [];

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
  }
}
