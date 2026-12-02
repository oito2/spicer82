# Contribuindo com o Spicer82

🌐 **Idioma:** [English](../../CONTRIBUTING.md) · Português

Obrigado por considerar uma contribuição. Este guia cobre o ambiente, as verificações e os testes, o que um pull request precisa e como os lançamentos recebem tags.

Ao participar, você concorda em seguir o [Código de Conduta](../../CODE_OF_CONDUCT.md).

## Antes de começar

Para qualquer coisa além de uma correção pequena (um novo modo, um novo tipo de menu, uma nova dependência), abra antes uma issue para discutir a abordagem.

## Ambiente

O alvo é o **Cinnamon 6.8+**. O sistema de referência é o **Fedora 45 Cinnamon**, e as mudanças são testadas nas sessões X11 e Wayland. Uma máquina virtual com aceleração 3D funciona bem; tire um snapshot de uma instalação limpa antes de começar.

Na máquina onde você edita e roda as verificações:

- Python 3.12+ com PyGObject, GTK 3 e os dados de introspecção do XApp (`python3-gobject`, `gtk3` e `xapps` no Fedora).
- `gjs`, GNU gettext e Node.js (ESLint).
- [ruff](https://docs.astral.sh/ruff/) (sem ele, o Makefile usa `pipx run ruff`), ShellCheck e shfmt.
- Opcional: `desktop-file-utils` e `appstream`, usados pelo `make validate` quando existem.

Depois:

```bash
npm ci                  # ESLint, a única ferramenta Node.js
make lint test validate
```

Para testar no Cinnamon da VM, clone o repositório lá e rode `make install`, ou envie a árvore de trabalho com `SPICER82_VM=usuario@host tools/sync-vm.sh`.

## Alvos do make

Rode `make help`. A tabela completa está no [CONTRIBUTING.md](../../CONTRIBUTING.md#make-targets).

## Regras de código

- **Spices independentes.** Um applet ou extensão não depende de nada fora da sua pasta em `spices/`, para continuar publicável sozinho no Cinnamon Spices. Os UUIDs terminam em `@oito2`.
- **Traduções.** O app usa o domínio gettext `spicer82`; cada spice usa o próprio UUID como domínio. Os nomes de recursos vistos pelo usuário (modos, tipos de menu, seções) são descritivos e traduzíveis.
- **Licenças.** O Spicer82 é GPL-3.0-or-later. Só adapte código com licença compatível, mantenha os avisos de copyright e registre em [CREDITS.md](../../CREDITS.md). Projetos com licença incompatível (por exemplo, GPL-2.0-only) servem só de inspiração de comportamento; o código não pode ser copiado.
- **Estilo.** JavaScript segue o ESLint, Python segue o ruff e os scripts shell seguem ShellCheck e shfmt. O `.editorconfig` define a indentação.

## Commits e pull requests

- Branches: `feat/<escopo>`, `fix/<escopo>`, `docs/…`, `chore/…`, `refactor/…`.
- Commits seguem o [Conventional Commits](https://www.conventionalcommits.org/pt-br/). O escopo começa pelo componente: `appearance`, `theme`, `menu`, `panels`, `dock`, `workspaces`, `sidebar`, `layouts`, `tools`, `ci`. Exemplo: `feat(menu/search): add keyboard navigation`.
- O pull request precisa do CI verde e entra na `main` por squash. A `main` precisa sempre instalar.
- Atualize o `CHANGELOG.md` em **Unreleased** para toda mudança que o usuário perceba.

## Versões e tags

- **Produto:** cada lançamento do conjunto recebe a tag `vX.Y.Z`. Os pacotes RPM e COPR saem dessas tags.
- **Componente:** quando um applet ou extensão sai sozinho no Cinnamon Spices, recebe também uma tag com o ID: `<id>-vX.Y.Z`, por exemplo `spicer82-menu-v1.0.0`.
- As versões seguem o [SemVer](https://semver.org/lang/pt-BR/). A versão de um spice é o campo `version` do `metadata.json`.
