"""
func is_reachable(axial: Vector2i) -> bool:
	return (flags[axial_to_id(axial)] & flag_reachable) != 0


func is_visible(axial: Vector2i) -> bool:
	return (flags[axial_to_id(axial)] & flag_visible) != 0


func axial_reachables(start: Vector2i, distance: int) -> Array[Vector2i]:
	var visited: Array[Vector2i]
	
	if !is_reachable(start):
		return visited
	
	visited.append(start)
	
	var fringes: Array[Array] # Array[Array[Vector2i]]
	
	fringes.append([start])
	
	for k in range(1, distance + 1):
		fringes.append([])
		
		for axial in fringes[k-1]:
			for dir in range(0, 6):
				var neighbor: Vector2i = axial_neighbor(axial, dir)
				
				if neighbor not in visited and is_reachable(neighbor):
					visited.append(neighbor)
					
					fringes[k].append(neighbor)

	return visited


func axial_visibles(start: Vector2i, distance: int) -> Array[Vector2i]:
	var visited: Array[Vector2i]
	
	if !is_reachable(start):
		return visited
	
	visited.append(start)
	
	var fringes: Array[Array] # Array[Array[Vector2i]]
	
	fringes.append([start])
	
	for k in range(1, distance + 1):
		fringes.append([])
		
		for axial in fringes[k-1]:
			for dir in range(0, 6):
				var neighbor: Vector2i = axial_neighbor(axial, dir)
				
				if neighbor not in visited and is_visible(neighbor):
					visited.append(neighbor)
					
					fringes[k].append(neighbor)

	return visited
"""
