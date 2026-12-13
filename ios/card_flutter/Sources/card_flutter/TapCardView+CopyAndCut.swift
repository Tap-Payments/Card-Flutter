import Foundation
import Card_iOS

extension TapCardView {
    /// Passes the widget's `disableCopyAndCut` (true when missing) to the card view. Call it before
    /// `initTapCardSDK`: the card view applies it from the next load of the card form.
    ///
    /// Card-iOS has the setting from 1.0.11. CocoaPods installs 1.0.10 when the app's Podfile doesn't
    /// list Tap's spec repo, so the setting is set by name, and left out when Card-iOS doesn't have it.
    func applyCopyAndCutSetting(from arguments: [String: Any]?) {
        let disableCopyAndCut = arguments?["disableCopyAndCut"] as? Bool ?? true
        guard responds(to: NSSelectorFromString("setDisableCopyAndCut:")) else { return }
        setValue(disableCopyAndCut, forKey: "disableCopyAndCut")
    }
}
