import AppIntents
import intelligence

struct HelperVoiceIntent: AppIntent {
  static var title: LocalizedStringResource = "Carregar compras"
  static var openAppWhenRun: Bool = true

  @MainActor
  func perform() async throws -> some IntentResult {
    IntelligencePlugin.notifier.push("openapp")
    return .result()
  }
}