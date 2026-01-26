source 'https://github.com/Snappers-tv/HaishinKit.swift'
source 'https://github.com/Snappers-tv/SnappersSDKDist.git'
source 'https://github.com/CocoaPods/Specs.git'

platform :ios, '16.0'

use_modular_headers!

target 'SnappersSdkExample' do
  use_frameworks!
  pod 'SnappersSDK', '1.12.0'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      # Sets minimum iOS version to 16.0 for all pods
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
      
      # Excludes arm64 architecture for iOS simulator (only use x86_64)
      config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = 'arm64'
      
      # Builds only the active architecture, not all architectures
      config.build_settings['ONLY_ACTIVE_ARCH'] = 'NO'
      
      # Enables framework distribution for xcframework compatibility
      config.build_settings['BUILD_LIBRARY_FOR_DISTRIBUTION'] = 'YES'
      
      # Enables Clang modules for proper header compilation
#      config.build_settings['CLANG_ENABLE_MODULES'] = 'YES'
      
      # Forces Swift 5.0 language mode for compatibility
      config.build_settings['SWIFT_VERSION'] = '5.0'
    end
  end
  
  # Apply same settings to generated project targets
  installer.generated_projects.each do |project|
    project.targets.each do |target|
      target.build_configurations.each do |config|
        # Sets minimum iOS version to 16.0 for your main project
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
        
        # Excludes arm64 architecture for iOS simulator in main project
        config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = 'arm64'
      end
    end
  end
end
