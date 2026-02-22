# frozen_string_literal: true

# A* Pathfinding Algorithm.
#
# Like Dijkstra's, but uses a heuristic function to guide search toward
# the goal. For spatial graphs, use Euclidean distance as the heuristic.
#
# Hint: It's Dijkstra's + heuristic. Priority = g(n) + h(n) where
# g(n) is distance from start and h(n) is estimated distance to goal.

class AStar
  # Initialize with a Graph instance and optional heuristic function.
  #
  # @param graph [Graph]
  # @param heuristic [Proc, nil] custom heuristic function f(node_id, goal_id) -> Numeric
  #   If nil, uses Euclidean distance from node coordinates (graph must have x/y).
  def initialize(graph, heuristic: nil)
    raise NotImplementedError, "Implement initialize"
  end

  # Find the shortest path from source to destination using A*.
  #
  # @param source [String, Integer]
  # @param destination [String, Integer]
  # @return [Hash] { path: [node_ids], distance: Numeric, nodes_explored: Integer }
  #
  # Example:
  #   astar.shortest_path("A", "D")
  #   # => { path: ["A", "B", "D"], distance: 7, nodes_explored: 3 }
  def shortest_path(source, destination)
    raise NotImplementedError, "Implement shortest_path"
  end

  private

  # Default heuristic: Euclidean distance between node coordinates.
  # Returns 0 if coordinates are not available (degrades to Dijkstra's).
  #
  # @param node_id [String, Integer]
  # @param goal_id [String, Integer]
  # @return [Numeric]
  def euclidean_distance(node_id, goal_id)
    raise NotImplementedError, "Implement euclidean_distance"
  end
end
