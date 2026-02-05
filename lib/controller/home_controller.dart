import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

import '../models/habit_model.dart';

class HomeController extends GetxController {
  RxList<HabitModel> habits = <HabitModel>[].obs;
  AudioPlayer player = AudioPlayer();

  @override
  void onInit() {
    player.setAsset("assets/create.mp3");
    load();
    super.onInit();
  }

  @override
  void onClose() {
    player.dispose();
    super.onClose();
  }

  void load() async {
    habits.value = await habitReadAll();
  }

  void play() async {
    await player.stop();
    await player.seek(Duration.zero);
    await player.setPitch(0.7);
    await player.play();
  }
}