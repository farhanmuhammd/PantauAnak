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

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),

                children: [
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

                  if (journals.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(30),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const Column(
                        children: [
                          Icon(
                            Icons.article_outlined,
                            size: 60,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 12),

                          Text("No journals available"),
                        ],
                      ),
                    ),

                  ...journals.map((e) => JournalCard(journal: e)),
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
