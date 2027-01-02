# <img src="assets/logo.svg" width="48" alt=""> GAMES - Gerador de Apostas Mega-Sena

Informe quanto quer gastar e quantas dezenas quer marcar. O GAMES simula quantas apostas cabem no valor e sorteia os números.

**Usar agora:** https://wattsbr.github.io/GAMES/

> **Proibido para menores de 18 anos.** O GAMES é um projeto independente, sem vínculo com a CAIXA ou as Loterias CAIXA. Ele não registra apostas e não aumenta a chance de ganhar. Você decide quanto gasta e responde por isso. Leia os [Termos de uso](https://wattsbr.github.io/GAMES/termos.html).

## Simulações, não sugestões

O GAMES não faz sugestões de apostas. O que ele faz são simulações: a partir do valor máximo que você informa, calcula as combinações que cabem nele e sorteia as dezenas.

- Nenhum valor simulado passa do máximo que você escolheu.
- Os valores e as possibilidades que aparecem na tela são resultados de cálculo, não recomendação de quanto ou em que apostar.
- As dezenas são sorteadas. O GAMES não indica números nem prevê resultados.

## Neutralidade do sorteio

O GAMES é neutro: em cada sorteio, todas as dezenas disponíveis têm a mesma chance, sem favorecer números, faixas, pares ou ímpares.

- Os números vêm de `crypto.getRandomValues`, o gerador seguro do navegador. Os valores que dariam vantagem a algumas dezenas são descartados.
- Na roleta, a dezena é sorteada antes do giro. A força e a posição da roda não influem.
- O sorteio não usa dados da pessoa, apostas salvas nem resultados de concursos anteriores.
- Só entram sem sorteio os números que a própria pessoa marca em **Seus números** ou troca no volante.

Em um teste de 2 de janeiro de 2027, com 1 milhão de apostas de 6 dezenas, cada faixa de dez dezenas ficou entre 16,649% e 16,694%. O esperado é 16,667%. O código é público, e qualquer pessoa pode repetir a conferência.

A neutralidade não aumenta a chance de ganhar: toda combinação de 6 dezenas tem a mesma chance.

## O que faz

- Sorteia de 6 a 20 dezenas por aposta, entre 01 e 60, com `crypto.getRandomValues`.
- Abre sem valor definido. Você digita o valor máximo ou toca em um dos valores de **Escolha um valor ou digite**, no topo, de R$ 6,00 a R$ 504,00, de 6 em 6. Com o valor definido, o topo encolhe para duas linhas, e a faixa de valores abre de novo ao tocar no campo. Se você digitar um valor, nenhum valor oferecido passa dele.
- Calcula os jogos simples de cada aposta: C(n, 6), a R$ 6,00 por jogo.
- No modo **Escolher**, uma tabela mostra as possibilidades que usam o valor inteiro com a quantidade de dezenas do seletor, e você toca em **Gerar** na linha que preferir. Depois de gerar, dá para tocar em uma aposta e trocar, no volante, as dezenas dela, sem alterar a quantidade. No modo **Fixar**, todas as apostas têm a mesma quantidade de dezenas. Se sobrar saldo, um bloco próprio mostra a sobra, com um botão para reduzir o valor e uma tabela das apostas menores que o completam. Elas aparecem na lista como **Aposta complementar**, e a tabela volta se você cancelar. No modo **Distribuir**, não há seletor: o GAMES usa o maior número de dezenas que o valor paga, e o saldo é completado com apostas de menos dezenas.
- Nos modos **Escolher** e **Fixar**, o seletor de dezenas acompanha o valor máximo: vai para a maior aposta que ele paga, até 20 dezenas, e você pode diminuir. O valor máximo aceito é R$ 232.560,00, o preço de uma aposta de 20 dezenas.
- Em **Seus números**, você marca os números que devem entrar em todas as apostas, e o GAMES sorteia os outros. Também dá para tirá-los na **roleta**, um por giro, parando quando quiser.
- Mostra as apostas em um volante. No modo **Distribuir**, as menores, que completam o saldo, ficam em um volante das sobras. No computador, o volante fica ao lado da lista; em telas baixas, **Ver sobras** troca um pelo outro.
- **Sortear na roleta**, no volante, sorteia de novo a aposta que está nele, uma dezena por giro: arraste a roleta ou toque em **Girar**. **Completar** sorteia de uma vez as que faltam, e a aposta só muda quando você toca em **Usar esta aposta**. As dezenas da roleta têm todas a mesma chance, e a força do giro não muda o resultado. O som pode ser desligado no alto da janela.
- Mostra as chances aproximadas de Sena, Quina e Quadra do conjunto. Na Sena, não conta jogos repetidos.
- Se você mudar o valor, o modo ou as dezenas depois de gerar, **Recuperar** traz de volta as que saíram da tela.
- **Salvar** guarda as apostas no aparelho. **Minhas apostas** mostra o último resultado da Mega-Sena e o da Mega da Virada, e confere sozinha as apostas cujo concurso já foi sorteado: busca o resultado no site da CAIXA e mostra a aposta com mais acertos, com as dezenas acertadas em verde, os prêmios e o valor pelo rateio divulgado. **Conferir** faz o mesmo quando você muda o concurso.
- **Compartilhar** envia as apostas por outro aplicativo, como o WhatsApp.
- **Dividir entre** mostra quanto cada pessoa paga, com a soma sempre igual ao valor das apostas. É só uma conta: não é o bolão oficial da CAIXA.
- **Imprimir** põe no papel, ou em PDF, só a lista das apostas.
- Copia as apostas ou baixa em TXT, no arquivo `games-apostas-mega-sena.txt`, que vai para a pasta de downloads do aparelho. **Cancelar**, no fim da lista, descarta as apostas e volta para a tabela, onde, no modo **Escolher**, a possibilidade aparece como **Já geradas** até você mudar o valor ou as dezenas, ou até gerar todas.
- Tem modo claro e escuro: segue o aparelho, e o botão no topo troca na hora.
- Funciona sem internet depois da primeira visita, menos a conferência de resultados.
- Atualiza sozinho: com internet, confere a versão publicada ao abrir, ao voltar para a tela e a cada hora. Se você já estiver usando, avisa antes de trocar. O link **Procurar atualização**, no rodapé, confere na hora.

O preço de R$ 6,00 e as chances de Sena conferem com a [página da Mega-Sena nas Loterias CAIXA](https://loterias.caixa.gov.br/Paginas/Mega-Sena.aspx), consultada em 31 de dezembro de 2026. Confira o valor atual nos canais oficiais antes de apostar.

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

O GAMES não pede cadastro, não usa cookies e não envia a ninguém o que você digita. As apostas salvas ficam só no aparelho. Ao salvar, conferir ou abrir **Minhas apostas**, o programa consulta o site da CAIXA, que recebe o endereço IP e, na conferência, o número do concurso, mas não as apostas. Com internet, o programa consulta o site para saber se há versão nova. O site é hospedado no GitHub, que registra o endereço IP dos visitantes por segurança. Veja a [Política de privacidade](https://wattsbr.github.io/GAMES/privacidade.html), escrita de acordo com a LGPD.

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

© 2026–2027 WattsBR. Todos os direitos reservados. Usar o GAMES é gratuito, e o código pode ser lido para estudo e conferência. Copiar, modificar, redistribuir ou publicar o programa depende de autorização, conforme a [licença](LICENSE). As versões até a 1.2.7 continuam sob a licença MIT.

Fonte [Jost](https://github.com/indestructible-type/Jost) sob a [SIL OFL 1.1](assets/fontes/OFL.txt). Mega-Sena e CAIXA são marcas de seus titulares e não são cobertas por essas licenças.
