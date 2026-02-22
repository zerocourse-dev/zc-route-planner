# frozen_string_literal: true

# Weighted Graph with adjacency list representation.
#
# Supports both directed and undirected graphs. Nodes can have optional
# coordinate data (x, y) for A* heuristic calculations.
#
# Hint: Start with add_node/add_edge, then neighbors/weight, then load_csv.

class Graph
  # A node with optional coordinates for spatial graphs.
  Node = Struct.new(:id, :x, :y, keyword_init: true)

  # Initialize an empty graph.
  #
  # @param directed [Boolean] if true, edges are one-directional (default: false)
  def initialize(directed: false)
    raise NotImplementedError, "Implement initialize"
  end

  # Return the adjacency list (Hash of node_id => [{neighbor_id:, weight:}]).
  # @return [Hash]
  attr_reader :adjacency_list

  # Return the nodes (Hash of node_id => Node).
  # @return [Hash]
  attr_reader :nodes

  # Return whether the graph is directed.
  # @return [Boolean]
  attr_reader :directed

  # Add a node to the graph.
  #
  # @param id [String, Integer] unique node identifier
  # @param x [Numeric, nil] x coordinate (optional)
  # @param y [Numeric, nil] y coordinate (optional)
  # @return [self]
  def add_node(id, x: nil, y: nil)
    raise NotImplementedError, "Implement add_node"
  end

  # Add a weighted edge between two nodes.
  # Creates the nodes if they don't exist.
  # For undirected graphs, adds edges in both directions.
  #
  # @param from [String, Integer] source node
  # @param to [String, Integer] destination node
  # @param weight [Numeric] edge weight (default: 1)
  # @return [self]
  def add_edge(from, to, weight: 1)
    raise NotImplementedError, "Implement add_edge"
  end

  # Return the neighbors of a node as an array of {id:, weight:} hashes.
  #
  # @param node_id [String, Integer]
  # @return [Array<Hash>] [{id:, weight:}, ...]
  def neighbors(node_id)
    raise NotImplementedError, "Implement neighbors"
  end

  # Return the weight of the edge from `from` to `to`, or nil if no edge.
  #
  # @param from [String, Integer]
  # @param to [String, Integer]
  # @return [Numeric, nil]
  def weight(from, to)
    raise NotImplementedError, "Implement weight"
  end

  # Return all node IDs.
  # @return [Array]
  def node_ids
    raise NotImplementedError, "Implement node_ids"
  end

  # Return the number of nodes.
  # @return [Integer]
  def node_count
    raise NotImplementedError, "Implement node_count"
  end

  # Return all edges as [[from, to, weight], ...].
  # For undirected graphs, each edge appears once (not twice).
  # @return [Array<Array>]
  def edges
    raise NotImplementedError, "Implement edges"
  end

  # Load a graph from CSV data.
  # Format: "from,to,weight" per line (one edge per line).
  #
  # @param csv_string [String] CSV content
  # @return [self]
  def load_csv(csv_string)
    raise NotImplementedError, "Implement load_csv"
  end
end
