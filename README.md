# <img src="assets/logo.svg" width="40" alt=""> GAMES - Gerador de Apostas Mega-Sena

Informe quanto quer gastar e quantas dezenas quer marcar. O GAMES calcula quantas apostas cabem no valor e sorteia os números.

**Usar no navegador:** https://wattsbr.github.io/GAMES/

**Instalar como app em qualquer sistema (PWA):** abra o site e

- no Chrome ou Edge (Windows, macOS, Linux e Android), clique em **Instalar app** ou use a opção de instalar no menu do navegador;
- no iPhone ou iPad, abra no Safari e toque em **Compartilhar > Adicionar à Tela de Início**;
- no Safari do Mac, use **Arquivo > Adicionar ao Dock**.

Depois da primeira visita, funciona sem internet.

**Instalar no Windows com MSI:** baixe o arquivo `.msi` na [versão mais recente](https://github.com/WattsBR/GAMES/releases/latest). O instalador não tem assinatura digital, então o Windows pode mostrar um alerta.

## O que faz

- Sorteia de 6 a 20 dezenas por aposta, entre 01 e 60, com `crypto.getRandomValues`.
- Calcula os jogos simples de cada aposta: C(n, 6), a R$ 6,00 por jogo.
- No modo **Variável**, completa o saldo com apostas de menos dezenas. No modo **Fixo**, todas as apostas têm as mesmas dezenas.
- Mostra a chance de Sena do conjunto, sem contar jogos repetidos.
- Copia as apostas ou baixa em TXT.

Para usar sem internet, baixe o repositório e abra `index.html`. Não precisa instalar nada.

## Gerar o instalador

Baixe e extraia o `wix314-binaries.zip` do [WiX 3.14.1](https://github.com/wixtoolset/wix3/releases/tag/wix3141rtm) e rode no PowerShell:

```powershell
.\installer\build.ps1 -Wix C:\caminho\do\wix -Versao 1.0.8
```

O arquivo sai na pasta `dist`. Aumente a versão a cada publicação.

## Créditos

Fonte [Jost](https://github.com/indestructible-type/Jost), sob a licença [SIL OFL 1.1](assets/fontes/OFL.txt).

## Aviso

Projeto independente, sem vínculo com a Caixa ou as Loterias Caixa. O GAMES sorteia números, mas não registra apostas. Proibido para menores de 18 anos.
