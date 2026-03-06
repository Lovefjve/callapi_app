import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/api_service.dart';
import '../widgets/book_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _api = ApiService();
  final TextEditingController _searchController = TextEditingController();

  List<Book> _books = [];
  bool _isLoading = false;
  String? _error;

  // Default query to show something on first open
  String _currentQuery = 'fiction';

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks([String? query]) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final q = (query ?? _currentQuery).trim();

    try {
      final books = await _api.fetchBooks(q.isEmpty ? 'fiction' : q);
      setState(() {
        _books = books;
        _currentQuery = q.isEmpty ? 'fiction' : q;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: $_error', textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => _loadBooks(_currentQuery),
                icon: const Icon(Icons.refresh),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    if (_books.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.search_off, size: 48, color: Colors.grey),
            SizedBox(height: 8),
            Text('Không có kết quả', style: TextStyle(fontSize: 16)),
          ],
        ),
      );
    }

    // Responsive GridView: use maxCrossAxisExtent to adapt columns based on available width
    return LayoutBuilder(builder: (context, constraints) {
      // calculate ideal max item width depending on overall width
      final maxItemWidth = constraints.maxWidth >= 1000
          ? 260.0
          : constraints.maxWidth >= 700
              ? 220.0
              : 180.0;

      final horizontalPadding = constraints.maxWidth >= 800 ? 24.0 : 12.0;

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 12),
        child: RefreshIndicator(
          onRefresh: () => _loadBooks(_searchController.text.isEmpty ? _currentQuery : _searchController.text),
          child: GridView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: maxItemWidth,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: maxItemWidth / (maxItemWidth * 1.6),
            ),
            itemCount: _books.length,
            itemBuilder: (context, index) => BookCard(book: _books[index]),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
  // NOTE: AppBar shows the required identifier for the assignment.
  const appBarTitle = 'TH3 - Bùi Gia Hiếu - 2351160518';

    return Scaffold(
      appBar: AppBar(
        title: const Text(appBarTitle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: Builder(builder: (context) {
                    final colors = Theme.of(context).colorScheme;
                    return TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurface),
                      cursorColor: colors.primary,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: colors.onSurfaceVariant),
                        hintText: 'Tìm sách (ví dụ: harry potter, flutter)',
                        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                        // Use Material 3 filled style from theme
                        isDense: true,
                      ),
                      onSubmitted: (value) => _loadBooks(value),
                    );
                  }),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () => _loadBooks(_searchController.text),
                    child: const Text('Tìm'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }
}
