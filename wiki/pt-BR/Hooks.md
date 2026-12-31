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
