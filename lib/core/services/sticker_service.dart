import 'package:flutter/services.dart';
import 'package:whatsapp_stickers_plus/whatsapp_stickers.dart';

class StickerService {
  Future<void> addStickerToWhatsApp(String stickerPath) async {
    try {
      final stickerPack = WhatsappStickers(
        identifier: 'myawesomestickers', // ID único
        name: 'Minhas Figurinhas',      // Nome do pacote
        publisher: 'Meu App',             // Nome do publicador
        trayImageFileName: 'tray_icon.png', // O ícone que você adicionou nos assets
        publisherWebsite: '',
        privacyPolicyWebsite: '',
        licenseAgreementWebsite: '',
      );

      // Limpa pacotes antigos para adicionar um novo e atualizado
      // stickerPack.removeAllStickers();

      await stickerPack.addSticker(Sticker(path: stickerPath, emojis: ["😎", "😂"]));

      await stickerPack.sendToWhatsApp();
    } on PlatformException catch (e) {
      print("Erro ao adicionar no WhatsApp: ${e.details}");
    }
  }
}