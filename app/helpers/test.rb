def ArrayChallenge(strArr)
  # Build graph (directed edges) and indegree map
  graph = Hash.new { |h, k| h[k] = [] }
  indegree = Hash.new(0)
  nodes = Set.new

  strArr.each do |relation|
    a, sign, b = relation[0], relation[1], relation[2]
    nodes << a
    nodes << b

    if sign == ">"
      graph[a] << b
      indegree[b] += 1
      indegree[a] ||= 0
    elsif sign == "<"
      graph[b] << a
      indegree[a] += 1
      indegree[b] ||= 0
    end
  end

  # Function to count topological orderings (DFS)
  def count_orders(graph, indegree, nodes)
    zero_indegree = nodes.select { |n| indegree[n] == 0 }
    return 1 if zero_indegree.empty? && indegree.values.all?(&:zero?)
    return 0 if zero_indegree.empty? # cycle or impossible ordering

    total = 0
    zero_indegree.each do |n|
      new_indegree = indegree.dup
      graph[n].each { |neigh| new_indegree[neigh] -= 1 }
      new_indegree.delete(n)
      total += count_orders(graph, new_indegree, nodes - [n])
    end
    total
  end

  count_orders(graph, indegree, nodes)
end

# Example test cases
puts ArrayChallenge(["A>B", "A<C", "C<Z"])  # Output: 1
puts ArrayChallenge(["A>B", "B<R", "R<G"])  # Output: 3
