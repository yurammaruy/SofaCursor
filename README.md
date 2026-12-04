<div align="center">

<img src="assets/banner.png" width="100%" alt="SofaCursor: seu controle vira mouse, sem levantar do sofá">

[![Baixar grátis](https://img.shields.io/badge/Baixar_grátis-2A62B8?style=for-the-badge)](https://github.com/yurammaruy/SofaCursor/releases/latest)
[![Visitar o site](https://img.shields.io/badge/Visitar_o_site-5F6875?style=for-the-badge)](https://yurammaruy.github.io/SofaCursor/)

![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-5F6875)
![Controles](https://img.shields.io/badge/Xbox%20%7C%20PlayStation%20%7C%20genérico-5F6875)
![Idiomas](https://img.shields.io/badge/idiomas-9-2A62B8)
![Downloads](https://img.shields.io/github/downloads/yurammaruy/SofaCursor/total)

**Português** · [English](README.en.md)

</div>

---

Vídeo na TV, o mouse longe e você confortável no sofá? Pegue o controle. O **SofaCursor** transforma gamepads em mouse no Windows, com um único arquivo.

## ✨ Por que você vai gostar

| | Recurso | O que faz |
|:---:|---|---|
| <img src="assets/icones/controle.png" width="44" alt=""> | **Controle compatível** | Xbox (XInput), PlayStation e genéricos |
| <img src="assets/icones/mouse.png" width="44" alt=""> | **Mouse completo** | Mover, clicar, clique direito, arrastar e rolar a página (analógico direito), com ajuste de velocidade e gatilhos L2 / R2 |
| <img src="assets/icones/teclado.png" width="44" alt=""> | **Liga em um toque** | `Ctrl + Alt + F9` ou `START + SELECT` |
| <img src="assets/icones/pausa.png" width="44" alt=""> | **Pausa em jogos** | Desliga sozinho quando detecta um jogo |
| <img src="assets/icones/idiomas.png" width="44" alt=""> | **9 idiomas** | Português, English, Español, Français, Italiano, Deutsch, Русский, 中文, 日本語 |
| <img src="assets/icones/temas.png" width="44" alt=""> | **Do seu jeito** | Temas claro, escuro e alto contraste, com tamanho ajustável |

## 🚀 Comece em 3 passos

<img src="assets/passos.png" width="100%" alt="Passo 1: baixar. Passo 2: conectar o controle. Passo 3: clicar em Ligar.">

1. Baixe o **SofaCursor.cmd** em [Releases](https://github.com/yurammaruy/SofaCursor/releases/latest).
2. Conecte o controle (USB ou Bluetooth) e dê dois cliques no arquivo.
3. Clique em **Ligar**. Pronto.

Na primeira execução, se não houver um Python compatível, o programa baixa o Python 3.13 do site oficial **python.org**, confere a assinatura digital e instala apenas para o seu usuário.

## 🎮 Controles

| Ação | Controle |
|---|---|
| Mover o cursor | Analógico esquerdo |
| Movimento fino | Direcional (setas) |
| Rolar a página (cima, baixo, esquerda, direita) | Analógico direito |
| Clique esquerdo | L1 / LB (pode trocar) |
| Clique direito | R1 / RB (pode trocar) |
| Ligar / desligar | START + SELECT (fixo) ou Ctrl + Alt + F9 |

No Xbox, SELECT é o botão BACK. No PlayStation, use SHARE + OPTIONS.

## 🔒 Segurança e transparência

- O código é aberto para leitura: o `.cmd` é texto puro.
- Nenhuma coleta de dados. A internet só é usada para baixar o Python, quando necessário.
- O arquivo tem uma **trava de integridade**: se o programa for modificado por engano ou corrompido, ele não executa.
- Confira o download comparando com o [SHA256SUMS.txt](SHA256SUMS.txt): `certutil -hashfile SofaCursor.cmd SHA256`
- Baixe somente deste repositório.

## ❓ Perguntas comuns

**O Windows mostrou "O Windows protegeu o computador".** Isso é comum com scripts baixados sem assinatura. Confira o SHA-256 e, se confiar, clique em *Mais informações* → *Executar assim mesmo*.

**Não funciona em uma janela de administrador.** O Windows bloqueia; execute o SofaCursor como administrador.

**O jogo não foi detectado.** A detecção cobre pastas comuns de lojas e a maioria dos jogos em tela cheia. [Conte qual foi](https://github.com/yurammaruy/SofaCursor/issues).

**Funciona junto com o Steam?** Se o cursor se mover em dobro, desative a configuração de controle para desktop do Steam.

## 💬 Ajude o projeto

Gostou? Deixe uma ⭐, compartilhe com quem usa o PC na TV e [conte sua experiência](https://github.com/yurammaruy/SofaCursor/issues).

## 📄 Licença

Gratuito para usar e compartilhar **sem alterações**. Veja [LICENSE](LICENSE).

Feito por [yurammaruy](https://github.com/yurammaruy).
