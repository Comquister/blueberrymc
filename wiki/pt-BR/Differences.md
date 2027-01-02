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

Faz parte do servidor, não é gancho de plugin, com as opções e os padrões do anti X-ray do Paper. Um bloco é trocado enquanto os seis vizinhos são cubos opacos inteiros. Vem desligado. Como o resto que o Blueberry acrescenta, não se configura no `pumpkin.toml`: o `blueberry.yml`, ao lado dele, vale para todos os mundos:

```yaml
anti-xray:
  enabled: true
  engine-mode: 1
  max-block-height: 64
  update-radius: 2
  lava-obscures: false
  use-permission: false
  replacement-blocks: [stone, oak_planks, deepslate]
  # hidden-blocks: [...]
```

O `blueberry-world.yml` na pasta de cada mundo muda só o que estiver escrito nele, para aquele mundo. Nether e End têm o próprio arquivo:

```yaml
# world/dimensions/minecraft/the_nether/blueberry-world.yml
anti-xray:
  max-block-height: 128
  hidden-blocks: [ancient_debris, nether_gold_ore, nether_quartz_ore]
  replacement-blocks: [netherrack]
```

- `engine-mode`: 1 envia os `hidden-blocks` enterrados como pedra, ardósia profunda, netherrack ou pedra do End. 2 envia todo `hidden-blocks` e `replacement-blocks` enterrado como um bloco sorteado de `hidden-blocks`. 3 é como o 2, com um bloco só para cada camada do chunk.
- `max-block-height`: arredondado para baixo até um múltiplo de 16.
- `update-radius` (0 a 2): até que distância de um bloco alterado ou golpeado os blocos reais são enviados.
- `lava-obscures`: se a lava enterra o que ela toca.
- `use-permission`: jogadores com `pumpkin:antixray.bypass` (operadores por padrão) veem os blocos reais.

Mudanças valem depois de reiniciar. Só clientes Java: jogadores Bedrock recebem os blocos reais.

## Aceitar todas as permissões de plugins

Para um servidor privado, em que todos os plugins são seus. No `blueberry.yml`:

```yaml
plugins:
  accept-all-permissions: true
```

Todo plugin recebe tudo o que pede, sem pergunta nem aviso, mesmo o que foi negado antes. As respostas antigas ficam guardadas e voltam a valer ao desligar. O `blocked_permissions` do `pumpkin.toml` continua valendo. Vale para os plugins carregados depois da mudança. Vem desligado, e no `blueberry-world.yml` não tem efeito.

> **Aviso:** com a opção ligada, todo plugin tem acesso completo ao Blueberry. Um plugin nativo (`.dll`, `.so`, `.dylib`) não tem sandbox nenhum: se o servidor não roda num contêiner, ele alcança a sua máquina inteira. Um plugin WebAssembly continua no sandbox, mas pode receber a rede e as variáveis de ambiente.

Um `blueberry.yml` criado antes desta opção não ganha a seção sozinho: acrescente as duas linhas acima.

## Programas que um plugin pode iniciar

Um plugin pode manter um programa ligado ao lado do servidor, como o túnel do site dele, mas só os que você liberar. No `blueberry.yml`, embaixo do nome do plugin, ponha o nome que ele pede e o arquivo:

```yaml
plugins:
  programs:
    meu-plugin:
      tunnel: /usr/local/bin/cloudflared
```

O plugin também precisa da permissão `server.run-programs`. O arquivo é lido a cada início de programa, então não precisa reiniciar. O programa roda com os direitos do servidor, na pasta de dados do plugin, e recebe só as variáveis de ambiente básicas e as que o plugin passar. Ele termina quando o plugin é descarregado ou o servidor para. Se o servidor for morto à força ou travar, o programa pode continuar ligado.

> **Aviso:** quem escolhe os argumentos é o plugin. Um shell ou interpretador (`sh`, `cmd`, `python`) deixa ele fazer qualquer coisa na máquina. Um arquivo dentro de uma pasta do próprio plugin é recusado, porque o plugin poderia trocá-lo.
