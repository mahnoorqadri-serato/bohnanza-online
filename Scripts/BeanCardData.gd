class_name BeanCardData
extends Resource

# coins earned : number of beans needed. Missing keys mean that payout doesn't exist.
const COFFEE_BEANOMETER: Dictionary[int, int] = {1: 4, 2: 7, 3: 10, 4: 12}
const WAX_BEANOMETER: Dictionary[int, int] = {1: 4, 2: 7, 3: 9, 4: 11}
const BLUE_BEANOMETER: Dictionary[int, int] = {1: 4, 2: 6, 3: 8, 4: 10}
const CHILI_BEANOMETER: Dictionary[int, int] = {1: 3, 2: 6, 3: 8, 4: 9}
const STINK_BEANOMETER: Dictionary[int, int] = {1: 3, 2: 5, 3: 7, 4: 8}
const GREEN_BEANOMETER: Dictionary[int, int] = {1: 3, 2: 5, 3: 6, 4: 7}
const SOY_BEANOMETER: Dictionary[int, int] = {1: 2, 2: 4, 3: 6, 4: 7}
const BLACK_EYED_BEANOMETER: Dictionary[int, int] = {1: 2, 2: 4, 3: 5, 4: 6}
const RED_BEANOMETER: Dictionary[int, int] = {1: 2, 2: 3, 3: 4, 4: 5}
const GARDEN_BEANOMETER: Dictionary[int, int] = {2: 2, 3: 3}
const COCOA_BEANOMETER: Dictionary[int, int] = {2: 2, 3: 3, 4: 4}

@export var beanometer_data: Array[Dictionary] = [ ...same list... ]

const COFFEE_FREQ: int = 24
const WAX_FREQ: int = 22
const BLUE_FREQ: int = 20
const CHILI_FREQ: int = 18
const STINK_FREQ: int = 16
const GREEN_FREQ: int = 14
const SOY_FREQ: int = 12
const BLACK_EYED_FREQ: int = 10
const RED_FREQ: int = 8
const GARDEN_FREQ: int = 6
const COCOA_FREQ: int = 4

@export var bean_names: Array[String] = [
	"Coffee Bean",
	"Wax Bean",
	"Blue Bean",
	"Chili Bean",
	"Stink Bean",
	"Green Bean",
	"Soy Bean",
	"Black-eyed Bean",
	"Red Bean",
	"Garden Bean",
	"Cocoa Bean",
]

@export var bean_freq: Array[int] = [
	COFFEE_FREQ,
	WAX_FREQ,
	BLUE_FREQ,
	CHILI_FREQ,
	STINK_FREQ,
	GREEN_FREQ,
	SOY_FREQ,
	BLACK_EYED_FREQ,
	RED_FREQ,
	GARDEN_FREQ,
	COCOA_FREQ,
]

@export var beanometer_data: Array[Vector4i] = [
	COFFEE_BEANOMETER,
	WAX_BEANOMETER,
	BLUE_BEANOMETER,
	CHILI_BEANOMETER,
	STINK_BEANOMETER,
	GREEN_BEANOMETER,
	SOY_BEANOMETER,
	BLACK_EYED_BEANOMETER,
	RED_BEANOMETER,
	GARDEN_BEANOMETER,
	COCOA_BEANOMETER,
]
