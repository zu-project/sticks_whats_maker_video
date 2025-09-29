import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sticks_whats_maker_video/presentation/screens/main_navigation_screen.dart'; // Certifique-se que este caminho está correto

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  /// Função chamada quando o usuário clica em "Concluir".
  /// Ela marca o onboarding como visto e navega para a tela principal do app.
  Future<void> _onIntroEnd(BuildContext context) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      // Salva uma flag no armazenamento local para não mostrar esta tela novamente.
      await preferences.setBool('hasSeenOnboarding', true);

      // A propriedade 'mounted' verifica se o widget ainda está na árvore de widgets.
      // É uma boa prática usar antes de chamar Navigator em operações assíncronas.
      if (!mounted) return;

      // Navega para a tela principal, substituindo a tela de onboarding na pilha
      // para que o usuário não possa voltar para ela com o botão "Voltar".
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
      );
    } catch (error) {
      // Em caso de erro ao salvar a preferência, apenas navega para a tela principal
      // para não prender o usuário. Opcional: logar o erro.
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
      );
    }
  }

  /// Cria um widget de estilo para as imagens das páginas.
  Widget _buildImage(IconData icon) {
    return Center(
      child: Icon(icon, size: 120, color: Colors.teal),
    );
  }

  /// Define a configuração de estilo para as páginas do onboarding.
  PageDecoration _buildPageDecoration() {
    return const PageDecoration(
      titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: TextStyle(fontSize: 19.0),
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.black, // Cor de fundo da tela (ajuste para o seu tema)
      imagePadding: EdgeInsets.zero,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      key: introKey,

      // Lista de todas as páginas de introdução
      pages: [
        PageViewModel(
          title: "Crie Figurinhas Animadas",
          body: "Selecione qualquer vídeo da sua galeria e transforme seus momentos favoritos em figurinhas para o WhatsApp.",
          image: _buildImage(Icons.video_library_rounded),
          decoration: _buildPageDecoration(),
        ),
        PageViewModel(
          title: "Edite de Forma Criativa",
          body: "Corte a duração exata, adicione textos, bordas, filtros e até remova o fundo com nossa poderosa ferramenta de IA!",
          image: _buildImage(Icons.auto_awesome_rounded), // Ícone que sugere magia/IA
          decoration: _buildPageDecoration(),
        ),
        PageViewModel(
          title: "Organize em Pacotes",
          body: "Salve suas criações em pacotes personalizados e envie-os para o WhatsApp de forma organizada e com um único toque.",
          image: _buildImage(Icons.collections_bookmark_rounded),
          decoration: _buildPageDecoration(),
        ),
      ],

      // Função chamada ao clicar no botão "Concluir" na última página
      onDone: () => _onIntroEnd(context),

      // Função chamada ao clicar no botão "Pular"
      onSkip: () => _onIntroEnd(context),

      // ----- CONFIGURAÇÕES DE UI -----

      // Habilita o botão "Pular"
      showSkipButton: true,

      // Habilita o botão "Próximo"
      showNextButton: true,

      // Texto do botão "Pular"
      skip: const Text("Pular", style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white70)),

      // Widget do botão "Próximo" (um ícone neste caso)
      next: const Icon(Icons.arrow_forward_rounded, color: Colors.teal),

      // Widget do botão "Concluir"
      done: const Text(
          "Começar",
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.teal)
      ),

      // Aparência dos indicadores de página (as "bolinhas")
      dotsDecorator: DotsDecorator(
        size: const Size(10.0, 10.0), // Tamanho das bolinhas inativas
        color: const Color(0xFFBDBDBD), // Cor das bolinhas inativas
        activeSize: const Size(22.0, 10.0), // Tamanho da bolinha ativa
        activeColor: Colors.teal, // Cor da bolinha ativa
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),

      // Animação de transição entre as páginas
      curve: Curves.fastLinearToSlowEaseIn,

      // Se a animação do botão 'done' (efeito de "chacoalhar") está ativa
      isProgressTap: true,

      // Se os indicadores de página podem ser clicados para navegar
      isProgress: true,

      // Controle para a animação do botão
      controlsAuthPlay: true,

      // Desabilitar o scroll ao clicar nos botões para uma transição mais suave
      freeze: false,
    );
  }
}