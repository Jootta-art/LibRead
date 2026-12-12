# LibRead

Leitor de EPUB para Android, feito para ler com calma: texto bem paginado, leitura em voz alta (TTS) que acompanha a tela, música ambiente durante a leitura e anotações com exportação em Markdown.

## Capturas de tela

<p align="center">
  <img src="screenshots/01-carrossel.jpg" width="250" alt="Estante em modo carrossel">
  <img src="screenshots/02-leitura.jpg" width="250" alt="Tela de leitura">
  <img src="screenshots/03-ajustes.jpg" width="250" alt="Painel de ajustes">
</p>

## Tutorial de gestos

O LibRead se controla quase todo por gestos. Abaixo, o que cada um faz — os gestos de leitura valem para o **modo paginado**, salvo indicação contrária.

### Na estante (tela inicial)

**Modo Carrossel**

- **Arrastar para a esquerda/direita:** mostra o próximo livro / o livro anterior na prateleira;
- **Tocar na capa (centro):** abre o livro;
- **Tocar nas laterais** (primeiros 25% ou últimos 25% da largura): livro anterior / próximo livro;
- **Botão `+` no canto superior direito:** importar EPUB;
- **Botão do modo (Carrossel/Galeria/Lista):** alterna o estilo de visualização da estante.

**Modos Galeria e Lista**

- **Tocar num livro:** abre o livro;
- **Pressionar e segurar um livro:** abre as opções daquele livro.

### Virando páginas ao ler

- **Toque rápido na borda esquerda** (primeiros 27% da largura): página anterior;
- **Toque rápido na borda direita** (últimos 27%): próxima página;
- **Deslizar rápido para a esquerda/direita** (mais de ~56px): próxima página / página anterior;
- **Efeito 3D ativado:** arrastar a partir do canto **vira a página acompanhando o dedo** — soltar com mais de cerca de 1/3 do caminho (ou com um movimento rápido) confirma a virada; soltar antes volta para a página atual;
- **Rolagem contínua:** arrastar para cima/baixo rola o texto normalmente; os toques laterais avançam/voltam **uma tela** (88% da altura);
- **Puxar para baixo a partir do topo** (primeiros 15% da tela): aparece o aviso *"Puxe para sair"* — ao passar de ~70% e soltar, você volta para a estante.

### Ajustes rápidos pelas bordas (modo paginado)

Arraste a partir das bordas para ajustar na hora, sem abrir o painel — ao soltar, o ajuste é salvo:

- **Borda esquerda, arrastar para cima/baixo:** tamanho da fonte;
- **Borda direita, arrastar para cima/baixo:** brilho da tela;
- **Faixa inferior (últimos 13%), arrastar para os lados:** margens da página;
- **Canto superior esquerdo, arrastar para os lados:** espaçamento entre linhas.

Na rolagem contínua, esses gestos de borda ficam desativados.

### Centro da tela e engrenagem

- **Um toque no centro:** abre o pop-up rápido de mídia, com três opções — **Voz** (falar/pausar a leitura), **Música** (tocar/pausar o ambiente) e **Opções de áudio e música** (abre o painel direto na aba **Áudio**);
- **Dois toques no centro:** abre o **sumário** do livro;
- **Engrenagem ⚙ na parte inferior:** abre o painel de ajustes (Aparência, Tipografia, Página, Áudio e Notas).

### Gestos da leitura em voz (TTS)

- **Arrastar o dedo para cima/baixo no corpo da página** (modo paginado) durante a leitura: a fala **acompanha a posição do dedo** — ao soltar, a leitura continua daquele ponto da página;
- **Virar a página manualmente com a voz ligada:** a fala reinicia **na página atual**, sem continuar a anterior;
- **Fim da página:** a voz avança sozinha para a próxima tela — e de capítulo em capítulo — mantendo a tela sincronizada com o áudio, independente do tamanho da fonte.

### Selecionar texto

- **Pressionar e segurar** sobre uma palavra: inicia a seleção; **arraste as alças** para ajustar o trecho;
- Enquanto o dedo está na tela, **nenhum menu aparece** — as opções só surgem depois que você solta o dedo e a seleção fica firme (cerca de 0,7 s), **no centro da tela**: **Copiar**, **Marcar**, **Nota** (com a citação salva junto) e **MD** (exportar o trecho em Markdown).

## Recursos da versão 1.0 (final)

- Biblioteca com os modos **Carrossel**, **Galeria** e **Lista**, em uma estante desenhada à mão (prateleiras, velas, luminárias e galhos);
- Leitura paginada ou em rolagem contínua, com virada de página animada, tamanho de fonte, margens, espaçamento e temas ajustáveis;
- **TTS que respeita a tela**: ao virar a página com a voz ligada, a fala reinicia na tela atual; o texto falado é montado do que está visível, independente do tamanho da fonte;
- Escolha de **mecanismo e voz** (Google, Samsung e outros instalados), velocidade da fala e pausa na seleção;
- **Música ambiente** com 6 faixas, que continua tocando ao alternar entre a estante e o livro;
- Seleção de texto com menu no **centro da tela** (Copiar, Marcar, Nota) — aparece só depois que a seleção firma, sem atrapalhar quem está selecionando devagar;
- Anotações e marcações com exportação em Markdown, marcadores de página e progresso de leitura.

## Versão web

O LibRead também roda no navegador, sem instalar nada:
**https://jootta-art.github.io/LibRead/**

A versão web lê EPUBs do próprio navegador (importe com o botão **+** ou arrastando o arquivo), com estante em carrossel/galeria/lista, leitura paginada ou contínua, TTS do sistema que acompanha a tela, música ambiente e notas/marcas salvas localmente. O código está na pasta [`web/`](web).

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
