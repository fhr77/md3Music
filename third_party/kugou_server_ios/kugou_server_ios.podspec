Pod::Spec.new do |s|
  s.name              = 'kugou_server_ios'
  s.version           = '0.1.0'
  s.summary           = 'Static Rust API server bridge for MD3Music on iOS.'
  s.description       = 'Links the Rust API server and spectrum FFI into the iOS app.'
  s.homepage          = 'https://github.com/zzyoxml/md3Music'
  s.license           = { :type => 'AGPL-3.0-or-later' }
  s.author            = { 'md3Music contributors' => 'https://github.com/zzyoxml/md3Music' }
  s.source            = { :path => '.' }
  s.source_files      = 'ios/kugou_server_ios/Sources/kugou_server_ios/**/*.{h,m,c}'
  s.public_header_files = 'ios/kugou_server_ios/Sources/kugou_server_ios/include/kugou_server_ios/*.h'
  s.vendored_frameworks = 'ios/kugou_server_ios/Frameworks/kugou_server.xcframework'
  s.dependency        'Flutter'
  s.platform          = :ios, '13.0'
  s.frameworks        = 'CoreFoundation', 'Security', 'SystemConfiguration'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end
