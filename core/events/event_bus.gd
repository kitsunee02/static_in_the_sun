extends Node
## Global signals only. Prefer direct references for local scene communication.

signal item_collected(item_id: String)
signal interaction_requested(target: Node)
signal puzzle_solved(puzzle_id: String)
signal episode_started(episode_id: String)
signal episode_completed(episode_id: String)
