import 'package:hive/hive.dart';

part 'sticker_pack.g.dart'; // Este arquivo será gerado automaticamente

@HiveType(typeId: 0)
class StickerPack extends HiveObject {
  @HiveField(0)
  String id; // Um identificador único, pode ser um timestamp

  @HiveField(1)
  String name;

  @HiveField(2)
  String publisher;

  @HiveField(3)
  List<String> stickerPaths; // Lista dos caminhos para os arquivos .webp

  StickerPack({
    required this.id,
    required this.name,
    required this.publisher,
    required this.stickerPaths,
  });
}