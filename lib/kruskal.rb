# frozen_string_literal: true

# Kruskal's Minimum Spanning Tree Algorithm.
#
# Finds the minimum spanning tree (MST) of an undirected weighted graph
# using sorted edges + Union-Find for cycle detection.
#
# Hint: Sort edges by weight, use Union-Find to check if adding an edge
# creates a cycle. If not, add it to the MST.

class Kruskal
  # Initialize with a Graph instance.
  # The graph should be undirected for MST to make sense.
  #
  # @param graph [Graph]
  def initialize(graph)
    raise NotImplementedError, "Implement initialize"
  end

  # Find the minimum spanning tree.
  #
  # @return [Hash] { edges: [[from, to, weight], ...], total_weight: Numeric }
  def minimum_spanning_tree
    raise NotImplementedError, "Implement minimum_spanning_tree"
  end

  private

  # Simple Union-Find implementation for cycle detection.
  # Students implement find (with path compression) and union (by rank).

  def uf_init(nodes)
    raise NotImplementedError, "Implement uf_init"
  end

  def uf_find(node)
    raise NotImplementedError, "Implement uf_find"
  end

  def uf_union(node_a, node_b)
    raise NotImplementedError, "Implement uf_union"
  end

  def uf_connected?(node_a, node_b)
    raise NotImplementedError, "Implement uf_connected?"
  end
end
