# Trabalhando nos patches

Precisa de `git`, Rust estável e bash (no Windows, Git Bash).

1. `bash scripts/apply.sh` clona o Pumpkin na base de `upstream-commit.txt` e aplica os patches, um commit por patch, na branch `blueberry`.
2. Edite em `Pumpkin/` e faça commit. Use mensagens `categoria: assunto`, com categoria `ganchos`, `desempenho`, `motor` ou `correcoes`.
3. `bash scripts/rebuild.sh` regera `patches/` em pastas por categoria e o `PATCHES.md`.
4. Commit de `patches/` e `PATCHES.md` aqui.

`bash scripts/build.sh` aplica e compila. O GitHub Actions testa e compila Linux e Windows a cada push na `main` e publica uma Release.

O número no nome do arquivo define a ordem de aplicação; um patch depende dos anteriores, mesmo em outra pasta.

## Atualizar o Pumpkin
Veja a seção "Atualizar o Pumpkin" do [README](../../README.pt-BR.md). Conflitos são esperados, porque o Pumpkin mudou o processamento do mundo para regiões paralelas, o que se sobrepõe a parte dos patches de desempenho.
