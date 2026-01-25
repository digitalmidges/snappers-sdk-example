source 'https://github.com/Snappers-tv/SnappersSDKDist.git'
source 'https://github.com/Snappers-tv/HaishinKit.swift'
source 'https://github.com/CocoaPods/Specs.git'

platform :ios, '16.0'

# REQUIRED: Firebase 12 and modern Swift SDKs require modular headers
use_modular_headers!

target 'SnappersSdkExample' do
  # Use dynamic frameworks
  use_frameworks!

  # Snappers SDK
  pod 'SnappersSDK', '1.12.0'

  # Dependencies & Overrides
#  pod 'GoogleMaps', '~> 9.2.0'
  
  # CRITICAL: Overriding GeoFire to use a version compatible with Firebase 12/arm64
#  pod 'GeoFire', :git => 'https://github.com/digitalmidges/geofire-objc.git'

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      # Your existing settings (keep them)
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'

      # EXCLUDE arm64 for simulator - XCFramework only supports x86_64 simulator
      config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = 'arm64'

      config.build_settings['ONLY_ACTIVE_ARCH'] = 'NO'
      config.build_settings['BUILD_LIBRARY_FOR_DISTRIBUTION'] = 'YES'

      # Disable strict module checking for old XCFrameworks
      config.build_settings['CLANG_ENABLE_EXPLICIT_MODULES'] = 'NO'
      config.build_settings['SWIFT_EXPERIMENTAL_EXPLICIT_MODULES'] = 'NO'

      # Enable modules for Firebase headers
      config.build_settings['CLANG_ENABLE_MODULES'] = 'YES'

      # Force Swift 5 language mode for Xcode 16 compatibility
      config.build_settings['SWIFT_VERSION'] = '5.0'
    end

    # Keep your BoringSSL-GRPC fix if you have it
    if target.name == 'BoringSSL-GRPC'
      target.source_build_phase.files.each do |file|
        if file.settings && file.settings['COMPILER_FLAGS']
          flags = file.settings['COMPILER_FLAGS'].split
          flags.reject! { |flag| flag == '-GCC_WARN_INHIBIT_ALL_WARNINGS' }
          file.settings['COMPILER_FLAGS'] = flags.join(' ')
        end
      end
    end
  end

  # ALSO exclude arm64 for the main project when building for simulator
  installer.generated_projects.each do |project|
    project.targets.each do |target|
      target.build_configurations.each do |config|
        config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = 'arm64'
      end
    end
  end
end
