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

Faz parte do servidor, não é gancho de plugin, com as opções e os padrões do anti X-ray do Paper. Um bloco é trocado enquanto os seis vizinhos são cubos opacos inteiros. Vem desligado e se configura no `pumpkin.toml`, para todos os mundos ou mundo a mundo (nome ou chave da dimensão):

```toml
[world.anti_xray]
enabled = true
engine_mode = 1
max_block_height = 64
update_radius = 2
lava_obscures = false
use_permission = false
# hidden_blocks = [...]
# replacement_blocks = ["stone", "oak_planks", "deepslate"]

[world.anti_xray.worlds."minecraft:the_nether"]
max_block_height = 128
hidden_blocks = ["ancient_debris", "nether_gold_ore", "nether_quartz_ore"]
replacement_blocks = ["netherrack"]
```

- `engine_mode`: 1 envia os `hidden_blocks` enterrados como pedra, ardósia profunda, netherrack ou pedra do End. 2 envia todo `hidden_blocks` e `replacement_blocks` enterrado como um bloco sorteado de `hidden_blocks`. 3 é como o 2, com um bloco só para cada camada do chunk.
- `max_block_height`: arredondado para baixo até um múltiplo de 16.
- `update_radius` (0 a 2): até que distância de um bloco alterado ou golpeado os blocos reais são enviados.
- `lava_obscures`: se a lava enterra o que ela toca.
- `use_permission`: jogadores com `pumpkin:antixray.bypass` (operadores por padrão) veem os blocos reais.

Mudanças valem depois de reiniciar. Só clientes Java: jogadores Bedrock recebem os blocos reais.
