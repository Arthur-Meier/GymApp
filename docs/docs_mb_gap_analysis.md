# Gap Analysis do Escopo do `DOCS.mb`

## Objetivo

Este documento compara o escopo desejado em `DOCS.mb` com o estado atual do aplicativo Flutter em `2026-03-24`.

O foco aqui nao e avaliar a qualidade da arquitetura. A base tecnica esta bem montada para um MVP. O objetivo e identificar, com precisao, **o que ainda falta para o produto aderir ao escopo funcional descrito em `DOCS.mb`**.

## Fontes analisadas

- `DOCS.mb`
- `README.md`
- `docs/architecture.md`
- `lib/app`
- `lib/core`
- `lib/shared`
- `lib/features`

Arquivos-chave usados como evidencia do estado atual:

- `lib/app/router/app_router.dart`
- `lib/features/onboarding/presentation/pages/onboarding_page.dart`
- `lib/features/workout/presentation/pages/workout_execution_page.dart`
- `lib/features/exercises/domain/entities/exercise.dart`
- `lib/features/progress/presentation/pages/progress_page.dart`
- `lib/features/calculations/domain/entities/calculation_summary.dart`
- `lib/features/auth/data/datasources/auth_local_data_source.dart`
- `lib/core/services/analytics_service.dart`

## Resumo executivo

### Leitura curta

O app atual cobre bem o **nucleo de um MVP**:

- autenticacao local
- onboarding inicial
- dashboard
- treino com execucao
- biblioteca basica de exercicios
- progresso corporal basico
- habitos basicos
- calculos basicos
- configuracoes basicas

Porem, em relacao ao `DOCS.mb`, o produto ainda esta **longe do escopo completo**. Hoje ele se comporta como uma base forte de produto, nao como o produto integral descrito no documento.

### Situacao geral por bloco do `DOCS.mb`

- Blocos plenamente aderentes: `0`
- Blocos parcialmente aderentes: `16`
- Blocos ausentes como modulo de produto: `14`

### O que mais falta, em alto nivel

- profundidade real de perfil, metas e avaliacao fisica
- treino inteligente e progressao automatica
- nutricao
- suplementacao
- sono e recuperacao avancados
- cardio como modulo proprio
- agenda e planejamento
- monitoramento de saude
- relatorios e analytics avancados
- integracoes externas
- IA
- comunidade
- area para personal trainer
- area para academia
- seguranca e privacidade em nivel de produto real

## O que ja existe hoje

### Base de engenharia

- Arquitetura `feature-first` com separacao entre `presentation`, `domain`, `data`, `core` e `shared`
- Estado com `flutter_riverpod`
- Roteamento com `go_router`
- Tema global com light/dark mode
- Design tokens e componentes reutilizaveis
- Persistencia local com `shared_preferences`
- Cliente HTTP preparado com `dio`
- Analytics preparado por abstracao, mas nao integrado
- Testes de unidade e widget para partes criticas do MVP

### Funcionalidades implementadas hoje

- Login, cadastro, sessao persistida e recuperacao de senha simulada
- Onboarding em etapas
- Dashboard com treino do dia, streak, agua, meta calorica e tendencia de peso
- Lista de planos de treino
- Detalhe de plano
- Execucao de treino com series, repeticoes, carga, descanso e conclusao
- Historico basico de sessoes
- Biblioteca de exercicios com busca, filtros basicos, favoritos e detalhe
- Registro de peso e medidas corporais basicas
- Grafico de peso
- Habitos basicos de agua, sono, treino e alimentacao
- Calculos basicos de IMC, TMB, GET, agua e macros
- Configuracoes de tema, unidades, notificacoes, analytics e logout

## Legenda de status

- `Parcial`: existe implementacao relevante, mas abaixo do escopo esperado pelo `DOCS.mb`
- `Ausente`: nao existe como feature real do produto hoje

## Analise detalhada por bloco do `DOCS.mb`

### 1. Cadastro e perfil do usuario

**Status:** Parcial

**Existe hoje**

- Nome, sobrenome, email
- Sexo, altura, peso atual
- Objetivo principal
- Nivel de experiencia
- Frequencia semanal
- Duracao media do treino
- Local de treino
- Equipamentos disponiveis
- Restricoes fisicas em texto livre
- Preferencias de treino
- Interesse em nutricao e progresso

**Falta**

- idade ou data de nascimento sendo realmente coletada e editavel no fluxo principal
- rotina de trabalho
- habitos de sono detalhados
- alimentacao atual
- uso de suplementos
- medidas corporais iniciais mais amplas
- fotos de progresso
- historico de pratica esportiva
- dores recorrentes e lesoes com estrutura propria
- objetivos secundarios completos na UX

**Observacao**

O dominio ja suporta `birthDate` e `secondaryGoals`, mas a UX atual nao explora isso de forma completa.

### 2. Definicao de objetivos

**Status:** Parcial

**Existe hoje**

- objetivo principal no onboarding

**Falta**

- objetivo secundario no fluxo de produto
- metas com prazo
- metas mensuraveis
- metas por grupo muscular
- metas de peso
- metas de percentual de gordura
- metas de carga
- metas de medidas corporais
- metas de consistencia
- acompanhamento visual dessas metas

### 3. Avaliacao fisica

**Status:** Parcial

**Existe hoje**

- peso corporal
- altura
- IMC
- percentual de gordura manual
- evolucao temporal basica de peso

**Falta**

- massa magra
- massa gorda
- circunferencias corporais mais amplas
- dobras cutaneas
- relacao cintura/quadril
- simetria corporal
- postura
- mobilidade
- flexibilidade
- testes de forca
- testes de resistencia
- testes cardiovasculares
- frequencia cardiaca de repouso
- pressao arterial
- gasto calorico basal e diario em camada de avaliacao mais rica
- fotos comparativas
- comparacoes por periodo mais profundas

### 4. Planejamento de treino

**Status:** Parcial

**Existe hoje**

- dois planos seedados localmente
- divisao `Upper / Lower`
- divisao `PPL`
- treino do dia definido a partir do plano atual

**Falta**

- montagem real de treino por objetivo
- montagem por nivel de experiencia
- montagem por disponibilidade de tempo
- montagem por quantidade de dias
- selecao guiada entre `full body`, `upper/lower`, `PPL`, `ABC`, `ABCD`
- treino para casa com poucos equipamentos como feature propria
- treino funcional
- treino HIIT
- treino para idosos
- treino para mulheres
- treino para atletas
- treino para obesidade
- treino para retorno de lesao
- escolha dinamica da estrutura com base no perfil do usuario

**Observacao**

Hoje os planos existem, mas nao sao realmente planejados pelo produto. Sao modelos estaticos.

### 5. Estrutura detalhada do treino

**Status:** Parcial

**Existe hoje**

- nome do exercicio
- grupo muscular principal e secundarios na biblioteca
- execucao correta em texto
- erros comuns
- variacoes
- substituicoes
- numero de series
- faixa de repeticoes
- descanso
- observacao simples do exercicio no plano

**Falta**

- video demonstrativo
- animacao
- dicas de postura mais profundas
- amplitude
- cadencia
- tempo sob tensao
- respiracao
- carga recomendada
- RPE
- RIR
- observacoes do treinador
- regressao para iniciantes
- progressao para avancados
- exercicios proibidos por restricao
- regras de seguranca por lesao ou limitacao

### 6. Biblioteca de exercicios

**Status:** Parcial

**Existe hoje**

- busca textual
- filtro por grupo muscular
- filtro por equipamento
- favoritos
- dificuldade exibida
- substituicoes e variacoes em detalhe

**Falta**

- filtro por objetivo
- filtro por nivel
- filtro por limitacao fisica
- filtro por tipo de treino
- busca inteligente semantica
- comparacao entre exercicios
- substitutos equivalentes ranqueados
- classificacao por seguranca
- marcacao de unilateral e bilateral
- marcacao de composto e isolado

### 7. Progressao de cargas e desempenho

**Status:** Parcial

**Existe hoje**

- historico basico de sessoes
- carga usada
- repeticoes
- series concluidas
- volume total da sessao

**Falta**

- melhor marca pessoal
- progressao semanal e mensal por exercicio
- curva de evolucao
- sugestao automatica de progressao
- deload
- sobrecarga progressiva guiada
- deteccao de estagnacao
- alerta de regressao
- comparacao entre treinos
- estimativa de 1RM aplicada no modulo de treino
- calculo de volume por musculo
- calculo de intensidade
- calculo de densidade do treino

### 8. Calculos indispensaveis

**Status:** Parcial

**Existe hoje**

- IMC
- TMB
- GET
- meta calorica
- proteina por estimativa
- carboidrato por estimativa
- gordura por estimativa
- hidratacao diaria sugerida

**Falta**

- percentual de gordura derivado
- massa magra
- massa gorda
- FFMI
- relacao cintura/quadril
- peso ideal por objetivo
- projecao de evolucao corporal
- volume total
- tonelagem
- intensidade media
- 1RM estimado
- conversao RPE/RIR
- tempo total de treino como metrica calculada
- densidade do treino
- volume por grupo muscular
- frequencia de estimulo por musculo
- carga otima por faixa de repeticoes
- deficit calorico explicito
- superavit calorico explicito
- distribuicao mais rica de macros
- necessidade calorica por objetivo de forma configuravel
- pace
- VO2 estimado
- zonas cardiacas
- gasto calorico do treino
- recuperacao estimada
- fadiga acumulada
- prontidao para treino

### 9. Nutricao

**Status:** Ausente

**Existe hoje**

- interesse em nutricao no onboarding
- meta calorica e macros sugeridos
- toggle simples de alimentacao dentro do plano em habitos

**Falta**

- modulo de nutricao
- plano alimentar
- meta calorica editavel
- macros por refeicao
- micronutrientes
- refeicoes
- horarios
- registro alimentar
- leitura de rotulos
- banco de alimentos
- receitas fitness
- substituicoes alimentares
- calculo automatico de refeicoes
- estrategia por `cutting`, `bulking`, `maintenance`, `recomp`
- agua ingerida dentro de um fluxo nutricional completo
- fibras, sodio, acucar
- lembretes de alimentacao

### 10. Suplementacao

**Status:** Ausente

**Falta**

- cadastro de suplementos usados
- categorias como whey, creatina, pre-treino, cafeina, multivitaminico, omega 3, eletrólitos e outros
- dosagem
- horarios
- lembretes
- observacoes
- efeitos percebidos
- custo mensal

### 11. Sono e recuperacao

**Status:** Parcial

**Existe hoje**

- horas dormidas
- meta de sono

**Falta**

- qualidade do sono
- horario de dormir
- horario de acordar
- despertares noturnos
- recuperacao subjetiva
- dor muscular
- fadiga
- estresse
- humor
- disposicao
- prontidao para treinar
- recomendacao de descanso
- dias de descanso planejados
- mobilidade e alongamento
- recuperacao ativa
- descarga de treino

### 12. Cardio e condicionamento

**Status:** Ausente

**Observacao**

Existe um exercicio de bike no catalogo, mas nao existe um modulo de cardio e condicionamento.

**Falta**

- caminhada
- corrida
- bike como modalidade acompanhada
- escada
- remo
- HIIT
- LISS
- zonas de frequencia cardiaca
- distancia
- tempo
- calorias estimadas
- evolucao do condicionamento
- metas de cardio
- integracao com relogios e wearables

### 13. Habitos e rotina

**Status:** Parcial

**Existe hoje**

- agua
- sono
- treino
- alimentacao no formato de checklist simples
- aderencia semanal

**Falta**

- passos
- suplemento
- humor
- energia
- disciplina
- streak mais rico de consistencia
- calendario de habitos
- metas semanais
- historico visual de habitos

### 14. Agenda e planejamento

**Status:** Ausente

**Falta**

- agenda de treinos
- planejamento semanal
- planejamento mensal
- lembretes
- reagendamento
- faltas
- treinos concluidos em calendario
- proximo treino como agenda formal
- calendario de avaliacao fisica
- calendario de refeicao livre
- calendario de deload

### 15. Monitoramento de saude

**Status:** Ausente

**Falta**

- dores recorrentes estruturadas
- articulacoes sensiveis
- historico de lesao
- restricoes medicas
- uso de medicamentos
- pressao arterial
- frequencia cardiaca
- glicemia
- sintomas durante treino
- alertas de risco
- orientacoes de seguranca

### 16. Gamificacao

**Status:** Ausente

**Falta**

- streaks como sistema de jogo
- metas batidas com recompensa
- niveis
- conquistas
- medalhas
- ranking pessoal
- desafios
- missoes diarias
- missoes semanais
- evolucao visual
- recompensa por constancia

### 17. Comunidade

**Status:** Ausente

**Falta**

- feed de progresso
- compartilhamento de treino
- compartilhamento de recordes
- grupos de amigos
- desafios em grupo
- ranking entre amigos
- comentarios
- curtidas
- comunidade por objetivo
- comunidade por academia
- comunidade por treinador

### 18. Area para personal trainer

**Status:** Ausente

**Falta**

- cadastro de alunos
- avaliacao inicial por aluno
- prescricao de treinos
- atualizacao de fichas
- acompanhamento de evolucao remoto
- comentarios por treino
- feedback remoto
- controle de aderencia
- comparacao entre alunos
- alertas de baixa frequencia
- comunicacao direta
- historico completo do aluno
- exportacao de relatorios
- agenda de atendimentos
- cobranca e assinatura
- plano de consultoria online

### 19. Area para academias

**Status:** Ausente

**Falta**

- cadastro de alunos
- cadastro de professores
- fichas padronizadas
- acompanhamento de frequencia
- integracao com catraca
- comunicacao com alunos
- campanhas internas
- desafios da academia
- ranking interno
- indicadores de retencao
- relatorios gerenciais

### 20. Inteligencia artificial

**Status:** Ausente

**Falta**

- montar treino automaticamente
- ajustar treino com base no progresso
- sugerir progressao de carga
- sugerir substituicoes
- detectar plato
- alertar volume excessivo
- alertar recuperacao insuficiente
- recomendar cardio
- recomendar descanso
- analisar consistencia
- responder duvidas sobre exercicios
- analisar dieta
- gerar insights personalizados
- gerar plano semanal inteligente
- prever risco de abandono
- prever risco de overtraining

### 21. Relatorios e analytics

**Status:** Parcial

**Existe hoje**

- dashboard com alguns indicadores
- grafico de peso
- historico recente de treino

**Falta**

- tela de relatorios dedicada
- evolucao das medidas em graficos mais amplos
- evolucao de cargas
- evolucao por musculo
- evolucao do percentual de gordura
- frequencia de treino
- adesao ao plano
- volume semanal
- regularidade
- dias perdidos
- horarios mais produtivos
- comparativos mensais
- comparativos trimestrais
- relatorios para trainer
- relatorios em PDF
- exportacao

### 22. Integracoes

**Status:** Ausente

**Falta**

- Apple Health
- Google Fit
- Samsung Health
- Garmin
- Fitbit
- relogios esportivos
- balancas inteligentes
- smartbands
- apps de dieta
- apps de corrida
- calendario
- notificacoes push reais
- camera para fotos de evolucao
- leitor de codigo de barras para alimentos

### 23. Conteudo educacional

**Status:** Ausente

**Falta**

- base de conhecimento sobre treino
- explicacao sobre hipertrofia
- explicacao sobre emagrecimento
- execucao correta de exercicios como conteudo educativo
- explicacao de series, repeticoes e descanso
- progressao de carga
- dieta e macros
- recuperacao
- lesoes comuns
- mitos da academia
- perguntas frequentes
- artigos
- videos
- trilhas de aprendizado

### 24. Motivacao e suporte psicologico leve

**Status:** Ausente

**Falta**

- metas realistas guiadas
- acompanhamento de consistencia com linguagem motivacional
- lembretes motivacionais
- reforco positivo
- comparacao do usuario com ele mesmo em marcos
- diario de percepcao corporal
- diario de energia
- diario de treino em formato reflexivo

### 25. Personalizacao extrema

**Status:** Parcial

**Existe hoje**

- tema claro, escuro e sistema
- unidade metrica e imperial
- notificacoes ligadas ou desligadas

**Falta**

- layout personalizado
- metas personalizadas com maior granularidade
- treino personalizado de verdade
- nivel de detalhe do app configuravel
- modo iniciante
- modo avancado
- idioma realmente operacionalizado
- privacidade dos dados configuravel

### 26. Monetizacao e modelos de negocio

**Status:** Ausente

**Falta**

- plano gratuito
- plano premium
- assinatura para aluno
- assinatura para trainer
- assinatura para academia
- compra de consultoria
- marketplace de treinos
- marketplace de dietas
- venda de desafios
- venda de conteudo premium

### 27. Seguranca e privacidade

**Status:** Parcial

**Existe hoje**

- autenticacao local basica
- sessao persistida localmente

**Falta**

- biometria
- backup em nuvem
- criptografia de dados sensiveis
- consentimento para uso de dados
- fluxos de LGPD
- controle de compartilhamento
- exportacao de conta
- exclusao de conta
- seguranca real de backend
- controle de acesso mais robusto

**Observacao**

O modulo de auth atual usa armazenamento local com usuario demo e dados persistidos em `shared_preferences`. Isso resolve o MVP local, mas nao atende o escopo de seguranca do documento.

### 28. Funcionalidades realmente indispensaveis

**Status:** Parcial

**Existe hoje**

- treino do dia
- registro rapido de treino
- historico basico
- calculos corporais e nutricionais basicos
- acompanhamento de evolucao numerica inicial

**Falta**

- progressao automatica de cargas
- historico completo e profundo
- acompanhamento de evolucao visual
- lembretes e rotina reais
- inteligencia para ajustar treino
- area para personal acompanhar
- integracao com saude e wearables
- relatorios de evolucao
- sugestao automatica baseada em dados reais

### 29. Estrutura ideal de modulos do app

**Status:** Parcial

**Existe hoje**

- Modulo de Perfil
- Modulo de Treinos
- Modulo de Exercicios
- Modulo de Progresso
- Modulo de Habitos
- Modulo de Calculos
- Modulo de Configuracoes

**Falta**

- Modulo de Objetivos dedicado
- Modulo de Avaliacao Fisica dedicado
- Modulo de Progressao separado do treino basico
- Modulo de Nutricao
- Modulo de Suplementacao
- Modulo de Sono e Recuperacao
- Modulo de Cardio
- Modulo de Agenda
- Modulo de Relatorios
- Modulo de IA
- Modulo Social
- Modulo do Personal Trainer
- Modulo da Academia
- Modulo de Seguranca e Privacidade com profundidade de produto

### 30. O que faria esse app se destacar de verdade

**Status:** Parcial

**Existe hoje**

- fluxo de treino relativamente rapido
- arquitetura pronta para crescer
- combinacao inicial de treino, progresso, habitos e calculos

**Falta**

- uniao forte entre treino, nutricao e recuperacao
- calculos realmente avancados
- acompanhamento real de progresso com inteligencia
- personalizacao inteligente
- ferramentas para alunos e treinadores
- interface ainda mais rapida para uso em academia real
- sugerir proximos passos com base em dados do usuario

## Lacunas transversais que nao aparecem em um unico bloco

### Backend real

Hoje o app esta centrado em data sources locais. Falta:

- API real para autenticacao
- API real para perfil
- API real para planos, sessoes e progresso
- sincronizacao entre dispositivos
- refresh token
- controle de sessao robusto
- tratamento de expiracao de credencial

### Internacionalizacao real

O app declara suporte a `pt-BR` e `en`, mas falta:

- extração de strings
- arquivos de traducao
- estrategia real de localizacao
- cobertura completa da UI em mais de um idioma

### Observabilidade

Existe abstracao para analytics, mas falta:

- integracao com provider real
- eventos de produto
- funil de onboarding
- analise de retencao
- analise de conversao de treino

### Notificacoes

Ha preferencia de notificacoes, mas falta:

- agendamento local
- push remoto
- lembretes de treino
- lembretes de agua
- lembretes de sono
- lembretes de refeicao

### Offline e sincronizacao

Ha persistencia local, mas falta:

- estrategia offline-first
- fila de sincronizacao
- resolucao de conflitos
- estado offline explicito na UX

## Principais conclusoes

### 1. A base do produto existe, mas o escopo do `DOCS.mb` nao

O app atual resolve o nucleo do MVP com boa organizacao, mas ainda nao entrega o ecossistema completo descrito no documento.

### 2. O maior gap nao e visual nem arquitetural

O maior gap esta em **profundidade de dominio**:

- treino ainda pouco inteligente
- progresso ainda pouco analitico
- nutricao e recuperacao ausentes ou superficiais
- metas e planejamento ainda rasos

### 3. Existem muitos modulos inteiros ainda nao iniciados

Principalmente:

- nutricao
- suplementacao
- cardio
- agenda
- monitoramento de saude
- relatorios
- integracoes
- IA
- comunidade
- areas B2B e para trainer

## Ordem recomendada para fechar o gap

### Fase 1 - Fechar o core do usuario final

- metas e objetivos completos
- avaliacao fisica mais rica
- progressao de cargas
- historico por exercicio
- relatorios basicos
- recuperacao e prontidao

### Fase 2 - Completar os modulos essenciais adjacentes

- nutricao
- suplementacao
- cardio
- agenda
- notificacoes reais
- fotos de progresso

### Fase 3 - Diferenciacao e expansao

- integracoes com wearables e health providers
- IA aplicada ao treino e consistencia
- relatorios avancados
- personal trainer
- comunidade
- monetizacao

## Veredito final

Se o `DOCS.mb` for tratado como **escopo integral do produto**, entao o app atual ainda esta em uma etapa de **MVP estruturado com boa arquitetura**, e nao em uma etapa de cobertura ampla do produto.

Se o objetivo for convergir para o documento, o trabalho pendente nao e de refinamento pontual. E um backlog grande de **expansao funcional**, com prioridade principal em:

- treino inteligente
- metas e avaliacao fisica
- progresso e analytics
- nutricao
- recuperacao
- integracoes
