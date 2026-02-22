# frozen_string_literal: true

require_relative "../lib/graph"
require_relative "../lib/dijkstra"
require_relative "../lib/astar"
require_relative "../lib/kruskal"
require_relative "../lib/route_planner"

RSpec.configure do |config|
  config.formatter = :documentation
end
