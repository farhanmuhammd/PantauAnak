import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/auth/providers/auth_provider.dart';

import '../providers/journal_provider.dart';

import '../widgets/journal_card.dart';
import '../widgets/create_post_card.dart';
import '../widgets/create_journal_bottom_sheet.dart';

import '../../../shared/widgets/app_bottom_navigation.dart';

class JournalPage extends ConsumerStatefulWidget {
  const JournalPage({super.key});

  @override
  ConsumerState<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends ConsumerState<JournalPage> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(journalProvider.notifier).loadJournals();
    });
  }

  @override
  Widget build(BuildContext context) {
    final journals = ref.watch(journalProvider);

    final auth = ref.watch(authProvider);

    final role = auth.user?.role;

    final filteredJournals = journals.where((journal) {
      final query = searchQuery.toLowerCase();

      return journal.title.toLowerCase().contains(query) ||
          journal.caption.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(journalProvider.notifier).loadJournals();
        },

        child: Column(
          children: [
            Container(
              width: double.infinity,

              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                left: 20,
                right: 20,
                bottom: 30,
              ),

              decoration: const BoxDecoration(
                color: Color(0xff1683F6),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: const [
                        Text(
                          "Journals",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          "Share activities and moments from school",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 50,
                    height: 50,

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.2),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.menu_book_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              margin: const EdgeInsets.only(top: 20, left: 20, right: 20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: TextField(
                controller: searchController,

                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },

                decoration: const InputDecoration(
                  hintText: 'Search journal...',

                  prefixIcon: Icon(Icons.search, color: Color(0xff1683F6)),

                  border: InputBorder.none,

                  contentPadding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),

                children: [
                  if (role == 'teacher')
                    CreatePostCard(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,

                          isScrollControlled: true,

                          backgroundColor: Colors.white,

                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),

                          builder: (_) {
                            return const CreateJournalBottomSheet();
                          },
                        );
                      },
                    ),

                  const SizedBox(height: 20),

                  if (filteredJournals.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(30),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        children: [
                          const Icon(
                            Icons.search_off,
                            size: 60,
                            color: Colors.grey,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            searchQuery.isEmpty
                                ? 'No journals available'
                                : 'No journal found',
                          ),
                        ],
                      ),
                    ),

                  ...filteredJournals.map((e) => JournalCard(journal: e)),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 1,
        onTap: (index) {
          final auth = ref.watch(authProvider);

          final role = auth.user?.role;
          switch (index) {
            case 0:
              if (role == 'teacher') {
                context.go('/teacher-dashboard');
              }

              if (role == 'user') {
                context.go('/parent-dashboard');
              }

            case 1:
              context.push('/journal');
              break;

            case 2:
              context.push('/qr-scanner');
              break;

            case 3:
              context.push('/tracking-history');
              break;

            case 4:
              context.push('/profile');
              break;
          }
        },
      ),
    );
  }
}
