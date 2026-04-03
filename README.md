# Gym App

Aplicativo mobile em Flutter voltado para pessoas que treinam, com foco em progresso pessoal, execução de treinos, evolução corporal, hábitos e cálculos de performance.

## MVP entregue

- Autenticação local com sessão persistida, cadastro e recuperação simulada.
- Onboarding em etapas para objetivo, rotina, métricas e preferências.
- Dashboard com treino do dia, streak, hidratação, meta calórica e tendência de peso.
- Módulo de treinos com lista de planos, detalhe por dia, execução funcional e histórico.
- Biblioteca de exercícios com busca, filtros, detalhe e favoritos.
- Progresso corporal com peso, medidas, gráficos e registro manual.
- Hábitos com água, sono, treino e aderência semanal.
- Cálculos básicos: IMC, TMB, GET, meta calórica, água e macros.
- Configurações com perfil, tema, unidades, notificações e logout.

## Stack

- Flutter + Dart moderno
- `flutter_riverpod` para estado e composição
- `go_router` para roteamento e proteção de fluxos
- `shared_preferences` para persistência local
- `dio` preparado para futura integração HTTP
- `fl_chart` para visualização de evolução
- `flutter_animate` para motion sutil nas telas-chave

## Arquitetura

- Clean Architecture pragmática
- Organização `feature-first`
- Separação consistente entre `presentation`, `domain`, `data`, `core` e `shared`
- Repositórios abstratos, data sources locais e regras de negócio fora da UI
- Widgets reutilizáveis, design tokens centralizados e tema global com light/dark mode

Uma visão mais detalhada está em [docs/architecture.md](/d:/Projetos/GymApp/docs/architecture.md).

## Estrutura principal

```text
lib/
  app/
  core/
  shared/
  features/
    auth/
    onboarding/
    dashboard/
    workout/
    exercises/
    progress/
    habits/
    calculations/
    settings/
```

## Como rodar

```bash
flutter pub get
flutter run
```

Se você estiver usando `puro`, o fluxo equivalente é:

```bash
puro flutter pub get
puro flutter run
```

## Credenciais demo

- E-mail: `demo@gymapp.com`
- Senha: `123456`

## Qualidade

Validações executadas neste projeto:

```bash
flutter analyze
flutter test
```

## Evolução recomendada

- Trocar data sources locais por backend real mantendo os repositórios.
- Integrar refresh token, interceptors autenticados e observabilidade.
- Adicionar nutrição, recuperação, relatórios avançados e integrações com Health/Fit.
- Expandir histórico de treino com progressão automática e sugestões inteligentes.
