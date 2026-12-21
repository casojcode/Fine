# Histórico de versões

Registro das mudanças de cada versão do Fine. A mais recente fica no topo.
Cada versão publicada também tem uma *tag* no GitHub (aba **Releases/Tags**), para dar para voltar a ela.

Numeração: `MAIOR.MENOR`. Muda o MENOR em melhorias e correções; muda o MAIOR quando algo deixa de ser compatível (por exemplo, o formato dos dados).

---

## Week

### week-v1.6 — 2026-12-21
- Nova aba **Rotinas** no lugar de Notas (barra: Agenda · Treino · Rotinas).
- Rotinas valem pontos: **positivas** somam quando você faz, **negativas** descontam se acontecer, e **escolhas** (ex.: Banho: Frio +5 | Quente −5) valem a opção tocada.
- Frequência: todo dia, X vezes por semana (bônus de +10 ao bater a meta da semana) ou dias certos.
- **Placar do dia** com meta (padrão 30), barra de progresso e frase motivacional conforme o placar (frases do app e as suas).
- **Semana em barras** com a linha da meta, **níveis da semana** (Bronze 50%, Prata 75%, Ouro 100% da meta × 7), **sequências** e **recordes** (melhor dia, melhor semana, maior sequência).
- Dá para marcar até 7 dias atrás. A rotina ligada ao Treino (Exercício) é marcada sozinha no dia em que há treino registrado.
- Começa com rotinas sugeridas (Exercício, Banho, Água 2 L, Leitura 20 min, Dormir antes das 23h, Doce ou refrigerante), que você edita ou apaga em "Minhas rotinas".
- Agenda: o cartão de Hoje mostra "Rotinas +N de 30"; o resumo das Notas da semana abre a folha para ler e editar.
- Dados em `users/{uid}/rotinas/cfg` e `users/{uid}/rotinas/{AAAA-Www}` (as regras do Firestore já cobrem).

### week-v1.5 — 2026-12-20
- Aba Treino: novo cartão **Peso**, com a última pesagem e quanto mudou no período.
- Registrar peso: valor em kg (aceita vírgula) e o dia; uma pesagem por dia (registrar de novo no mesmo dia troca a anterior). Tocar numa pesagem da lista abre para alterar ou apagar.
- Gráfico da evolução do peso com períodos de 30 dias, 90 dias, 1 ano ou tudo; tocar ou passar o dedo mostra a data e o peso de cada pesagem (também pelas setas do teclado).
- Lista das últimas pesagens com a diferença para a anterior, e "Ver todas".
- Dados em `users/{uid}/treino/peso` (as regras do Firestore já cobrem).

### week-v1.4 — 2026-12-20
- Nova barra de baixo: pílula flutuante com **Agenda · Treino · Notas** (a aba ativa mostra o nome) e um botão separado de **Lançar**.
- Ajustes saiu da barra: agora abre pela engrenagem no topo, ao lado da busca.
- Topo da agenda reorganizado: setas, data (toque volta para hoje) e um botão com a visualização atual (Dia · Semana · Mês) que abre um menu.
- Faixa com os 7 dias da semana, com pontos de treino, compromisso, tarefa e atrasada. Na Semana, tocar num dia leva até ele; no Dia, troca o dia mostrado.
- Na Semana, as Notas viram um resumo de uma linha com o anel de progresso; tocar abre a nova aba **Notas**.
- Nova aba **Notas**: as notas de cada semana (a atual primeiro), com o progresso das tarefas, editar e "Ver semana"; busca em todas as semanas no topo.

### week-v1.3 — 2026-12-05
- Treino: contador do mês por divisão (ex.: A 4×, B 4×, C 3×), com barra; a divisão com 2 ou mais treinos a menos que a mais feita aparece como "ficando para trás".

### week-v1.2 — 2026-12-05
- Nova aba **Treino** na barra de baixo (Agenda · Treino · Lançar · Ajustes).
- Cadastro da divisão da academia (A, B, C…), com nome, exercícios ou observações, e meta de treinos por semana.
- "Treinei hoje" marca o próximo treino do rodízio; dá para escolher outro, registrar em outro dia, alterar ou apagar.
- Treino da semana com a meta, e lista dos treinos do mês.
- O treino feito aparece no dia da agenda e com um ponto verde na visão Mês.

### week-v1.1 — 2026-11-29
- Visualização Dia, Semana ou Mês, escolhida no topo da agenda. O app abre sempre em Semana.
- Mês: calendário com pontos por dia (compromissos, tarefas e atrasadas); tocar num dia abre esse dia.
- Dia: só o dia escolhido, com setas para o dia anterior e o seguinte.
- A aba de baixo "Semana" passa a se chamar "Agenda"; tocar nela de novo volta para a semana de hoje.
- Novo logo e ícone: o "e" dentro de uma folha de calendário.

### week-v1.0 — 2026-11-29
- Primeira versão do Fine Week: agenda semanal no celular, com a semana inteira numa página só (segunda a domingo).
- Cada dia tem compromissos com horário e checklist de tarefas; no topo, Notas da semana com o progresso das tarefas.
- Tarefas não feitas passam sozinhas para hoje, com a etiqueta "Atrasada N dias · de <dia>"; no dia de origem fica a linha "passou p/ hoje" (ou "feita em dd/mm").
- Lançar: compromisso, tarefa ou nota da semana, escolhendo o dia e o horário. Tocar num item abre para editar ou excluir.
- Busca em todas as semanas, navegação entre semanas e toque no título para voltar a hoje.
- Visual igual ao Fine Finance (fonte IBM Plex, mesmas cores e componentes); tema automático, claro ou escuro (Ajustes).
- Mesmo login e mesmo Firebase do Fine pessoal; funciona sem internet e envia quando a conexão voltar. Instalável como aplicativo.
- Pendente: avisos de compromisso no horário (via Capacitor, versão Android).

---

## Pessoal

### pessoal-v1.6 — 2026-12-16
- Renda extra não entra mais na projeção nem na renda das Dicas: uma renda avulsa não vira renda de todos os meses. Contam só as receitas fixas (e os lançamentos que repetem um fixo); a média da renda extra aparece à parte, como "não entra". Sem nenhuma receita fixa cadastrada, as Dicas usam todas as receitas, com aviso para cadastrar o salário.
- Ao lançar uma receita avulsa, o aviso explica que ela já conta no saldo do mês, mas não na projeção e nas dicas.
- Início do controle: passa a ser o 1º **gasto** à vista (receitas não contam) e fica gravado na primeira vez. Um lançamento com data anterior não muda mais o início sozinho: o aviso de Lançar e um alerta no Início perguntam se você quer antecipar ou manter a data.

### pessoal-v1.5 — 2026-11-25
- Planejar › Projeção: gastos variáveis estimados pelas metas enquanto não houver 3 meses fechados (por grupo, meses reais + meta menos o já previsto no grupo). O histórico começa no primeiro mês fechado com gasto do dia a dia; valores com estimativa aparecem com "~". O alerta de mês no vermelho do Início usa a mesma estimativa.
- Comprometido e livre (Início e Relatórios): no mês corrente mostra "Sobra até agora" e a previsão no fim do mês, descontando o que falta gastar até a meta de cada grupo.
- Dívidas › Saldo de hoje: com parcela, nº de parcelas restantes e juros preenchidos, o saldo devedor pode ficar vazio e é calculado.
- Dívidas › Dados do contrato: campo opcional "Correção monetária (% a.m.)" para contratos corrigidos por índice (ex.: TR); o saldo é corrigido todo mês antes dos juros. Cada dívida mostra os juros pagos até agora.
- Lançar: formas de pagamento numa linha só, com rolagem para o lado, ordenadas pelas que você mais usa (o botão Lançar não desce mais).

### pessoal-v1.4 — 2026-11-18
- Botão "Voltar ao tamanho normal" no topo da tela, com cor contrastante (não fica mais por cima do Lançar).
- iPhone: campos com texto de 16px (o Safari não dá mais zoom sozinho ao tocar num campo, que deixava a tela com rolagem lateral); botão "Voltar ao tamanho normal" quando a tela está com zoom; Mais › Aparência › Tamanho do texto (Normal, Grande, Maior), que aumenta e reorganiza a tela.
- Editar parcela com "aplicar às próximas": agora leva também a forma de pagamento e, se a fatura mudar de mês, desloca as parcelas seguintes igual.
- Gastos pela data da compra (consumo): relatórios Mês e Tendências, metas e gráficos por grupo contam compras no cartão no mês em que foram feitas. Relatório Mês mostra Consumo e Pago no mês; no mês em andamento compara até o mesmo dia.
- Últimos lançamentos: botão "Mostrar mais" (15 por vez) e "Recolher".
- Mais › Relatórios e análises: abas Mês, Tendências, Hábitos e Futuro, com destaques automáticos, e botão Gerar PDF (relatório completo para salvar ou imprimir).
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

### pessoal-v1.3.1 — 2026-11-17
- Instalável como aplicativo: ao adicionar à tela inicial, abre em tela cheia, sem a barra do navegador.
- Início esconde os quadros Atenção e Próximos 10 dias quando estão vazios.

### pessoal-v1.3 — 2026-11-17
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

### pessoal-v1.2 — 17/11/2026
- Logo Fine (opção 6): "fin" + cifrão formado pelo "e" e pelo "a".
- Nome do app: Fine. Ícone na aba do navegador e na tela inicial.
- Exportações: `fine-completo-AAAA.xlsx` e `fine-backup-AAAA-MM-DD.xlsx`.

### pessoal-v1.1 — 17/11/2026
- Publicada no Cloudflare Pages (fine-pessoal.pages.dev), pasta `pessoal/`.
- Nome provisório fin$nce.

### pessoal-v1.0 — 14/11/2026
- Primeira versão com Firebase e login Google.
- Telas Lançar, Extrato, Resumo, Relatórios e Mais.
- Relatórios de planejamento e economias; Dívidas movidas para Mais.
- Excel completo (formato do modelo) e Excel backup; importação de backup.
- Nova navegação: Início · Extrato · (+) Lançar · Planejar · Mais. O app continua abrindo em Lançar (botão + central).
- Início: resumo do mês, comprometido x livre, quadro "Atenção" (metas estouradas, fixos estimados, meses que vão fechar no vermelho), próximos 10 dias de vencimentos e os 5 maiores grupos com "Ver todos".
- Planejar com sub-abas: Orçamento (gasto por grupo, orçado x realizado, para onde vai, receitas por fonte), Projeção (12 meses, gráfico de 6 meses, quanto sobrou), Economias e Dívidas.
- Dívidas saiu de Mais; Resumo e Relatórios foram absorvidos por Início e Planejar.
- Tema escuro por padrão; em Mais › Aparência dá para escolher Escuro, Claro ou Igual ao celular (a escolha fica salva no aparelho).

## Comercial

### comercial-v0.2 — 17/11/2026
- Logo Fine (opção 6) e novos ícones do app.
- Nome Fine no app instalado.

### comercial-v0.1 — 17/11/2026
- Primeira versão de teste: sem login e sem servidor, dados no aparelho de quem usa.
- Instalável e funciona sem internet.
- Aviso para fazer backup a cada 30 dias.
