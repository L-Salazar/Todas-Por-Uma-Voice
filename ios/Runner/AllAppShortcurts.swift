import AppIntents

struct AllAppShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
       return [
            AppShortcut(
                intent: HelperVoiceIntent(),
                phrases: [
                    "Carregar compras no \(.applicationName)",
                    "Adicionar itens no \(.applicationName)",
                    "Aumentar itens no \(.applicationName)",
                ]
            )
        ]
    }
}