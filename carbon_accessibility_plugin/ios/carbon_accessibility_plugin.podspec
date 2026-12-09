#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint carbon_accessibility_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'carbon_accessibility_plugin'
  s.version          = '0.0.1'
  s.summary          = 'Carbon accessibility integration for Flutter.'
  s.description      = <<-DESC
Provides Carbon apps with native accessibility settings.
                       DESC
  s.homepage         = 'https://github.com/jbkolaka/carbon_design_system'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Carbon Design System contributors' => 'opensource@ibm.com' }
  s.source           = { :path => '.' }
  s.source_files = 'carbon_accessibility_plugin/Sources/carbon_accessibility_plugin/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  # s.resource_bundles = {'carbon_accessibility_plugin_privacy' => ['carbon_accessibility_plugin/Sources/carbon_accessibility_plugin/PrivacyInfo.xcprivacy']}
end
