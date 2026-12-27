# A host build with this gem and the gem that embeds app.rb, whose binary is the only one besides mrbc.
# example/Rakefile sets MRUBY_CONFIG to this file and MRUBY_BUILD_DIR to example/build.
MRuby::Build.new do |conf|
  conf.toolchain :gcc

  conf.cc.defines << "MRB_TICK_UNIT=4"
  conf.cc.defines << "MRB_TIMESLICE_TICK_COUNT=3"
  conf.cc.defines << "PICORB_PLATFORM_POSIX"
  conf.cc.defines << "MRB_INT64"
  conf.cc.defines << "MRB_NO_BOXING"
  conf.cc.defines << "MRB_UTF8_STRING"

  conf.picoruby   # select the full mruby VM (PICORB_VM_MRUBY)

  conf.gembox "mruby-posix"
  # The gembox `minimum` without picoruby-bin-picoruby
  conf.gem core: "mruby-compiler"
  conf.gem core: "mruby-bin-mrbc"
  conf.gem core: "picoruby-mruby"
  conf.gembox "core"
  conf.gembox "stdlib"
  conf.gem core: "picoruby-env"

  conf.gem File.expand_path("..", __dir__)
  conf.gem "#{__dir__}/mrbgems/picoruby-vision-example"
end
