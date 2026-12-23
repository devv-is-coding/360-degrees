import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:material_ui/material_ui.dart';

/// The text of a customer's details while they are edited, starting from [Account] when there
/// is one.
class NameControllers {
  NameControllers([Account? account])
    : first = TextEditingController(text: account?.firstName),
      middle = TextEditingController(text: account?.middleName),
      last = TextEditingController(text: account?.lastName),
      contactNumber = TextEditingController(text: account?.contactNumber);

  final TextEditingController first;
  final TextEditingController middle;
  final TextEditingController last;
  final TextEditingController contactNumber;

  void dispose() {
    first.dispose();
    middle.dispose();
    last.dispose();
    contactNumber.dispose();
  }
}
