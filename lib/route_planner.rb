# frozen_string_literal: true

# Route Planner — High-level interface that ties everything together.
#
# Loads a road network graph, provides Dijkstra and A* route finding,
# Kruskal's MST for minimum road network, and comparison tools.
#
# Hint: This is mostly delegation to the other classes. Implement last.

class RoutePlanner
  # Initialize with a Graph.
  #
  # @param graph [Graph]
  def initialize(graph)
    raise NotImplementedError, "Implement initialize"
  end

  # Find the shortest route between two nodes using Dijkstra's algorithm.
  #
  # @param from [String, Integer]
  # @param to [String, Integer]
  # @return [Hash] { path:, distance: }
  def route(from, to)
    raise NotImplementedError, "Implement route"
  end

  # Find the shortest route using A*.
  #
  # @param from [String, Integer]
  # @param to [String, Integer]
  # @return [Hash] { path:, distance:, nodes_explored: }
  def route_astar(from, to)
    raise NotImplementedError, "Implement route_astar"
  end

  # Compare Dijkstra vs A* for the same route.
  #
  # @param from [String, Integer]
  # @param to [String, Integer]
  # @return [Hash] { dijkstra: {path:, distance:}, astar: {path:, distance:, nodes_explored:} }
  def compare_routes(from, to)
    raise NotImplementedError, "Implement compare_routes"
  end

  # Find the minimum spanning tree of the road network.
  #
  # @return [Hash] { edges:, total_weight: }
  def minimum_network
    raise NotImplementedError, "Implement minimum_network"
  end

  # Generate a random grid-based road network.
  #
  # @param rows [Integer] grid rows
  # @param cols [Integer] grid columns
  # @param seed [Integer] random seed
  # @return [Graph] the generated graph
  def self.generate_grid(rows, cols, seed: 42)
    raise NotImplementedError, "Implement generate_grid"
  end
end
