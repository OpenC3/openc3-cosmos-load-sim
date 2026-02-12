# encoding: ascii-8bit

# Copyright 2022 Ball Aerospace & Technologies Corp.
# All Rights Reserved.
#
# This program is free software; you can modify and/or redistribute it
# under the terms of the GNU Affero General Public License
# as published by the Free Software Foundation; version 3 with
# attribution addendums as found in the LICENSE.txt
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.

# Modified by OpenC3, Inc.
# All changes Copyright 2022, OpenC3, Inc.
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

  if ENV['VERSION']
    s.version = ENV['VERSION'].dup
  else
    time = Time.now.strftime("%Y%m%d%H%M%S")
    s.version = '0.0.0' + ".#{time}"
  end
  s.licenses = ['AGPL-3.0-only', 'Nonstandard']

  s.files = Dir.glob("{targets,lib,procedures,public,tools,microservices}/**/*") + %w(Rakefile LICENSE.txt README.md plugin.txt)
  s.metadata = {
    "source_code_uri" => "https://github.com/OpenC3/openc3-cosmos-load-sim",
    "openc3_store_title" => "Load Sim",
    "openc3_store_description" => "This plugin provides a load simulator target and interface to OpenC3. Provide key performance variables and this plugin will generate a target that produces a representative load of command and telemetry packets.",
    "openc3_store_keywords" => "loadsim, testing",
  }
end
