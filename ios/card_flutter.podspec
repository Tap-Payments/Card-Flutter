#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint card_flutter.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'card_flutter'
  s.version          = '1.0.0'
  s.summary          = 'Accept a payment with one or multiple payment methods securely. Powered by Tap Payments'
  s.description      = <<-DESC
A new Flutter project.
                       DESC
  s.homepage         = 'https://tap.company'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'a.maqbool@tap.company' }
  s.source           = { :path => '.' }
  # The same sources are used by Swift Package Manager (card_flutter/Package.swift).
  s.source_files = 'card_flutter/Sources/card_flutter/**/*'
  s.dependency 'Flutter'
  # CocoaPods trunk became read-only in December 2026 and stops at Card-iOS 1.0.10. 1.0.11 is
  # published to Tap's spec repo (https://github.com/Tap-Payments/PodSpecs): apps whose Podfile lists
  # that source get 1.0.11, the others keep 1.0.10. Swift Package Manager builds use
  # card_flutter/Package.swift, which takes Card-iOS 1.0.11.
  s.dependency 'Card-iOS', '>= 1.0.10', '<= 1.0.11'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
