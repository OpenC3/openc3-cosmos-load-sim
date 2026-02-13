# encoding: ascii-8bit

# Copyright 2022 Ball Aerospace & Technologies Corp.
# All Rights Reserved.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See
# LICENSE.md for more details.

# Modified by OpenC3, Inc.
# All changes Copyright 2026, OpenC3, Inc.
# All Rights Reserved

# Provides a demonstration of a Simulated Target

require 'openc3'

module OpenC3
  # Simulated instrument for the load sim.
  class SimLoadsim < SimulatedTarget
    def initialize(target_name)
      super(target_name)
    end

    def set_rates
      period_100hz = <%= (100.0 / num_each_tlm_packet_per_sec.to_f).to_i %>
      <% num_tlm_packets.to_i.times do |index| %>
        set_rate("PKT<%= index %>", period_100hz)
      <% end %>
    end

    def write(packet)
    end

    def graceful_kill
    end

    def read(count_100hz, time)
      get_pending_packets(count_100hz)
    end
  end
end
