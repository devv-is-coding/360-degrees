import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/data/assistant_consent.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';
import 'package:dgte_degrees/features/help/presentation/agent_card.dart';
import 'package:dgte_degrees/features/help/presentation/assistant_controller.dart';
import 'package:dgte_degrees/features/help/presentation/assistant_exchange.dart';
import 'package:dgte_degrees/features/help/presentation/assistant_notice.dart';
import 'package:dgte_degrees/features/help/presentation/message_composer.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/brand_bar.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/list_heading.dart';
import 'package:dgte_degrees/shared/widgets/screen_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The Help tab: the way to an agent, and the assistant, which guests can ask too.
class HelpScreen extends ConsumerStatefulWidget {
  const HelpScreen({super.key});

  @override
  ConsumerState<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends ConsumerState<HelpScreen> {
  final _question = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    // The tab outlives a sign-out: the next person must not find what was typed.
    ref.listenManual(sessionControllerProvider, (previous, next) {
      final before = previous?.value;
      if (before is SignedIn && next.value != before) _question.clear();
    });
  }

  @override
  void dispose() {
    _question.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _ask(String question) async {
    final consent = ref.read(assistantConsentProvider.notifier);
    if (!await ref.read(assistantConsentProvider.future)) {
      if (!mounted) return;
      final accepted = await showDialog<bool>(
        context: context,
        builder: (_) => const AssistantNotice(),
      );
      if (accepted != true || !mounted) return;
      await consent.give();
    }
    if (!mounted) return;
    _question.clear();
    ref.read(assistantControllerProvider.notifier).ask(question);
  }

  /// Keeps the end of the answer in view as it is written, unless the customer scrolled away.
  void _follow(List<AssistantTurn>? before, List<AssistantTurn> now) {
    if (now.isEmpty || !_scroll.hasClients) return;
    final isNew = (before?.length ?? 0) != now.length;
    if (!isNew && _scroll.position.extentAfter > 80) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      final end = _scroll.position.maxScrollExtent;
      if (isNew && !MediaQuery.disableAnimationsOf(context)) {
        _scroll.animateTo(
          end,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      } else {
        _scroll.jumpTo(end);
      }
    });
  }

  void _openChat() => context.go(AppRoute.helpChat.path);

  @override
  Widget build(BuildContext context) {
    ref.listen(assistantControllerProvider, _follow);
    final l10n = AppLocalizations.of(context);
    final turns = ref.watch(assistantControllerProvider);
    final assistant = ref.read(assistantControllerProvider.notifier);
    final isAnswering = turns.isNotEmpty && turns.last.isAnswering;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                controller: _scroll,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverToBoxAdapter(
                    child: ContentWidth(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const BrandBar(),
                          const SizedBox(height: 24),
                          ScreenHeading(l10n.tabHelp, intro: l10n.helpIntro),
                          const SizedBox(height: 20),
                          AgentCard(onTap: _openChat),
                          const SizedBox(height: 24),
                          if (turns.isEmpty) ...[
                            Semantics(
                              header: true,
                              child: Text(
                                l10n.assistantTitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(l10n.assistantNote),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (turns.isEmpty)
                    SliverToBoxAdapter(
                      child: ContentWidth(
                        child: Wrap(
                          spacing: 8,
                          children: [
                            for (final question in [
                              l10n.assistantAsk1,
                              l10n.assistantAsk2,
                              l10n.assistantAsk3,
                            ])
                              ActionChip(
                                label: Text(question),
                                onPressed: () => _ask(question),
                              ),
                          ],
                        ),
                      ),
                    )
                  else ...[
                    SliverToBoxAdapter(
                      child: ListHeading(
                        l10n.assistantTitle,
                        action: TextButton(
                          onPressed: assistant.clear,
                          child: Text(l10n.assistantClear),
                        ),
                      ),
                    ),
                    SliverList.builder(
                      itemCount: turns.length,
                      itemBuilder: (context, index) => AssistantExchange(
                        turn: turns[index],
                        isLast: index == turns.length - 1,
                        onAskAgain: assistant.askAgain,
                        onAgent: _openChat,
                      ),
                    ),
                  ],
                  const SliverPadding(padding: EdgeInsets.only(bottom: 16)),
                ],
              ),
            ),
            MessageComposer(
              controller: _question,
              hint: l10n.assistantHint,
              maxLength: 500,
              onSend: isAnswering ? null : _ask,
              note: l10n.assistantFinePrint,
            ),
          ],
        ),
      ),
    );
  }
}
