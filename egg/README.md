# Egg do Pterodactyl

[`egg-blueberrymc.json`](egg-blueberrymc.json) roda o BlueberryMC num painel Pterodactyl, em nodes Linux x86_64.

## Importar

No painel: **Admin → Nests → Import Egg**, escolha o arquivo e um nest (por exemplo, Minecraft). Depois crie o servidor com uma alocação para o Java Edition.

## Variáveis

| Variável | Padrão | Para quê |
|---|---|---|
| `VERSION` | `latest` | Release instalada (`latest` ou `build-55`). Vale depois de reinstalar o servidor. |
| `MAX_PLAYERS` | `100` | Limite de jogadores do Java Edition. |
| `MOTD` | `BlueberryMC` | Texto na lista de servidores. |
| `ONLINE_MODE` | `true` | Verifica as contas na Mojang. |
| `BEDROCK_PORT` | vazio | Alocação extra para o Bedrock Edition. Vazio desliga o Bedrock. |

Essas variáveis (e a porta principal) são gravadas no `pumpkin.toml` a cada partida. O resto do arquivo é seu.

## Por que há uma pasta `.glibc`

O executável das Releases é compilado no Ubuntu 26.04 e pede glibc 2.43, mais nova que a das imagens do Pterodactyl. A instalação copia essa glibc para a pasta do servidor e o `start.sh` a usa. Se as Releases passarem a pedir uma glibc mais nova, troque a imagem de instalação do egg (`ubuntu:26.04`) junto.

Para atualizar o servidor, use **Reinstall Server**: ele baixa o executável de novo e mantém o mundo e as configurações.
