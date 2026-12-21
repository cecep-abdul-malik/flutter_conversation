# flutter_conversation

In this project, I learn to build simple generic chat App.
In this branch, I try not to rely on AI code generation.

## Architecture

This project uses Clean, feature-first, and MVVM architecture.

Project structure:
```
lib/features/chat/
  domain/        (entities, repositories, usecases, gateways)
  data/          (models, datasources, repositories, gateways)
  presentation/  (providers, screens, widgets)
```

`presentation ← domain → data`: Domain does not depend on other layers.

Why feature-first?\
Projects grow in features, not layers. It's also intuitive too.

Why using use cases and other files that are absent in main branch?\
**I want scalable and simpler rule**.
I don't want to overthink whether I add a use case or call repository directly, for example.
