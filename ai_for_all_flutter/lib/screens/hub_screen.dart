import 'package:ai_for_all_client/ai_for_all_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../client.dart';

class HubScreen extends StatefulWidget {
  const HubScreen({super.key});

  @override
  State<HubScreen> createState() => _HubScreenState();
}

class _HubScreenState extends State<HubScreen> {
  static const _categories = ['All', 'Models', 'Learning', 'Tools', 'Datasets'];

  int _selectedTab = 0;
  String _selectedCategory = 'All';
  bool _loading = true;
  String? _error;

  List<AiResource> _resources = [];
  List<PromptTemplate> _prompts = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        client.resource.listResources(
          category: _selectedCategory == 'All' ? null : _selectedCategory,
        ),
        client.prompt.listPrompts(),
      ]);
      if (!mounted) return;
      setState(() {
        _resources = results[0] as List<AiResource>;
        _prompts = results[1] as List<PromptTemplate>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _upvote(AiResource item) async {
    final id = item.id;
    if (id == null) return;
    try {
      await client.resource.upvoteResource(id);
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to upvote: $e')),
      );
    }
  }

  Future<void> _showAddResourceDialog() async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final urlCtrl = TextEditingController();
    final authorCtrl = TextEditingController(text: 'Aryan Saxena');
    String category = 'Tools';

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add AI Resource'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: _categories
                      .where((c) => c != 'All')
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => category = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: urlCtrl,
                  decoration: const InputDecoration(labelText: 'URL (https://...)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: authorCtrl,
                  decoration: const InputDecoration(labelText: 'Your Name'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (created != true) return;
    try {
      await client.resource.addResource(
        AiResource(
          title: titleCtrl.text,
          category: category,
          description: descCtrl.text,
          url: urlCtrl.text,
          authorName: authorCtrl.text,
          upvotes: 1,
          createdAt: DateTime.now(),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not add resource: $e')),
      );
    }
  }

  Future<void> _showAddPromptDialog() async {
    final titleCtrl = TextEditingController();
    final useCaseCtrl = TextEditingController(text: 'Learning');
    final promptCtrl = TextEditingController();
    final authorCtrl = TextEditingController(text: 'Aryan Saxena');

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Prompt Template'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: useCaseCtrl,
                decoration: const InputDecoration(labelText: 'Use Case'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: promptCtrl,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Prompt Text'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: authorCtrl,
                decoration: const InputDecoration(labelText: 'Your Name'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (created != true) return;
    try {
      await client.prompt.addPrompt(
        PromptTemplate(
          title: titleCtrl.text,
          useCase: useCaseCtrl.text,
          promptText: promptCtrl.text,
          authorName: authorCtrl.text,
          createdAt: DateTime.now(),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not add prompt: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI For All Hub'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Connection error: $_error'),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _loadData,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : _selectedTab == 0
                  ? _buildResourcesView()
                  : _buildPromptsView(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:
            _selectedTab == 0 ? _showAddResourceDialog : _showAddPromptDialog,
        icon: const Icon(Icons.add),
        label: Text(_selectedTab == 0 ? 'Add Resource' : 'Add Prompt'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (idx) => setState(() => _selectedTab = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'AI Resources',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Prompt Library',
          ),
        ],
      ),
    );
  }

  Widget _buildResourcesView() {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: _categories.map((cat) {
              final selected = cat == _selectedCategory;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(cat),
                  selected: selected,
                  onSelected: (_) {
                    setState(() => _selectedCategory = cat);
                    _loadData();
                  },
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
            itemCount: _resources.length,
            itemBuilder: (ctx, i) {
              final item = _resources[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Chip(label: Text(item.category)),
                          const Spacer(),
                          FilledButton.tonalIcon(
                            onPressed: () => _upvote(item),
                            icon: const Icon(Icons.thumb_up_outlined, size: 18),
                            label: Text('${item.upvotes}'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(item.description),
                      const SizedBox(height: 8),
                      Text(
                        '${item.url}  •  by ${item.authorName}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPromptsView() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
      itemCount: _prompts.length,
      itemBuilder: (ctx, i) {
        final item = _prompts[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Chip(label: Text(item.useCase)),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Copy prompt',
                      icon: const Icon(Icons.copy),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: item.promptText));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Prompt copied')),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(item.promptText),
                const SizedBox(height: 8),
                Text(
                  'by ${item.authorName}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
