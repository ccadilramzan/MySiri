# Uncomment the next line to define a global platform for your project
platform :ios, '13.0'

use_frameworks!

def shared_pods
  pod 'lottie-ios', '3.4.3'
  pod 'Alamofire'
  pod 'SwiftyJSON'
  pod 'ObjectMapper'
  pod 'SDWebImage', '~> 5.0'
  pod 'SwiftMessages'
  pod 'AKSideMenu'
  pod 'AudioStreaming'
  # pod 'JWTDecode', '~> 3.1'
  # pod 'SwiftAudioEx', '~> 1.0.0'
  # pod 'Firebase/Performance'
  # pod 'Firebase/Crashlytics'
  # pod 'Firebase/Analytics'
  # pod 'Firebase/Database'
  pod 'InstantSearchVoiceOverlay'
end

target 'MySiri' do
  shared_pods
end

post_install do |installer|
  # Force bitcode OFF for all pods
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['ENABLE_BITCODE'] = 'NO'
    end
  end

  # Fix for BoringSSL-GRPC extra flags
  installer.pods_project.targets.each do |target|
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

  # Extra fix to avoid rsync sandbox issues
  installer.aggregate_targets.each do |aggregate_target|
    aggregate_target.user_project.native_targets.each do |target|
      target.build_configurations.each do |config|
        config.build_settings['COPY_PHASE_STRIP'] = 'NO'
        config.build_settings['EXPANDED_CODE_SIGN_IDENTITY'] = ''
      end
    end
  end
end
