# flutter_conversation

In this project, I learn to build simple generic chat App.
I also try not to rely on AI code generation.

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

**Why feature-first?**\
Projects grow in features, not layers. It's also intuitive too.

### When to Add a Use Case

By default, notifiers call repositories directly.

Add a use case if **any** of these is true:

1. The action needs more than one repository or service.
2. The same logic is used by more than one notifier.
3. The action has steps or decisions before or after calling
   a repository that are not UI concerns and do not fit in
   a single entity.

These do **not** require a use case:

- Rules about a single object (put them in the entity or
  value object).
- Loading and error state (notifier).
- Display formatting (presentation layer).
- Mapping between models and entities (repository).

Security rules, such as permissions, must always be enforced
on the backend.
