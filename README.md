# flutter_conversation

In this project, I learn to build simple generic chat App.
In this branch, I try not to rely on AI code generation.

## Architecture

This project uses Clean, feature-first, and MVVM architecture.

Project structure:
```
lib/features/chat/
  domain/        (entities, repositories, usecases)
  data/          (models, datasources, repositories)
  presentation/  (providers, screens, widgets)
```

`presentation ← domain → data`: `domain` does not depend on other layers.
