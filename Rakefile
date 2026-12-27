task default: :test

desc "Run test/ on PicoRuby with this gem and a fake of its Swift library"
task test: :build do
  sh "pico", "test"
end

desc "Build PicoRuby with this gem and a fake of its Swift library"
task :build do
  sh "pico", "build"
end
