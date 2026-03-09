source 'https://github.com/Snappers-tv/HaishinKit.swift'
source 'https://github.com/Snappers-tv/SnappersSDKDist.git'
source 'https://cdn.cocoapods.org/'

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
      
      # Enables framework distribution for xcframework compatibility
      config.build_settings['BUILD_LIBRARY_FOR_DISTRIBUTION'] = 'YES'

    end
  end

  # Patch EVReflection for newer Swift compilers used by recent Xcode versions.
  ev_reflectable = installer.sandbox.root + 'EVReflection/Source/EVReflectable.swift'
  if File.exist?(ev_reflectable)
    contents = File.read(ev_reflectable)
    contents = contents.gsub(
      'static public func == (lhs: EVReflectable, rhs: EVReflectable) -> Bool {',
      'static public func == (lhs: Self, rhs: Self) -> Bool {'
    )
    contents = contents.gsub(
      'static public func != (lhs: EVReflectable, rhs: EVReflectable) -> Bool {',
      'static public func != (lhs: Self, rhs: Self) -> Bool {'
    )
    File.write(ev_reflectable, contents)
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
