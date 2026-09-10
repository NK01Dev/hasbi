---
name: dart-flutter-clean-code-refactoring
description: Enforce KISS, DRY, and YAGNI principles during Dart and Flutter refactoring, code reviews, and architectural pruning.
---

# Clean Code & Refactoring Guardrails

## Core Principles
* **KISS (Keep It Simple, Stupid):** Keep logic straightforward; avoid complex custom wrappers or deep nesting when native Dart language features suffice.
* **DRY (Don't Repeat Yourself):** Extract duplicated business logic into shared extensions, utils, or repositories; target knowledge duplication rather than incidental code similarity.
* **YAGNI (You Aren't Gonna Need It):** Strip out speculative parameters, unused configuration options, and premature abstractions.

## Dart & Flutter Rules
* **Avoid Widget Helper Methods:** Never use private helper methods like `Widget _buildHeader()` inside a class. Extract them into independent stateless or stateful widget classes to maintain proper element lifecycles and scope.
* **Modern Dart 3 Patterns:** Replace deep `if-else` or complex switch-case statements with Dart 3 pattern matching and exhaustive sealed class expressions.
* **Null Safety & Fallbacks:** Never use the bang operator (`!`) blindly; leverage fallback operators (`??`), pattern matching, or early returns.
* **Immutability and Performance:** Enforce `const` constructors on all stateless widgets and unchanging collection literals to minimize frame build overhead.
* **Async Safety:** Always verify `if (!mounted) return;` immediately following an asynchronous gap (`await`) before interacting with `BuildContext` or calling `setState`.
