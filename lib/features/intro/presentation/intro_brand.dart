import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/features/intro/presentation/letter_reveal.dart';
import 'package:dgte_degrees/shared/widgets/agency_logo.dart';
import 'package:material_ui/material_ui.dart';

/// The agency's logo popping in under the scene, and its name writing itself in under that.
class IntroBrand extends StatelessWidget {
  const IntroBrand({
    required this.branding,
    required this.logo,
    required this.logoScale,
    required this.name,
    super.key,
  });

  final Branding branding;

  /// How far the logo and the name are in, 0 to 1.
  final Animation<double> logo;
  final Animation<double> name;
  final Animation<double> logoScale;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: FractionallySizedBox(
        heightFactor: 0.46,
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(28, 0, 28, 16),
          // Smaller rather than cut off, on a short screen or with very large text.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 340),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FadeTransition(
                    opacity: logo,
                    child: ScaleTransition(
                      scale: logoScale,
                      child: AgencyLogo(branding: branding, size: 128),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Rather a little smaller than with one word alone on a second line.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: LetterReveal(
                        text: branding.displayName,
                        progress: name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
