# blueberrymc

**Português** · [English](README.md)

Patches para o [Pumpkin](https://github.com/Pumpkin-MC/Pumpkin), o servidor de Minecraft escrito em Rust: correções, desempenho e ganchos a mais para quem constrói servidores em cima dele.

## Por que isso existe

Sendo sincero: este é um fork do Pumpkin que o dono, o Comquister, fez para conseguir montar os próprios servidores.

- **Faltava API.** Várias coisas que os plugins dele precisavam fazer o Pumpkin ainda não permitia, então ele abriu os ganchos por conta própria.
- **Faltava desempenho** para o que ele precisava.
- **Ele queria os plugins junto do servidor**, sem ter que disponibilizá-los separadamente. Os plugins em si são dele e não estão neste repositório, nem a parte que os embute no executável.

Também sendo sincero: **o código daqui foi feito à base de IA.** Leve isso em conta antes de usar em algo importante.

Não é um projeto oficial do Pumpkin. Se o que está aqui servir para você também, fique à vontade, e **quem quiser ajudar pode ajudar**: abra uma issue ou um pull request. A [wiki](wiki/pt-BR/Home.md) explica por onde começar.

## Criar um plugin

O [`AGENTS.md`](AGENTS.md) (em inglês) é o guia para criar plugins do Blueberry, feito para IAs e útil para pessoas: começar de uma pasta vazia, permissões, desempenho, testes e o que fazer quando falta algo na API. Mande a sua IA ler. Além de Rust, [JavaScript e Python](wiki/pt-BR/Languages.md) também funcionam.

## Baixar

A [última Release](https://github.com/Comquister/blueberrymc/releases/latest) tem o executável para Linux e Windows. O GitHub Actions publica uma nova a cada mudança na `main` que passa nos testes e compila.

Links fixos:

- [Linux x64](https://github.com/Comquister/blueberrymc/releases/latest/download/blueberrymc-linux-x64) (depois de baixar: `chmod +x blueberrymc-linux-x64`)
- [Windows x64](https://github.com/Comquister/blueberrymc/releases/latest/download/blueberrymc-windows-x64.exe)

## Compilar

Precisa de `git`, Rust estável e um shell bash (no Windows, o Git Bash).

```sh
bash scripts/build.sh
```

O resultado sai em `Pumpkin/target/release/`.

## Criar ou mudar um patch

1. `bash scripts/apply.sh` cria `Pumpkin/` com um commit para cada patch.
2. Faça a mudança lá dentro e crie um commit (ou `git rebase -i` para editar um patch antigo).
3. `bash scripts/rebuild.sh` regera a pasta `patches/`.
4. Faça commit de `patches/` aqui.

`apply.sh` recria a branch `blueberry` do zero, então rode `rebuild.sh` antes de aplicar de novo. Os patches levam o nome e o e-mail do autor do commit.

## Atualizar o Pumpkin

Com os patches aplicados:

```sh
cd Pumpkin
git fetch origin
old=$(cat ../upstream-commit.txt)
git rebase --onto origin/master "$old" blueberry
git rev-parse origin/master > ../upstream-commit.txt
cd .. && bash scripts/rebuild.sh
```

## O que tem

Os patches ficam em [`patches/`](patches), uma pasta por categoria (`ganchos`, `desempenho`, `motor`, `correcoes`): **ganchos** para plugins, **desempenho**, recursos do **motor** e **correções**. O que cada um contém está em [`PATCHES.md`](PATCHES.md).

A ordem importa: cada patch depende dos anteriores, por isso o número no nome do arquivo manda na ordem de aplicação, mesmo entre pastas.

O host de plugins WebAssembly do Pumpkin continua incluído.

## Próximo passo: ganchos no WebAssembly

Muitos ganchos novos só estão disponíveis, por enquanto, para código Rust do próprio servidor ou plugins nativos. Levar um deles para plugins WebAssembly passa por:

1. a interface WIT em `crates/pumpkin-plugin-wit`;
2. a conversão do evento em `crates/pumpkin-wasm-host/src/events`;
3. a API do plugin em `crates/pumpkin-plugin-api`.

## Licença

GPL-3.0, a mesma do Pumpkin.
