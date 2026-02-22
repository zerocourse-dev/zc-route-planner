# Route Planner and Map Navigator

A ZeroCourse capstone project for Quarter 3: Algorithms and Data Structures in Practice.

## What You'll Build

Build a route planning system that loads a weighted graph representing a road network and provides multiple pathfinding algorithms: Dijkstra's shortest path, A* with heuristic, and Kruskal's minimum spanning tree.

### Graph (`lib/graph.rb`)
| Method | Description |
|--------|-------------|
| `add_node(id, x:, y:)` | Add a node with optional coordinates |
| `add_edge(from, to, weight:)` | Add a weighted edge |
| `neighbors(node_id)` | Get adjacent nodes and weights |
| `weight(from, to)` | Get edge weight |
| `edges` | All edges (unduplicated for undirected) |
| `load_csv(csv_string)` | Load graph from CSV |

### Dijkstra (`lib/dijkstra.rb`)
| Method | Description |
|--------|-------------|
| `shortest_path(source, dest)` | Find shortest path and distance |
| `all_distances(source)` | Distances to all reachable nodes |

### A* (`lib/astar.rb`)
| Method | Description |
|--------|-------------|
| `shortest_path(source, dest)` | Find shortest path with heuristic guidance |

### Kruskal (`lib/kruskal.rb`)
| Method | Description |
|--------|-------------|
| `minimum_spanning_tree` | Find MST using sorted edges + Union-Find |

### RoutePlanner (`lib/route_planner.rb`)
| Method | Description |
|--------|-------------|
| `route(from, to)` | Dijkstra route |
| `route_astar(from, to)` | A* route |
| `compare_routes(from, to)` | Compare Dijkstra vs A* |
| `minimum_network` | MST of the road network |
| `RoutePlanner.generate_grid(rows, cols)` | Generate a grid graph |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Implement in this order:
   - `lib/graph.rb` — foundation for everything else
   - `lib/dijkstra.rb` — uses a min-heap (you can use an array-based one)
   - `lib/astar.rb` — Dijkstra + heuristic (Euclidean distance)
   - `lib/kruskal.rb` — sort edges + Union-Find
   - `lib/route_planner.rb` — ties everything together

## Tips

- **Graph**: Use a Hash for adjacency list. `neighbors` returns `[{id:, weight:}]`.
- **Dijkstra**: Use an Array as a simple priority queue (sort + shift). For better perf, build a min-heap.
- **A***: Priority = g(n) + h(n). g = actual distance from start, h = estimated distance to goal.
- **Kruskal**: Sort all edges by weight. For each edge, if the endpoints aren't already connected (Union-Find), add it to MST.
- **generate_grid**: Create nodes at grid positions, connect horizontal and vertical neighbors with random weights.

## Running Tests

```bash
bundle exec rspec                          # Run all tests
bundle exec rspec --format doc             # Verbose output
bundle exec rspec spec/ -e "Dijkstra"      # Run only Dijkstra tests
```
