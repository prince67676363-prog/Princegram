load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

# Aggregator of the feature modules: only `register()` calls. TelegramUI depends on it.
# Owner: W1-2; the twelve feature modules are listed once here so nobody edits it in waves 2–4.
swift_library(
    name = "GGFeatures",
    module_name = "GGFeatures",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//Princegramm/GGSettingsUI:GGSettingsUI",
        "//Princegramm/Features/Shared:GGFeaturesShared",
        "//Princegramm/Features/GhostMode:GGGhostMode",
        "//Princegramm/Features/AntiDelete:GGAntiDelete",
        "//Princegramm/Features/Messages:GGMessages",
        "//Princegramm/Features/Appearance:GGAppearance",
        "//Princegramm/Features/Interface:GGInterface",
        "//Princegramm/Features/Voice:GGVoice",
        "//Princegramm/Features/CameraMasks:GGCameraMasks",
        "//Princegramm/Features/CallsMedia:GGCallsMedia",
        "//Princegramm/Features/Security:GGSecurity",
        "//Princegramm/Features/NetworkSpoof:GGNetworkSpoof",
        "//Princegramm/Features/Vless:GGVless",
        "//Princegramm/Features/ProfileExport:GGProfileExport",
        # W5-SG: Swiftgram-parity features
        "//Princegramm/Features/Extras:GGExtras",
        # W7-RD2: «Дата регистрации»
        "//Princegramm/Features/RegDate:GGRegDate",
        # OWN1108-C: «Скачивание из TikTok»
        "//Princegramm/Features/TikTok:GGTikTok",
    ],
    visibility = [
        "//visibility:public",
    ],
)
