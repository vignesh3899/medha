import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'glass.dart';

List<dynamic> _decode(Uint8List bytes) {
  final decoded = gzip.decode(bytes);
  return jsonDecode(utf8.decode(decoded)) as List<dynamic>;
}

class RecipeMatch {
  RecipeMatch(this.recipe, this.used, this.missing);

  final List<dynamic> recipe;
  final int used;
  final List<String> missing;
}

/// Finds recipes using the ingredients supplied by the user.
/// Results are ranked by matched ingredients and then missing ingredients.
List<RecipeMatch> findRecipes(
  List<dynamic> all,
  String have,
  bool vegetarianOnly,
) {
  final terms = [
    for (final term in have.toLowerCase().split(RegExp(r'[,\n]')))
      if (term.trim().length > 1)
        RegExp(
          '\\b${RegExp.escape(term.trim())}(e?s)?\\b',
          caseSensitive: false,
        ),
  ];

  final staple = RegExp(
    r'^(salt|water|oil|sunflower oil)\b',
    caseSensitive: false,
  );

  final results = <RecipeMatch>[];

  for (final recipe in all) {
    if (recipe is! List || recipe.length < 6) continue;

    final diet = recipe[5].toString();

    if (vegetarianOnly &&
        !RegExp(
          r'\b(vegetarian|vegan)\b',
          caseSensitive: false,
        ).hasMatch(diet)) {
      continue;
    }

    final used = <RegExp>{};
    final missing = <String>[];

    final ingredients = recipe[1].toString().split('|');

    for (final ingredient in ingredients) {
      final normalized = ingredient.toLowerCase();

      final hits = terms.where(
        (term) => term.hasMatch(normalized),
      );

      if (hits.isNotEmpty) {
        used.addAll(hits);
      } else if (!staple.hasMatch(normalized)) {
        missing.add(ingredient);
      }
    }

    if (used.isNotEmpty) {
      results.add(
        RecipeMatch(
          recipe,
          used.length,
          missing,
        ),
      );
    }
  }

  results.sort((a, b) {
    if (a.used != b.used) {
      return b.used.compareTo(a.used);
    }

    return a.missing.length.compareTo(b.missing.length);
  });

  return results.take(20).toList();
}

class RecipesPage extends StatefulWidget {
  const RecipesPage({super.key});

  @override
  State<RecipesPage> createState() => _RecipesPageState();
}

class _RecipesPageState extends State<RecipesPage> {
  final TextEditingController have = TextEditingController();

  List<dynamic>? all;
  List<RecipeMatch>? found;

  bool vegetarianOnly = false;
  bool loading = true;
  String? loadError;

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void dispose() {
    have.dispose();
    super.dispose();
  }

  Future<void> load() async {
    try {
      final data = await rootBundle.load('assets/recipes.json.gz');

      final recipes = await compute(
        _decode,
        data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        ),
      );

      if (!mounted) return;

      setState(() {
        all = recipes;
        loading = false;
        loadError = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        loadError = 'Could not load recipes: $e';
      });
    }
  }

  void search() {
    if (all == null || have.text.trim().isEmpty) return;

    FocusScope.of(context).unfocus();

    setState(() {
      found = findRecipes(
        all!,
        have.text,
        vegetarianOnly,
      );
    });
  }

  /// Creates a grounded recipe context for MEDHA.
  /// The model receives real dataset information rather than only recipe names.
  String buildRecipePrompt() {
    final matches = found!.take(3).toList();

    final buffer = StringBuffer();

    buffer.writeln(
      'I want help choosing something to cook using my available ingredients:',
    );
    buffer.writeln(have.text.trim());

    buffer.writeln();
    buffer.writeln(
        'Here are the best matching recipes from my local recipe database.');

    buffer.writeln(
      'Compare them and recommend the most suitable option.',
    );

    buffer.writeln();
    buffer.writeln('IMPORTANT INSTRUCTIONS FOR MEDHA:');
    buffer.writeln(
      '- Use the recipe database information provided below.',
    );
    buffer.writeln(
      '- Do not invent ingredients or cooking instructions.',
    );
    buffer.writeln(
      '- Clearly mention which ingredients I already have and which are missing.',
    );
    buffer.writeln(
      '- Consider preparation time and cooking time.',
    );
    buffer.writeln(
      '- Explain why your recommended recipe is the best match.',
    );
    buffer.writeln(
      '- If information is missing from the database, say so honestly.',
    );

    for (var i = 0; i < matches.length; i++) {
      final match = matches[i];
      final recipe = match.recipe;

      final name = recipe[0].toString();
      final ingredients = recipe[1].toString();
      final instructions = recipe[2].toString();
      final prepTime = recipe[3].toString();
      final cookTime = recipe[4].toString();
      final category = recipe[5].toString();

      buffer.writeln();
      buffer.writeln('RECIPE ${i + 1}: $name');
      buffer.writeln('Category: $category');
      buffer.writeln('Preparation time: $prepTime');
      buffer.writeln('Cooking time: $cookTime');
      buffer.writeln('Matched ingredients: ${match.used}');
      buffer.writeln('Missing ingredients: ${match.missing.join(', ')}');
      buffer.writeln('All ingredients: $ingredients');

      buffer.writeln('Cooking instructions:');

      // Keep the prompt manageable for the local language model.
      final limitedInstructions = instructions.length > 900
          ? '${instructions.substring(0, 900)} [Instructions shortened]'
          : instructions;

      buffer.writeln(limitedInstructions);
    }

    buffer.writeln();
    buffer.writeln(
      'Now recommend the best recipe and explain your reasoning in a clear, practical way.',
    );

    return buffer.toString();
  }

  void ask() {
    if (found == null || found!.isEmpty) return;

    Navigator.pop(
      context,
      buildRecipePrompt(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cook with what you have'),
      ),
      floatingActionButton: found?.isNotEmpty == true
          ? FloatingActionButton.extended(
              onPressed: ask,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Ask MEDHA to pick'),
            )
          : null,
      body: Backdrop(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 90),
          children: [
            Glass(
              child: Column(
                children: [
                  TextField(
                    controller: have,
                    maxLines: 2,
                    onChanged: (_) {
                      setState(() {
                        found = null;
                      });
                    },
                    decoration: const InputDecoration(
                      hintText: 'rice, tomato, onion, paneer',
                      labelText: 'Available ingredients',
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Vegetarian recipes only'),
                    value: vegetarianOnly,
                    onChanged: (value) {
                      setState(() {
                        vegetarianOnly = value;
                        found = null;
                      });
                    },
                  ),
                  if (loading)
                    const Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(),
                    ),
                  if (loadError != null)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        loadError!,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  if (loadError != null)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          loading = true;
                          loadError = null;
                        });
                        load();
                      },
                      child: const Text('Retry loading recipes'),
                    ),
                  FilledButton(
                    onPressed: all == null || loading ? null : search,
                    child: const Text('Find recipes'),
                  ),
                ],
              ),
            ),
            if (found?.isEmpty == true)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text(
                    'No matching recipes found. Try simpler ingredient names.',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            for (final match in found ?? <RecipeMatch>[])
              Rise(
                child: Card(
                  child: ExpansionTile(
                    title: Text(
                      match.recipe[0].toString(),
                    ),
                    subtitle: Text(
                      'Uses ${match.used} of yours · '
                      '${match.missing.length} more needed\n'
                      'Prep ${match.recipe[3]} · '
                      'Cook ${match.recipe[4]}',
                    ),
                    childrenPadding: const EdgeInsets.all(16),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Ingredients',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      SelectableText(
                        (match.recipe[1] as String).split('|').join(', '),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Missing ingredients',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      SelectableText(
                        match.missing.isEmpty
                            ? 'You have all listed ingredients.'
                            : match.missing.join(', '),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Cooking method',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      SelectableText(
                        match.recipe[2].toString(),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
