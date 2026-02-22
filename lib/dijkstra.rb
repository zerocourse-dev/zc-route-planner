# frozen_string_literal: true

# Dijkstra's Shortest Path Algorithm.
#
# Finds the shortest path from a source node to all other nodes (or a specific
# destination) in a weighted graph with non-negative edge weights.
#
# Uses a min-heap (priority queue) for O((V + E) log V) performance.
#
# Hint: Implement shortest_path first, then all_distances.

class Dijkstra
  # Initialize with a Graph instance.
  #
  # @param graph [Graph]
  def initialize(graph)
    raise NotImplementedError, "Implement initialize"
  end

  # Find the shortest path from source to destination.
  #
  # @param source [String, Integer] start node
  # @param destination [String, Integer] end node
  # @return [Hash] { path: [node_ids], distance: Numeric } or { path: [], distance: Float::INFINITY }
  #
  # Example:
  #   dijkstra.shortest_path("A", "D")
  #   # => { path: ["A", "B", "D"], distance: 7 }
  def shortest_path(source, destination)
    raise NotImplementedError, "Implement shortest_path"
  end

  # Return the shortest distances from source to all reachable nodes.
  #
  # @param source [String, Integer]
  # @return [Hash] { node_id => distance }
  def all_distances(source)
    raise NotImplementedError, "Implement all_distances"
  end
end
