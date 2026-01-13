Pod::Spec.new do |s|
  s.name             = 'SelvageVerifierSDK'
  s.version          = '1.0.0'
  s.summary          = 'Selvage verifier iOS SDK'
  
  s.description      = 'Selvage Verifier SDK for iOS'

  s.homepage         = 'https://github.com/zkMeLabs/zktls-verifier-ios-sdk'
  s.license          = { :type => 'MIT', :text => 'Copyright © zkMe. All rights reserved.' }
  s.author           = { 'Selvage' => 'contact@zk.me' }
  
  s.source           = { 
    :http => 'https://github.com/zkMeLabs/zktls-verifier-ios-sdk/releases/download/v1.0.0/SelvageVerifierSDK-1.0.0.zip',
    :type => 'zip'
  }

  s.ios.deployment_target = '13.0'
  s.swift_versions = ['5.0']

  s.vendored_frameworks = [
    'SelvageVerifierSDK.xcframework',
    'Dependencies/*.xcframework'
  ]

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386'
  }

  s.user_target_xcconfig = {
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386'
  }

  s.requires_arc = true
  s.static_framework = true
end
