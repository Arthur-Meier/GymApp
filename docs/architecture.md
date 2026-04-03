# Arquitetura do projeto

## Objetivo

O projeto foi estruturado para crescer como produto real de performance pessoal, sem acoplar regras de negócio à UI e sem virar um monólito de telas.

## Princípios adotados

- Clean Architecture pragmática
- Feature-first
- SOLID, DRY, KISS e Separation of Concerns
- Regras de negócio isoladas da camada visual
- Persistência e infraestrutura desacopladas de `presentation`

## Camadas

### `app`

Responsável pelo bootstrap do app, tema global e roteamento com `go_router`.

### `core`

Infraestrutura transversal:

- erros e falhas padronizadas
- `Result<T>`
- storage abstrato
- logger
- analytics preparado
- client HTTP com `dio`

### `shared`

Design system e componentes reutilizáveis:

- tokens de cor, espaçamento, radius e sombras
- tema light/dark
- superfícies, botões, text fields, chips e estados comuns

### `features`

Cada feature contém o que é dela:

- `domain`: entidades, repositórios abstratos, use cases
- `data`: models, data sources locais, repositories implementations
- `presentation`: controllers/notifiers, pages e widgets

## Estratégia de estado

- `NotifierProvider` para estado de tela e estado persistido localmente
- estado efêmero de execução de treino mantido no widget quando faz mais sentido
- providers compostos para agregações como o dashboard
- sessão e configurações globais observáveis pelo roteador e pelo `MaterialApp`

## Persistência atual

O MVP usa `shared_preferences` como base de armazenamento local para:

- sessão do usuário
- contas locais do mock auth
- catálogo de exercícios
- planos e histórico de treino
- progresso corporal
- hábitos
- configurações

Essa escolha deixa o app funcional agora e ainda mantém a porta aberta para trocar por API, SQLite, Hive ou Isar depois sem reescrever a UI.

## Fluxos principais

### Autenticação

- login/cadastro atualizam a sessão persistida
- `SessionController` governa autenticação, perfil e onboarding
- `GoRouter` redireciona automaticamente entre login, onboarding e shell principal

### Onboarding

- coleta objetivo, experiência, rotina, métricas e preferências
- `CompleteOnboardingUseCase` transforma o draft em `UserProfile`
- ao concluir, o usuário volta para o fluxo principal já com dados utilizáveis

### Dashboard

O dashboard é montado por agregação de:

- sessão
- treinos
- progresso
- hábitos
- cálculos

### Treino

- planos são persistidos localmente
- execução registra séries, reps, carga e volume
- conclusão salva no histórico e marca treino do dia em hábitos

## Preparação para backend

Mesmo com mocks locais, o app já nasce com pontos de extensão claros:

- repositórios abstratos por domínio
- data sources isolados
- client HTTP configurável
- serviço de analytics abstrato

## Próximos passos sugeridos

1. Introduzir API real para auth, perfil e treinos.
2. Adicionar refresh token e tratamento de erro por interceptor.
3. Evoluir progresso com fotos e relatórios por período.
4. Expandir nutrição e recuperação como features completas.
5. Adicionar integração com Apple Health, Google Fit e wearables.
