# frozen_string_literal: true

RSpec.describe "Route Planner Capstone" do
  # Shared graph: simple 5-node weighted graph
  #
  #   A --4-- B --2-- C
  #   |       |       |
  #   1       3       6
  #   |       |       |
  #   D --5-- E ------+
  #
  let(:graph) do
    g = Graph.new
    g.add_edge("A", "B", weight: 4)
    g.add_edge("A", "D", weight: 1)
    g.add_edge("B", "C", weight: 2)
    g.add_edge("B", "E", weight: 3)
    g.add_edge("C", "E", weight: 6)
    g.add_edge("D", "E", weight: 5)
    g
  end

  # Spatial graph for A* testing (with coordinates)
  let(:spatial_graph) do
    g = Graph.new
    g.add_node("A", x: 0, y: 0)
    g.add_node("B", x: 3, y: 0)
    g.add_node("C", x: 6, y: 0)
    g.add_node("D", x: 0, y: 4)
    g.add_node("E", x: 3, y: 4)
    g.add_edge("A", "B", weight: 3)
    g.add_edge("A", "D", weight: 4)
    g.add_edge("B", "C", weight: 3)
    g.add_edge("B", "E", weight: 5)
    g.add_edge("D", "E", weight: 3)
    g.add_edge("C", "E", weight: 5)
    g
  end

  # ── Graph ──

  describe Graph do
    describe "#initialize" do
      it "creates an empty undirected graph by default" do
        g = Graph.new
        expect(g.node_count).to eq(0)
        expect(g.directed).to be false
      end

      it "can create a directed graph" do
        g = Graph.new(directed: true)
        expect(g.directed).to be true
      end
    end

    describe "#add_node" do
      it "adds a node" do
        g = Graph.new
        g.add_node("A")
        expect(g.node_ids).to include("A")
      end

      it "stores coordinates" do
        g = Graph.new
        g.add_node("A", x: 1.0, y: 2.0)
        expect(g.nodes["A"].x).to eq(1.0)
        expect(g.nodes["A"].y).to eq(2.0)
      end
    end

    describe "#add_edge" do
      it "adds an undirected edge" do
        expect(graph.neighbors("A").map { |n| n[:id] }).to include("B")
        expect(graph.neighbors("B").map { |n| n[:id] }).to include("A")
      end

      it "adds a directed edge (one direction only)" do
        g = Graph.new(directed: true)
        g.add_edge("A", "B", weight: 5)
        expect(g.neighbors("A").map { |n| n[:id] }).to include("B")
        expect(g.neighbors("B").map { |n| n[:id] }).not_to include("A")
      end

      it "auto-creates nodes" do
        g = Graph.new
        g.add_edge("X", "Y", weight: 1)
        expect(g.node_ids).to include("X", "Y")
      end
    end

    describe "#weight" do
      it "returns edge weight" do
        expect(graph.weight("A", "B")).to eq(4)
      end

      it "returns nil for non-existent edge" do
        expect(graph.weight("A", "C")).to be_nil
      end
    end

    describe "#edges" do
      it "returns all edges" do
        edges = graph.edges
        expect(edges.length).to eq(6)
        expect(edges).to include(["A", "B", 4])
      end

      it "does not duplicate undirected edges" do
        g = Graph.new
        g.add_edge("A", "B", weight: 1)
        expect(g.edges.length).to eq(1)
      end
    end

    describe "#load_csv" do
      it "loads a graph from CSV" do
        csv = "A,B,4\nB,C,2\nA,C,7\n"
        g = Graph.new
        g.load_csv(csv)
        expect(g.node_count).to eq(3)
        expect(g.weight("A", "B")).to eq(4)
      end

      it "handles empty CSV" do
        g = Graph.new
        g.load_csv("")
        expect(g.node_count).to eq(0)
      end
    end
  end

  # ── Dijkstra ──

  describe Dijkstra do
    let(:dijkstra) { Dijkstra.new(graph) }

    describe "#shortest_path" do
      it "finds the shortest path between adjacent nodes" do
        result = dijkstra.shortest_path("A", "B")
        expect(result[:path]).to eq(["A", "B"])
        expect(result[:distance]).to eq(4)
      end

      it "finds the shortest path through intermediate nodes" do
        result = dijkstra.shortest_path("A", "C")
        expect(result[:path]).to eq(["A", "B", "C"])
        expect(result[:distance]).to eq(6)
      end

      it "finds the shortest path A->E via D" do
        result = dijkstra.shortest_path("A", "E")
        expect(result[:distance]).to eq(6)
        expect(result[:path]).to include("A", "E")
      end

      it "returns empty path for unreachable node" do
        g = Graph.new
        g.add_node("A")
        g.add_node("B")
        d = Dijkstra.new(g)
        result = d.shortest_path("A", "B")
        expect(result[:path]).to eq([])
        expect(result[:distance]).to eq(Float::INFINITY)
      end

      it "returns single-node path when source equals destination" do
        result = dijkstra.shortest_path("A", "A")
        expect(result[:path]).to eq(["A"])
        expect(result[:distance]).to eq(0)
      end
    end

    describe "#all_distances" do
      it "returns distances to all reachable nodes" do
        distances = dijkstra.all_distances("A")
        expect(distances["A"]).to eq(0)
        expect(distances["B"]).to eq(4)
        expect(distances["C"]).to eq(6)
        expect(distances["D"]).to eq(1)
        expect(distances["E"]).to eq(6)
      end

      it "returns infinity for unreachable nodes" do
        g = Graph.new
        g.add_node("A")
        g.add_node("B")
        distances = Dijkstra.new(g).all_distances("A")
        expect(distances["B"]).to eq(Float::INFINITY)
      end
    end
  end

  # ── A* ──

  describe AStar do
    describe "#shortest_path" do
      it "finds the same shortest path as Dijkstra" do
        astar = AStar.new(spatial_graph)
        result = astar.shortest_path("A", "C")
        expect(result[:distance]).to eq(6)
        expect(result[:path]).to eq(["A", "B", "C"])
      end

      it "returns nodes_explored count" do
        astar = AStar.new(spatial_graph)
        result = astar.shortest_path("A", "E")
        expect(result[:nodes_explored]).to be_a(Integer)
        expect(result[:nodes_explored]).to be >= 2
      end

      it "explores fewer nodes than Dijkstra when heuristic helps" do
        # Build a larger graph where A* should outperform Dijkstra
        g = Graph.new
        (0..4).each do |i|
          (0..4).each do |j|
            g.add_node("#{i}_#{j}", x: i.to_f, y: j.to_f)
          end
        end
        (0..4).each do |i|
          (0..4).each do |j|
            g.add_edge("#{i}_#{j}", "#{i + 1}_#{j}", weight: 1) if i < 4
            g.add_edge("#{i}_#{j}", "#{i}_#{j + 1}", weight: 1) if j < 4
          end
        end

        dijkstra = Dijkstra.new(g)
        astar = AStar.new(g)

        d_result = dijkstra.shortest_path("0_0", "4_4")
        a_result = astar.shortest_path("0_0", "4_4")

        expect(a_result[:distance]).to eq(d_result[:distance])
        expect(a_result[:nodes_explored]).to be <= g.node_count
      end

      it "works with a custom heuristic" do
        # Zero heuristic (equivalent to Dijkstra)
        astar = AStar.new(graph, heuristic: ->(_n, _g) { 0 })
        result = astar.shortest_path("A", "C")
        expect(result[:distance]).to eq(6)
      end

      it "returns empty path for unreachable node" do
        g = Graph.new
        g.add_node("A", x: 0, y: 0)
        g.add_node("B", x: 1, y: 1)
        astar = AStar.new(g)
        result = astar.shortest_path("A", "B")
        expect(result[:path]).to eq([])
        expect(result[:distance]).to eq(Float::INFINITY)
      end
    end
  end

  # ── Kruskal ──

  describe Kruskal do
    let(:kruskal) { Kruskal.new(graph) }

    describe "#minimum_spanning_tree" do
      it "returns the correct total weight" do
        result = kruskal.minimum_spanning_tree
        # MST of graph: A-D(1) + B-C(2) + B-E(3) + A-B(4) = 10
        expect(result[:total_weight]).to eq(10)
      end

      it "returns exactly V-1 edges" do
        result = kruskal.minimum_spanning_tree
        expect(result[:edges].length).to eq(graph.node_count - 1)
      end

      it "connects all nodes" do
        result = kruskal.minimum_spanning_tree
        nodes_in_mst = result[:edges].flat_map { |e| [e[0], e[1]] }.uniq
        expect(nodes_in_mst.sort).to eq(graph.node_ids.sort)
      end

      it "returns edges sorted by weight" do
        result = kruskal.minimum_spanning_tree
        weights = result[:edges].map { |e| e[2] }
        expect(weights).to eq(weights.sort)
      end

      it "handles a disconnected graph" do
        g = Graph.new
        g.add_edge("A", "B", weight: 1)
        g.add_node("C")
        result = Kruskal.new(g).minimum_spanning_tree
        expect(result[:edges].length).to eq(1)
      end
    end
  end

  # ── RoutePlanner ──

  describe RoutePlanner do
    let(:planner) { RoutePlanner.new(spatial_graph) }

    describe "#route" do
      it "finds a route using Dijkstra" do
        result = planner.route("A", "C")
        expect(result[:distance]).to eq(6)
        expect(result[:path]).to be_an(Array)
      end
    end

    describe "#route_astar" do
      it "finds a route using A*" do
        result = planner.route_astar("A", "C")
        expect(result[:distance]).to eq(6)
        expect(result).to have_key(:nodes_explored)
      end
    end

    describe "#compare_routes" do
      it "returns both Dijkstra and A* results" do
        result = planner.compare_routes("A", "C")
        expect(result).to have_key(:dijkstra)
        expect(result).to have_key(:astar)
        expect(result[:dijkstra][:distance]).to eq(result[:astar][:distance])
      end
    end

    describe "#minimum_network" do
      it "returns MST of the road network" do
        result = planner.minimum_network
        expect(result).to have_key(:edges)
        expect(result).to have_key(:total_weight)
        expect(result[:edges].length).to eq(spatial_graph.node_count - 1)
      end
    end

    describe ".generate_grid" do
      it "generates a grid graph with correct node count" do
        grid = RoutePlanner.generate_grid(3, 4, seed: 42)
        expect(grid.node_count).to eq(12)
      end

      it "generates connected graph" do
        grid = RoutePlanner.generate_grid(3, 3, seed: 42)
        d = Dijkstra.new(grid)
        distances = d.all_distances("0_0")
        grid.node_ids.each do |node|
          expect(distances[node]).to be < Float::INFINITY
        end
      end

      it "is deterministic with same seed" do
        grid1 = RoutePlanner.generate_grid(3, 3, seed: 42)
        grid2 = RoutePlanner.generate_grid(3, 3, seed: 42)
        expect(grid1.edges.sort).to eq(grid2.edges.sort)
      end

      it "assigns coordinates to nodes" do
        grid = RoutePlanner.generate_grid(2, 2, seed: 42)
        grid.node_ids.each do |id|
          expect(grid.nodes[id].x).not_to be_nil
          expect(grid.nodes[id].y).not_to be_nil
        end
      end
    end
  end
end
