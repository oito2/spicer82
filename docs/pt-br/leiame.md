# Spicer82

**Desktop moderno para o Cinnamon**, por [OITO2](https://oito2.com).

🌐 **Idioma:** [English](../../README.md) · Português

> **Status:** início do desenvolvimento. Nada aqui está pronto para uso; o primeiro lançamento público é a versão 1.0, com todos os componentes abaixo, para Fedora e Linux Mint.

## Visão geral

O Spicer82 moderniza o **Cinnamon 6.8+** sem fork: um tema, applets, extensões e um app que aplica tudo. Funciona nas sessões X11 e Wayland.

O **Spicer82 Appearance** troca a área de trabalho entre modos prontos:

| Modo | Disposição |
|---|---|
| **Clássico** | Painel colado na parte de baixo da tela. |
| **Moderno** | Painel inferior flutuante, que cola quando uma janela é maximizada. |
| **Elegante** | Barra superior e dock. |
| **Lateral** | Barra superior e painel vertical à esquerda. |

O app também guarda um backup da área de trabalho atual e restaura a original.

## Componentes

| Componente | Tipo | ID | Marco |
|---|---|---|---|
| Spicer82 Appearance | App (Python, GTK 3, XApp) | `com.oito2.Spicer82.Appearance` | 0.1 |
| Spicer82 Theme | Tema Cinnamon e GTK 3, claro e escuro | `Spicer82` | 0.2 |
| Spicer82 Panels | Extensão que muda o estilo dos painéis nativos quando há janela maximizada | `spicer82-panels@oito2` | 0.3 |
| Spicer82 Menu | Applet com 6 tipos de menu | `spicer82-menu@oito2` | 0.4 |
| Spicer82 Dock | Extensão, uma dock flutuante | `spicer82-dock@oito2` | 0.5 |
| Spicer82 Workspaces | Extensão, uma visão geral das áreas de trabalho, com um applet indicador | `spicer82-workspaces@oito2`, `spicer82-workspaces-indicator@oito2` | 0.6 |
| Spicer82 Sidebar | Extensão, um painel lateral com ajustes rápidos, mídia, calendário e notificações, com um applet de botão | `spicer82-sidebar@oito2`, `spicer82-sidebar-button@oito2` | 0.7 |

Os marcos 0.1 a 0.7 são internos e não são publicados.

Cada applet e extensão continua publicável sozinho no [Cinnamon Spices](https://cinnamon-spices.linuxmint.com).

## Desenvolvimento

```bash
make help                              # lista os alvos
make lint test validate                # o que o CI roda
make install                           # instala o app em ~/.local
make install SPICE=<uuid>              # instala um applet ou extensão para o usuário
make reload SPICE=<uuid>               # recarrega no Cinnamon em execução
```

Veja o [guia de contribuição](contribuindo.md) para o ambiente, as convenções e as tags de lançamento.

## Licença

[GPL-3.0-or-later](../../LICENSE). Os trabalhos de terceiros usados no Spicer82 estão em [CREDITS.md](../../CREDITS.md).

O Spicer82 é um projeto independente da OITO2, sem vínculo nem endosso do projeto Linux Mint.
