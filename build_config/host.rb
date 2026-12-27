# The VM of `pico test`: `swift` is test/fake/bin/swift, which builds test/fake in place of ext/PicoRubyVision
ENV["PATH"] = "#{File.expand_path("../test/fake/bin", __dir__)}:#{ENV["PATH"]}"

load File.join(MRUBY_ROOT, "build_config", "default.rb")
MRuby.targets["host"].instance_eval do
  gem gemdir: File.expand_path("..", __dir__)
end
