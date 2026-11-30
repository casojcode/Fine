# Cria (ou corrige) as tags de versão do Fine no GitHub, com o texto de cada versão do CHANGELOG.
# Uso: clique duas vezes em ferramentas\criar-tags.bat. Precisa do Git instalado e desta pasta ser uma cópia (clone) do repositório.
$ErrorActionPreference = 'Continue'
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
function Fim($ok) { Write-Host ''; if ($ok) { Write-Host 'Pronto.' -ForegroundColor Green } ; Read-Host 'Enter para sair'; exit $(if ($ok) {0} else {1}) }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Write-Host 'O Git não está instalado (https://git-scm.com/download/win).' -ForegroundColor Red; Fim $false }
git rev-parse --is-inside-work-tree 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host "Esta pasta não é uma cópia do repositório: $raiz" -ForegroundColor Red; Fim $false }

Write-Host 'Baixando o histórico e as tags do GitHub...'
git fetch origin --tags --force
if ((git rev-parse --is-shallow-repository) -eq 'true') { git fetch origin --unshallow }

$versoes = @(
  @{ Tag = 'pessoal-v1.0'; Commit = '3ba9d129a78bb1af31086634928abd93933b0b09'; Msg = @'
Fine pessoal v1.0 — 14/11/2026

- Primeira versão com Firebase e login Google.
- Telas Lançar, Extrato, Resumo, Relatórios e Mais.
- Relatórios de planejamento e economias; Dívidas movidas para Mais.
- Excel completo (formato do modelo) e Excel backup; importação de backup.
- Nova navegação: Início · Extrato · (+) Lançar · Planejar · Mais. O app continua abrindo em Lançar (botão + central).
- Início: resumo do mês, comprometido x livre, quadro "Atenção" (metas estouradas, fixos estimados, meses que vão fechar no vermelho), próximos 10 dias de vencimentos e os 5 maiores grupos com "Ver todos".
- Planejar com sub-abas: Orçamento (gasto por grupo, orçado x realizado, para onde vai, receitas por fonte), Projeção (12 meses, gráfico de 6 meses, quanto sobrou), Economias e Dívidas.
- Dívidas saiu de Mais; Resumo e Relatórios foram absorvidos por Início e Planejar.
- Tema escuro por padrão; em Mais › Aparência dá para escolher Escuro, Claro ou Igual ao celular (a escolha fica salva no aparelho).

Obs.: nesta versão o app ainda ficava na raiz do repositório (antes das pastas pessoal/ e comercial/).
'@ },
  @{ Tag = 'pessoal-v1.1'; Commit = '931037331f2cd576a9195e9b1483cd819572e5e3'; Msg = @'
Fine pessoal v1.1 — 17/11/2026

- Publicada no Cloudflare Pages (fine-pessoal.pages.dev), pasta `pessoal/`.
- Nome provisório fin$nce.
'@ },
  @{ Tag = 'comercial-v0.1'; Commit = '931037331f2cd576a9195e9b1483cd819572e5e3'; Msg = @'
Fine comercial v0.1 — 17/11/2026

- Primeira versão de teste: sem login e sem servidor, dados no aparelho de quem usa.
- Instalável e funciona sem internet.
- Aviso para fazer backup a cada 30 dias.
'@ },
  @{ Tag = 'pessoal-v1.2'; Commit = '781bf5ab3f15134953fd5de2ff71515763183afe'; Msg = @'
Fine pessoal v1.2 — 17/11/2026

- Logo Fine (opção 6): "fin" + cifrão formado pelo "e" e pelo "a".
- Nome do app: Fine. Ícone na aba do navegador e na tela inicial.
- Exportações: `fine-completo-AAAA.xlsx` e `fine-backup-AAAA-MM-DD.xlsx`.
'@ },
  @{ Tag = 'comercial-v0.2'; Commit = '781bf5ab3f15134953fd5de2ff71515763183afe'; Msg = @'
Fine comercial v0.2 — 17/11/2026

- Logo Fine (opção 6) e novos ícones do app.
- Nome Fine no app instalado.
'@ },
  @{ Tag = 'pessoal-v1.3'; Commit = 'd35f7a7602dd38663bfbf40e50c5c9b48ea64460'; Msg = @'
Fine pessoal v1.3 — 2026-11-17

- Grupos e subgrupos: renomear e excluir tocando no nome; ao excluir um grupo com lançamentos, escolhe-se o grupo de destino (lançamentos, fixos e meta vão junto). DÍVIDAS e ANTECIPAÇÃO são protegidos.
- Grupos e subgrupos sempre em ordem alfabética; vários subgrupos de uma vez (separados por vírgula ou um por linha).
- Tela Lançar: mostra os 6 grupos e 6 subgrupos mais usados (últimos 4 meses) e um botão "⋯ mais" com o restante.
- Fixos recorrentes (valor igual todo mês) e não recorrentes (valor varia): os não recorrentes entram com a média dos 3 últimos valores confirmados, marcados como "estimado", até o valor real ser informado.
- Edição de lançamento: marcar como fixo (com término opcional) e como recorrente ou não; em lançamento já fixo, alterar recorrência, usar o valor nos próximos meses ou encerrar o fixo.
- Compra parcelada: "Valor é o total" vem primeiro e já marcado.
- Correção: a descrição do lançamento anterior não volta mais ao campo no celular.
- Teste local (localhost) usa dados separados dos reais.
- Dívidas: juros efetivos com 3 casas decimais, ao mês ou ao ano (padrão: financiamento ao ano; empréstimo e consignado ao mês), com a taxa equivalente na outra unidade.
- Dívidas: preenchidos dois entre parcela (1ª parcela no SAC), nº de parcelas e juros, o terceiro é calculado, em Price e SAC; aviso quando os três não batem.
- Dívidas: ponto de partida pelo saldo de hoje ou pelos dados do contrato (valor, prazo total e 1ª parcela), com saldo atual e parcelas pagas calculados.
- Dívidas: encargos mensais opcionais (seguros, taxas), somados ao lançamento sem entrar no cálculo de juros.
- Dívidas: resumo antes de salvar (total a pagar, juros, encargos, 1ª e última parcela no SAC, quitação).
- Correção: botões de opção não somem mais em formulários longos.
'@ },
  @{ Tag = 'pessoal-v1.3.1'; Commit = 'c8db0187a22187a38d9508fc97b311989dee5a60'; Msg = @'
Fine pessoal v1.3.1 — 2026-11-17

- Instalável como aplicativo: ao adicionar à tela inicial, abre em tela cheia, sem a barra do navegador.
- Início esconde os quadros Atenção e Próximos 10 dias quando estão vazios.
'@ },
  @{ Tag = 'pessoal-v1.4'; Commit = '2035fd26216b740f61971bedddc1592cd3610f0f'; Msg = @'
Fine pessoal v1.4 — 2026-11-18

- Botão voltar do Android: fecha a folha aberta (como Cancelar) e volta das páginas de Mais; da primeira aba, volta para Lançar.
- Mais › Cartões: ferramenta temporária para mover parcelas antigas para PARCELAS ANTERIORES (usada uma vez e removida).
- Mais › Cartões: Lançar parcelas da fatura em andamento, várias compras de uma vez (parcela, atual e total), no grupo escolhido ou em PARCELAS ANTERIORES (criado como necessidade).
- Dívidas descontadas em folha: escolha de qual receita sai o desconto; depois da última parcela, a projeção prevê o valor de volta como receita e o Início avisa para atualizar o salário (com valor sugerido) ou ignorar.
- Metas por grupo: meta sugerida em cada grupo (média dos meses completos desde o início do controle, com corte de até 15% na parte variável quando passa da regra 50/30/20), com a origem da sugestão e botões Aplicar e Aplicar todas.
- Comprometido e livre: comprometido em vermelho suave (vermelho → amarelo → verde).
- Extrato redesenhado: período em botões (Mês, 3M, 6M, Ano, Tudo) ligado ao seletor do topo, que mostra o intervalo e anda no tamanho do período; filtros ativos em chips com ✕ e botão Filtrar que abre uma folha com tipo, grupo, subgrupos e forma de pagamento.
- Extrato com filtros de tipo, grupo, subgrupos (um ou mais), período (mês, 3, 6 meses, ano, desde o início) e forma de pagamento; em períodos longos mostra total, média por mês e subtotal de cada mês.
- Início › Contas do mês: fixos, parcelas de dívidas e faturas de cartão do mês, com botão Paguei, aviso de atrasada e total pago; pagas ficam recolhidas. Próximos 10 dias ignora o que já foi pago.
- Dívidas cadastradas pelo contrato passam a lançar a parcela do mês atual (e de todo mês desde o início do controle), não só a partir do mês seguinte.
- Gráfico de 6 meses e Quanto sobrou começam no mês de início do controle e avançam a partir dele (meses futuros aparecem apagados, como previsão).
- Orçado e realizado agora é mês a mês (desde o início do controle), com total do período e o que ficou fora do orçamento; tocar no mês abre os grupos dele. Início automático ignora compras parceladas lançadas com data antiga.
- Início do controle: data automática (1º lançamento feito à mão) ou escolhida em Mais. Orçado x realizado, quanto sobrou, gráfico de 6 meses, para onde vai, receitas por fonte, médias, dicas e projeção só consideram o período a partir dela; o mês de início conta proporcionalmente.
- Login com e-mail e senha (entrar, criar conta e esqueci a senha), além do Google. Exige ativar E-mail/senha no Firebase.
- Dívidas › Já comprometido: parcelas de dívidas em vermelho.
- Correção: compras no cartão que caem na fatura do mês seguinte passam a contar na ordem dos grupos do Lançar.
- Lançar: a ordem dos grupos e subgrupos segue o que você mais lança à mão (fixos, dívidas e parcelas automáticas não contam), com mais peso para os meses recentes.
- Planejar › Dicas: regra 50/30/20 aplicada à renda e ao histórico (metas sugeridas com botão Aplicar), reserva de emergência, peso das dívidas e qual quitar primeiro, onde cortar e quanto investir por mês. Classificação dos grupos e renda ajustáveis.
- Subgrupos podem ser movidos para outro grupo, levando lançamentos e fixos antigos. Restaurante passa a ficar em Lazer na configuração inicial.
- Demonstração com mais gastos de estilo de vida (delivery, compras online) para exibir as dicas.
- Modo demonstração: na tela de entrada, "Experimentar sem conta" abre o app com dados de exemplo (fixos, cartão, parcelas, dívidas e investimentos) para testar tudo; nada é salvo.
- Login: o Google sempre pergunta qual conta usar, permitindo entrar com outra conta depois de sair.
- Extrato: lançamentos previstos dos meses futuros (receitas e despesas fixas, parcelas de dívidas) podem ser abertos e editados; ao salvar, ficam registrados naquele mês. Excluir um previsto tira só daquele mês.
- Topo e barra de baixo ficam fixos; só o conteúdo do meio rola (corrige a barra sumindo ao rolar no celular).
- Aviso de direitos reservados no app e arquivo LICENSE; repositório passa a ser privado e a ponte antiga do GitHub Pages foi removida.
- Funciona sem internet: o app fica guardado no aparelho (service worker), abre offline com os últimos dados e envia os lançamentos quando a conexão voltar.
- iPhone: botão + não fica mais cortado, a barra de baixo respeita a área do gesto de início e o campo de data não passa da borda.
- Planejar › Economias reformulado: cadastro de investimentos (tipo, instituição, meta, rentabilidade esperada em % do CDI ou % a.a., liquidez/vencimento).
- Atualização mensal de aportes, resgates e saldo de cada investimento; o app calcula o rendimento do mês e do ano e compara com o esperado.
- Patrimônio, cashback e tabela do ano (aplicado, cashback, rendeu, patrimônio).
- Aportes não entram como despesa: o mês mostra quanto sobrou, quanto foi aplicado e quanto ficou livre.
- Valores antigos de Caixinha e Outros investimentos convertidos automaticamente em investimentos.
- Início avisa quando um investimento vence nos próximos 30 dias.
- Excel completo e Excel backup acompanham o novo formato.

Obs.: esta tag marca o que estava publicado em 18/11/2026. Alguns itens listados na v1.4 do CHANGELOG entraram depois (21 a 29/11) e estão na tag pessoal-v1.5.
'@ },
  @{ Tag = 'pessoal-v1.5'; Commit = '876d5d593f9bcd690da3f5f6ea9119a3e517413c'; Msg = @'
Fine pessoal v1.5 — 2026-11-25

- Planejar › Projeção: gastos variáveis estimados pelas metas enquanto não houver 3 meses fechados (por grupo, meses reais + meta menos o já previsto no grupo). O histórico começa no primeiro mês fechado com gasto do dia a dia; valores com estimativa aparecem com "~". O alerta de mês no vermelho do Início usa a mesma estimativa.
- Comprometido e livre (Início e Relatórios): no mês corrente mostra "Sobra até agora" e a previsão no fim do mês, descontando o que falta gastar até a meta de cada grupo.
- Dívidas › Saldo de hoje: com parcela, nº de parcelas restantes e juros preenchidos, o saldo devedor pode ficar vazio e é calculado.
- Dívidas › Dados do contrato: campo opcional "Correção monetária (% a.m.)" para contratos corrigidos por índice (ex.: TR); o saldo é corrigido todo mês antes dos juros. Cada dívida mostra os juros pagos até agora.
- Lançar: formas de pagamento numa linha só, com rolagem para o lado, ordenadas pelas que você mais usa (o botão Lançar não desce mais).

Obs.: esta tag também inclui os itens da v1.4 que entraram entre 21 e 29/11/2026.
'@ },
  @{ Tag = 'week-v1.0'; Commit = 'c0770f40bab2e53c33654cbf1a4945d0b401e06d'; Msg = @'
Fine Week v1.0 — 2026-11-29

- Primeira versão do Fine Week: agenda semanal no celular, com a semana inteira numa página só (segunda a domingo).
- Cada dia tem compromissos com horário e checklist de tarefas; no topo, Notas da semana com o progresso das tarefas.
- Tarefas não feitas passam sozinhas para hoje, com a etiqueta "Atrasada N dias · de <dia>"; no dia de origem fica a linha "passou p/ hoje" (ou "feita em dd/mm").
- Lançar: compromisso, tarefa ou nota da semana, escolhendo o dia e o horário. Tocar num item abre para editar ou excluir.
- Busca em todas as semanas, navegação entre semanas e toque no título para voltar a hoje.
- Visual igual ao Fine Finance (fonte IBM Plex, mesmas cores e componentes); tema automático, claro ou escuro (Ajustes).
- Mesmo login e mesmo Firebase do Fine pessoal; funciona sem internet e envia quando a conexão voltar. Instalável como aplicativo.
- Pendente: avisos de compromisso no horário (via Capacitor, versão Android).
'@ },
  @{ Tag = 'week-v1.1'; Commit = 'efa50d109276dd691706d92ea1ddc2bf8026056d'; Msg = @'
Fine Week v1.1 — 2026-11-29

- Visualização Dia, Semana ou Mês, escolhida no topo da agenda. O app abre sempre em Semana.
- Mês: calendário com pontos por dia (compromissos, tarefas e atrasadas); tocar num dia abre esse dia.
- Dia: só o dia escolhido, com setas para o dia anterior e o seguinte.
- A aba de baixo "Semana" passa a se chamar "Agenda"; tocar nela de novo volta para a semana de hoje.
- Novo logo e ícone: o "e" dentro de uma folha de calendário.
'@ }
)

$utf8 = New-Object System.Text.UTF8Encoding($false)
$tmp = Join-Path $env:TEMP 'fine-tag-msg.txt'
foreach ($v in $versoes) {
  git cat-file -e "$($v.Commit)^{commit}" 2>$null
  if ($LASTEXITCODE -ne 0) { Write-Host "Commit da $($v.Tag) não encontrado. Rode 'git pull' e tente de novo." -ForegroundColor Red; Fim $false }
  [IO.File]::WriteAllText($tmp, $v.Msg, $utf8)
  git -c core.quotepath=off tag -a -f $v.Tag $v.Commit -F $tmp | Out-Null
  Write-Host ("  {0,-16} -> {1}" -f $v.Tag, $v.Commit.Substring(0,7))
}
Remove-Item $tmp -ErrorAction SilentlyContinue

Write-Host ''
Write-Host 'Removendo a tag com nome errado (pessoal-v.1.2)...'
git tag -d 'pessoal-v.1.2' 2>$null | Out-Null
git push origin ':refs/tags/pessoal-v.1.2' 2>$null

Write-Host 'Enviando as tags para o GitHub...'
$nomes = $versoes | ForEach-Object { "refs/tags/$($_.Tag)" }
git push --force origin @nomes
if ($LASTEXITCODE -ne 0) { Write-Host 'O envio falhou. Confira se você está logado no GitHub neste computador.' -ForegroundColor Red; Fim $false }
Write-Host ''
Write-Host 'As versões aparecem em github.com/casojcode/Fine/tags'
Fim $true
