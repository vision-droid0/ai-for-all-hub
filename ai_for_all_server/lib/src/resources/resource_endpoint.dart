import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Endpoint for managing community AI learning resources and tools.
class ResourceEndpoint extends Endpoint {
  /// Returns all AI resources, optionally filtered by [category].
  /// Seeds starter resources on first access if the table is empty.
  Future<List<AiResource>> listResources(
    Session session, {
    String? category,
  }) async {
    final existingCount = await AiResource.db.count(session);
    if (existingCount == 0) {
      await _seedStarterResources(session);
    }

    return AiResource.db.find(
      session,
      where: (category != null && category.isNotEmpty && category != 'All')
          ? (t) => t.category.equals(category)
          : null,
      orderBy: (t) => t.upvotes.desc(),
    );
  }

  /// Adds a new AI resource to the community hub.
  Future<AiResource> addResource(Session session, AiResource resource) async {
    final title = resource.title.trim();
    final url = resource.url.trim();
    if (title.isEmpty || url.isEmpty) {
      throw ArgumentError('Title and URL are required.');
    }

    final toInsert = resource.copyWith(
      title: title,
      category: resource.category.trim().isEmpty ? 'Tools' : resource.category.trim(),
      description: resource.description.trim(),
      url: url,
      authorName: resource.authorName.trim().isEmpty
          ? 'Community'
          : resource.authorName.trim(),
      upvotes: 1,
      createdAt: DateTime.now(),
    );

    return AiResource.db.insertRow(session, toInsert);
  }

  /// Increments the upvote count for a resource by [id].
  Future<AiResource?> upvoteResource(Session session, int id) async {
    final item = await AiResource.db.findById(session, id);
    if (item == null) return null;

    final updated = item.copyWith(upvotes: item.upvotes + 1);
    return AiResource.db.updateRow(session, updated);
  }

  Future<void> _seedStarterResources(Session session) async {
    final now = DateTime.now();
    await AiResource.db.insert(session, [
      AiResource(
        title: 'Hugging Face Open Models',
        category: 'Models',
        description: 'Open-weight LLMs, vision, and audio models for everyone.',
        url: 'https://huggingface.co/models',
        authorName: 'Aryan Saxena',
        upvotes: 12,
        createdAt: now,
      ),
      AiResource(
        title: 'Google AI Studio',
        category: 'Tools',
        description: 'Fast prototyping environment for Gemini models and APIs.',
        url: 'https://aistudio.google.com',
        authorName: 'Aryan Saxena',
        upvotes: 10,
        createdAt: now,
      ),
      AiResource(
        title: 'Fast.ai Practical Deep Learning',
        category: 'Learning',
        description: 'Free hands-on course for building real AI applications.',
        url: 'https://course.fast.ai',
        authorName: 'Community',
        upvotes: 8,
        createdAt: now,
      ),
      AiResource(
        title: 'Kaggle Open Datasets',
        category: 'Datasets',
        description: 'Thousands of clean datasets for training and evaluation.',
        url: 'https://www.kaggle.com/datasets',
        authorName: 'Community',
        upvotes: 6,
        createdAt: now,
      ),
    ]);
  }
}
