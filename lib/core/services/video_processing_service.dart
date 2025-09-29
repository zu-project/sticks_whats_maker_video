import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:path_provider/path_provider.dart';

class VideoProcessingService {
  Future<String?> processVideo({
    required String filePath,
    required double start,
    required double duration,
  }) async {
    final tempDir = await getTemporaryDirectory();
    final outputPath = '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.webp';

    // Simplificação do CROP: Vamos pegar o maior quadrado possível do centro do vídeo.
    // 'min(iw,ih)' pega a menor dimensão (largura ou altura) para definir o tamanho do quadrado.
    final cropCommand = 'crop=min(iw,ih):min(iw,ih)';

    // Comando FFmpeg completo:
    final command =
        '-ss $start '                 // Tempo de início
        '-i "$filePath" '             // Arquivo de entrada
        '-t $duration '               // Duração do corte
        '-vf "$cropCommand,scale=512:512,fps=15" ' // Filtros: cortar, redimensionar e limitar FPS
        '-c:v libwebp '               // Codec de saída
        '-lossless 0 '                // Permitir compressão com perdas
        '-q:v 70 '                    // Qualidade (0-100), 70 é um bom equilíbrio
        '-loop 0 '                    // Repetir infinitamente
        '-preset default '
        '-an '                        // Remover áudio
        '-vsync vfr '
        '-y "$outputPath"';           // Arquivo de saída

    final session = await FFmpegKit.execute(command);
    final returnCode = await session.getReturnCode();

    if (ReturnCode.isSuccess(returnCode)) {
      print("FFmpeg sucesso! Saída: $outputPath");
      return outputPath;
    } else {
      print("FFmpeg falhou!");
      // Opcional: Logar o erro para depuração
      final logs = await session.getLogsAsString();
      print(logs);
      return null;
    }
  }
}