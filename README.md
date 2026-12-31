# <img src="assets/logo.svg" width="48" alt=""> GAMES - Gerador de Apostas Mega-Sena

Informe quanto quer gastar e quantas dezenas quer marcar. O GAMES calcula quantas apostas cabem no valor e sorteia os números.

**Usar agora:** https://wattsbr.github.io/GAMES/

> **Proibido para menores de 18 anos.** O GAMES é um projeto independente, sem vínculo com a CAIXA ou as Loterias CAIXA. Ele não registra apostas e não aumenta a chance de ganhar. Você decide quanto gasta e responde por isso. Leia os [Termos de uso](https://wattsbr.github.io/GAMES/termos.html).

## O que faz

- Sorteia de 6 a 20 dezenas por aposta, entre 01 e 60, com `crypto.getRandomValues`.
- Calcula os jogos simples de cada aposta: C(n, 6), a R$ 6,00 por jogo.
- No modo **Variável**, completa o saldo com apostas de menos dezenas. No modo **Fixo**, todas as apostas têm as mesmas dezenas.
- Trava o seletor de dezenas na maior aposta que o valor máximo paga.
- Mostra as apostas em um volante. As menores, que completam o saldo, ficam em um volante das sobras.
- Mostra a chance de Sena do conjunto, sem contar jogos repetidos.
- Copia as apostas ou baixa em TXT.
- Funciona sem internet depois da primeira visita.
- Atualiza sozinho: com internet, confere a versão publicada ao abrir, ao voltar para a tela e a cada hora. Se você já estiver usando, avisa antes de trocar. O link **Procurar atualização**, no rodapé, confere na hora.

O preço de R$ 6,00 é o usado em dezembro de 2026. Confira o valor atual nos canais oficiais antes de apostar.

## Instalar

| Sistema | Como instalar |
|---|---|
| Windows, macOS, Linux e Android | No Chrome ou Edge, abra o site e use **Instalar app** |
| iPhone e iPad | No Safari, **Compartilhar > Adicionar à Tela de Início** |
| Mac com Safari | **Arquivo > Adicionar ao Dock** |
| Windows, com instalador | Baixe o `.msi` na [versão mais recente](https://github.com/WattsBR/GAMES/releases/latest) |

Na versão do instalador, quando há uma versão mais nova, o atalho abre o site atualizado no navegador. Os arquivos instalados não mudam, então sem internet vale a versão instalada. Para trocá-la, instale o `.msi` mais recente. A atualização automática existe a partir da versão 1.0.10.

O instalador não tem assinatura digital, então o Windows pode mostrar um alerta. Também dá para baixar o repositório e abrir `index.html`.

## Privacidade

O GAMES não pede cadastro, não usa cookies e não envia a ninguém o que você digita. Com internet, o programa consulta o site para saber se há versão nova. O site é hospedado no GitHub, que registra o endereço IP dos visitantes por segurança. Veja a [Política de privacidade](https://wattsbr.github.io/GAMES/privacidade.html), escrita de acordo com a LGPD.

## Jogo responsável

Aposte só o que pode perder. Não aposte para recuperar perdas ou pagar dívidas. Se o jogo estiver causando sofrimento, procure ajuda:

- [Jogadores Anônimos](https://jogadoresanonimos.com.br/)
- [CVV](https://cvv.org.br/), telefone 188
- uma unidade de saúde do SUS

## Gerar o instalador

Baixe e extraia o `wix314-binaries.zip` do [WiX 3.14.1](https://github.com/wixtoolset/wix3/releases/tag/wix3141rtm) e rode no PowerShell:

```powershell
.\installer\build.ps1 -Wix C:\caminho\do\wix
```

O arquivo sai na pasta `dist`. Antes de cada publicação, aumente `VERSAO` no `index.html`. O instalador e a atualização automática usam esse número.

## Licença

Código sob a [licença MIT](LICENSE). Fonte [Jost](https://github.com/indestructible-type/Jost) sob a [SIL OFL 1.1](assets/fontes/OFL.txt). Mega-Sena e CAIXA são marcas de seus titulares e não são cobertas por essas licenças.
