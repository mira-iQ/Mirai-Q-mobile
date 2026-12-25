/// Flip to true once an AIEngine adapter (MLC LLM or llama.cpp) is wired in.
/// Until a model has really loaded on a device, Mirai-Q reports offline
/// learning mode and never claims AI support.
const bool kNativeRuntimeIntegrated = false;

enum ModelChoice { now, later, skip }

String modelChoiceLabel(ModelChoice choice) {
  switch (choice) {
    case ModelChoice.now:
      return 'Download now';
    case ModelChoice.later:
      return 'Download later';
    case ModelChoice.skip:
      return 'Skipped';
  }
}

/// Planned model shown during onboarding. Values come from the product docs
/// and must be replaced with benchmark results before release.
class ModelOffer {
  const ModelOffer({
    required this.name,
    required this.quantisation,
    required this.approxSizeMb,
    required this.confirmed,
  });

  final String name;
  final String quantisation;
  final int approxSizeMb;
  final bool confirmed;
}

const ModelOffer kPlannedModel = ModelOffer(
  name: 'Qwen2.5 1.5B',
  quantisation: 'q4',
  approxSizeMb: 873,
  confirmed: false,
);
