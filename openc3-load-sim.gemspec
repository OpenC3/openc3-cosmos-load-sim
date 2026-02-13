# encoding: ascii-8bit

# Copyright 2022 Ball Aerospace & Technologies Corp.
# All Rights Reserved.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
# See LICENSE.md for more details.

# Modified by OpenC3, Inc.
# All changes Copyright 2026, OpenC3, Inc.
# All Rights Reserved

# Create the overall gemspec
spec = Gem::Specification.new do |s|
  s.name = 'openc3-load-sim'
  s.summary = 'OpenC3 Load Simulator'
  s.description = <<-EOF
  This plugin provides a load simulator target and interface to OpenC3.
  Provide key performance variables and this plugin will generate a target that produces a representative load of telemetry packets.
  EOF
  s.authors = ['Ryan Melton', 'Jason Thomas']
  s.email = ['rmelton@openc3.com', 'jmthomas@openc3.com']
  s.homepage = 'https://github.com/OpenC3/openc3'

  s.platform = Gem::Platform::RUBY
  s.required_ruby_version = '>= 3.0'

  if ENV['VERSION']
    s.version = ENV['VERSION'].dup
  else
    time = Time.now.strftime("%Y%m%d%H%M%S")
    s.version = '0.0.0' + ".#{time}"
  end
  s.license = 'OpenC3'

  s.files = Dir.glob("{targets,lib,procedures,public,tools,microservices}/**/*") + %w(Rakefile LICENSE.md README.md plugin.txt)
  s.metadata = {
    "source_code_uri" => "https://github.com/OpenC3/openc3-cosmos-load-sim",
    "openc3_store_title" => "Load Sim",
    "openc3_store_description" => "This plugin provides a load simulator target and interface to OpenC3. Provide key performance variables and this plugin will generate a target that produces a representative load of command and telemetry packets.",
    "openc3_store_keywords" => "loadsim, testing",
  }
end
