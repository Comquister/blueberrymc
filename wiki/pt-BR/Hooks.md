# Ganchos

A maioria dos ganchos novos existe só para **código Rust do servidor e plugins nativos**. Plugins WebAssembly também têm o gate de redstone, como o evento cancelável `redstone-signal`. Levar o resto a eles é trabalho em aberto, acompanhado na [issue #1](https://github.com/Comquister/blueberrymc/issues/1).

| Grupo | Exemplos |
|---|---|
| Construção e blocos | quem pode construir, redstone, blocos colocados, dureza e resistência por estado |
| Entidades | spawn natural com substituição, veto antes de item ou bloco criar entidade, tick por entidade, entidade fora do disco, ouvir entrada em mundo ou bloco |
| Jogador | o que ele vê (item, chunk, morte), skin em tempo real, equipamento, cliente carregado, chão recusado |
| Chunks | quais chunks cada cliente tem, dados do plugin salvos no chunk, pacotes já montados descartáveis |
| Geração | camada de worldgen sobre o gerador vanilla, estruturas e veto de estruturas |
| Servidor | alcance de visão e simulação em tempo de execução, resource pack trocável, trabalho enviado à thread do servidor, comandos em lote |

Atenção: os ganchos globais (spawn, hora do jogo, crafting) não funcionam a partir de um plugin carregado, só de código compilado junto do servidor.

## Textos de item por idioma (WebAssembly)

Um plugin WebAssembly mostra itens no idioma de cada jogador com duas funções de `i18n`: `add-item-texts(idioma, [(chave, texto)])` diz o que as chaves dele dizem, e `set-viewer-language(jogador, idioma)` diz quem lê o quê (sem isso, `en-us`). Dê o nome ou a descrição do item com `text.translate(chave, argumentos)`. O servidor põe as palavras ao enviar o item, sem chamar o plugin, e um jogador no criativo que devolve o item não troca a chave pelas palavras. O que o cliente já mostra muda quando o item é enviado de novo. Outras mudanças de item por jogador continuam só nativas.
