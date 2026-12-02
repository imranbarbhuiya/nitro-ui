internal import NitroModules

final class HybridPlatform: HybridPlatformSpec {
  #if os(macOS)
    static var OS: PlatformOS { .macos }
  #else
    static var OS: PlatformOS { .ios }
  #endif
}
