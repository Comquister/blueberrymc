# Diferenças para o Pumpkin

Lista do que os patches acrescentam. O detalhe de cada commit está em [`PATCHES.md`](../../PATCHES.md).

## Ganchos (`patches/ganchos`)
Pontos onde um plugin pode decidir ou ouvir algo que o Pumpkin não expõe: veto de spawn, redstone, o que cada jogador vê de um item ou chunk, entidade que não vai ao disco, tick por entidade, visão de chunks por jogador, pele em tempo real, comandos com itens do plugin, receitas desligáveis, entre outros. Veja [Ganchos](Hooks.md).

## Desempenho (`patches/desempenho`)
- Ilhas de entidades: o tick de entidades roda em grupos paralelos.
- Geração de mundo com todos os núcleos, ruído Perlin AVX2 e menos trabalho em aquíferos e superfície.
- Chunks: paletas de bloco de 4 bits, compressão LZ4 em RAM para chunks frios, leituras de região em paralelo, buffers de pacote reaproveitados.
- Mobs: spawn e ticks aleatórios em várias threads, contagem periódica, buscas mais baratas.
- Relatório de tick lento que nomeia as entidades e threads responsáveis.
- Meta de escala: 1000 jogadores.

## Motor (`patches/motor`)
Biomas extras em tempo de execução, camadas de geração de mundo (relevo, clima, estruturas jigsaw, carvers), estados de bloco reservados para plugins, baú do End de 54 slots, portais que voltam ao mundo de origem, limite de mundo respeitado na geração e envio, rede dual-stack IPv4/IPv6, pacotes na versão do cliente e compressão para proxy.

## Correções (`patches/correcoes`)
Tempo e clima persistentes, mundos custom restaurados no login, handlers de evento por prioridade, ajustes de inventário, barras de chefe, mensagens de morte, quedas longas e ordem de pacotes no login.

## O que não está aqui
O WebAssembly do Pumpkin continua incluído e não foi removido. Os plugins do dono e a parte que os embute no executável não fazem parte deste repositório.

## Anti X-ray

Faz parte do servidor, não é gancho de plugin: os minérios são enviados como pedra enquanto os seis vizinhos são cubos opacos inteiros. Vem desligado e se configura no `pumpkin.toml`, para todos os mundos ou mundo a mundo (nome ou chave da dimensão):

```toml
[world.anti_xray]
enabled = true
max_block_height = 320

[world.anti_xray.worlds.lobby]
enabled = false
```

`hidden_blocks` troca a lista de blocos. Mudanças valem depois de reiniciar. Só clientes Java; não há modo de minério falso.
