import 'dart:async';

void setupWebTtsComplete(StreamController<void> controller) {}
void speakOnWeb(String text,
    {String voice = '', String lang = '', List<String> preferidas = const []}) {}
void stopSpeakingOnWeb() {}
bool isSafariBrowser() => false;
void playAssetOnWeb(String asset, void Function() alFallar) => alFallar();
void stopAssetOnWeb() {}
Future<void> preloadAssetsOnWeb(List<String> assets) async {}
