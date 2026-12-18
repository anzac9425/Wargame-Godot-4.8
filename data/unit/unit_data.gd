extends Resource
class_name UnitData


enum Branch { INFANTRY, ARMOR, MECHANIZED, ARTILLERY, RECON }
enum Echelon { COMPANY, BATTALION, REGIMENT, BRIGADE, DIVISION, CORPS }


@export var name: String
@export var branch: Branch
@export var echelon: Echelon

@export var is_hq: bool

@export var attack: int
@export var defense: int
@export var movement_point: int
@export var attack_range: int
