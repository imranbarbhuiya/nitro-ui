internal import Foundation
internal import NitroModules
#if os(macOS)
  internal import AppKit
#else
  internal import UIKit
#endif

final class HybridLinking: HybridLinkingSpec {
  static func openURL(url: String) throws -> any Promise<Void> {
    guard let target = URL(string: url) else {
      throw RuntimeError("\(url) is not a valid URL.")
    }
    let promise: any Promise<Void> = .pending()
    #if os(macOS)
      if NSWorkspace.shared.open(target) {
        promise.resolve()
      } else {
        promise.reject(error: RuntimeError("No app could open \(url)."))
      }
    #else
      UIApplication.shared.open(target) { opened in
        if opened {
          promise.resolve()
        } else {
          promise.reject(error: RuntimeError("No app could open \(url)."))
        }
      }
    #endif
    return promise
  }
}
