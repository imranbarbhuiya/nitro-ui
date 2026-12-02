import { Platform as NativePlatform } from './specs/Platform.nitro'

function selectPlatform<IOS, Android, MacOS>(values: { ios: IOS; android: Android; macos: MacOS }): IOS | Android | MacOS
function selectPlatform<IOS, Android>(values: { ios: IOS; android: Android }): IOS | Android
function selectPlatform<IOS, Android, MacOS>(values: { ios: IOS; android: Android; macos?: MacOS }): IOS | Android | MacOS | undefined {
  const os = NativePlatform.OS
  if (os === 'macos') {
    if ('macos' in values) {
      return values.macos
    }
    throw new Error("Platform.select was called on macOS without a 'macos' value.")
  }
  return values[os]
}

export const Platform = {
  /**
   * The platform the app runs on.
   * Release bundles replace it with their platform.
   */
  OS: NativePlatform.OS,

  /**
   * Returns the value for the platform the app runs on.
   * Release bundles keep only the value for their platform.
   */
  select: selectPlatform,
}
