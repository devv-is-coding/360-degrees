import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:material_ui/material_ui.dart';

/// A screen that is one form: a bar, then [children] in one scrolling column that stays above
/// the keyboard. With [showNotice], a read-only agency's notice comes first, for the screens
/// outside the home tabs, which show it themselves.
class FormPage extends StatelessWidget {
  const FormPage({
    required this.children,
    this.formKey,
    this.title,
    this.leading,
    this.showNotice = false,
    super.key,
  });

  final GlobalKey<FormState>? formKey;
  final String? title;
  final Widget? leading;
  final bool showNotice;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return Scaffold(
      appBar: AppBar(
        leading: leading,
        title: title == null ? null : Text(title),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            if (showNotice) const ReadOnlyBanner(),
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.only(top: 8, bottom: 32),
                child: ContentWidth(
                  child: AutofillGroup(
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: children,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
