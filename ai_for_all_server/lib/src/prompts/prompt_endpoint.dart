import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Endpoint for managing reusable AI prompt templates.
class PromptEndpoint extends Endpoint {
  /// Returns all prompt templates ordered newest-first.
  /// Seeds starter templates on first access if the table is empty.
  Future<List<PromptTemplate>> listPrompts(Session session) async {
    final existingCount = await PromptTemplate.db.count(session);
    if (existingCount == 0) {
      await _seedStarterPrompts(session);
    }

    return PromptTemplate.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Adds a new prompt template to the library.
  Future<PromptTemplate> addPrompt(
    Session session,
    PromptTemplate prompt,
  ) async {
    final title = prompt.title.trim();
    final promptText = prompt.promptText.trim();
    if (title.isEmpty || promptText.isEmpty) {
      throw ArgumentError('Title and prompt text are required.');
    }

    final toInsert = prompt.copyWith(
      title: title,
      useCase: prompt.useCase.trim().isEmpty ? 'General' : prompt.useCase.trim(),
      promptText: promptText,
      authorName: prompt.authorName.trim().isEmpty
          ? 'Community'
          : prompt.authorName.trim(),
      createdAt: DateTime.now(),
    );

    return PromptTemplate.db.insertRow(session, toInsert);
  }

  Future<void> _seedStarterPrompts(Session session) async {
    final now = DateTime.now();
    await PromptTemplate.db.insert(session, [
      PromptTemplate(
        title: 'Explain Like I Am New to AI',
        useCase: 'Learning',
        promptText:
            'Explain [TOPIC] using a simple everyday analogy, then give 3 practical examples and 1 common misconception.',
        authorName: 'Aryan Saxena',
        createdAt: now,
      ),
      PromptTemplate(
        title: 'Code Review & Bug Hunter',
        useCase: 'Coding',
        promptText:
            'Review this code for edge cases, security issues, and readability improvements. List fixes in priority order.',
        authorName: 'Aryan Saxena',
        createdAt: now,
      ),
      PromptTemplate(
        title: 'Hackathon Pitch Summarizer',
        useCase: 'Productivity',
        promptText:
            'Turn these project notes into a 60-second pitch: Problem, Solution, Tech Stack, and Real-World Impact.',
        authorName: 'Community',
        createdAt: now,
      ),
    ]);
  }
}
