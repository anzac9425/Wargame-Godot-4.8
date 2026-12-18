extends Resource
class_name FactionData


enum Affiliation { FRIENDLY, HOSTILE, NEUTRAL, UNKNOWN }


@export var name: String
@export var color: Color
@export var affiliation: Affiliation
