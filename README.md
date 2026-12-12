# LibRead

Leitor de EPUB para Android, feito para ler com calma: texto bem paginado, leitura em voz alta (TTS) que acompanha a tela, música ambiente durante a leitura e anotações com exportação em Markdown.

## Capturas de tela

<p align="center">
  <img src="screenshots/01-carrossel.jpg" width="250" alt="Estante em modo carrossel">
  <img src="screenshots/02-leitura.jpg" width="250" alt="Tela de leitura">
  <img src="screenshots/03-ajustes.jpg" width="250" alt="Painel de ajustes">
</p>

## Recursos da versão 1.0 (final)

- Biblioteca com os modos **Carrossel**, **Galeria** e **Lista**, em uma estante desenhada à mão (prateleiras, velas, luminárias e galhos);
- Leitura paginada ou em rolagem contínua, com virada de página animada, tamanho de fonte, margens, espaçamento e temas ajustáveis;
- **TTS que respeita a tela**: ao virar a página com a voz ligada, a fala reinicia na tela atual; o texto falado é montado do que está visível, independente do tamanho da fonte;
- Escolha de **mecanismo e voz** (Google, Samsung e outros instalados), velocidade da fala e pausa na seleção;
- **Música ambiente** com 6 faixas, que continua tocando ao alternar entre a estante e o livro;
- Seleção de texto com menu no **centro da tela** (Copiar, Marcar, Nota) — aparece só depois que a seleção firma, sem atrapalhar quem está selecionando devagar;
- Anotações e marcações com exportação em Markdown, marcadores de página e progresso de leitura.

## Código-fonte

O código-fonte completo da v1.0 final está na pasta [`source/`](source):

- `source/smali/` — bytecode Dalvik descompilado do APK final (Java original não está disponível; o smali é a representação completa e compilável do app);
- `source/assets/` — `reader.js`/`reader.css` do leitor, músicas, fontes e texturas, exatamente como vão no APK;
- `source/res/` + `source/AndroidManifest.xml` — recursos e manifesto decodificados;
- `build.sh` — recompila o APK a partir do fonte (requer `apktool`, `zipalign`, `apksigner` e JDK; gera uma chave de debug se `folha.keystore` não existir).

## Instalação

Baixe o APK na página de [Releases](../../releases) e instale no Android.

- **Requisito:** Android 7.0 ou superior (API 24+)

## Versão

`v1.0-final` — versão final consolidada. Todas as atualizações futuras partem desta base.
