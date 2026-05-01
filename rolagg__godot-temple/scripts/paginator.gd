extends Node3D

@onready var text_field_bg: ColorRect = $"../CanvasLayer/TextFieldBG"
@onready var text_field: RichTextLabel = $"../CanvasLayer/TextFieldBG/MarginContainer/TextField"

var p: int = 0 # page number
var pages: PackedStringArray = []
var reading = true
var dialogue_point = ""

var dialogue_en = {
	"armageddon" : "On July 14, 2149, the humanity faced its end.
Shortly before, the Iron Door appeared to the world.
Only It could have prevented the Armageddon, but it was too late.",

	"caster_in_the_temple": "July 14, 2014.
This is why I built this temple.
In 13 minutes and 37 seconds, the Spirit of the Iron Door will come to us.
Behind you there is the Teapot which spawns the annoying emojis.
They must not enter the Temple while the Spirit is not here!
Take this blaster. Shoot them all.",

	"teapot_is_dead": "We made it! The Spirit is coming! 
My body is taken over! Go talk to It!",

	"the_spirit_message": "РџРёСЂРѕР¶РЅРѕРµ 'РљР°СЂС‚РѕС€РєР°' РІС…РѕРґРёС‚ РІ РґРµСЃСЏС‚РєСѓ СЃР°РјС‹С… РїРѕРїСѓР»СЏСЂРЅС‹С… Рё С€РёСЂРѕРєРѕ СЂР°СЃРїСЂРѕСЃС‚СЂР°РЅРµРЅРЅС‹С… РІ РЅР°С€РёС… С€РёСЂРѕС‚Р°С… РєРѕРЅРґРёС‚РµСЂСЃРєРёС… РёР·РґРµР»РёР№.
РљСЂРѕРјРµ С‚РѕРіРѕ, РїРёСЂРѕР¶РЅРѕРµ 'РљР°СЂС‚РѕС€РєР°' СЃС‡РёС‚Р°РµС‚СЃСЏ Р»РµРіРєРѕРґРѕСЃС‚СѓРїРЅС‹Рј РїСЂРѕРґСѓРєС‚РѕРј РїРёС‚Р°РЅРёСЏ, РєРѕС‚РѕСЂС‹Р№ Р±РµР· РѕСЃРѕР±РѕРіРѕ С‚СЂСѓРґР° РјРѕР¶РЅРѕ РїСЂРёРіРѕС‚РѕРІРёС‚СЊ РІ РґРѕРјР°С€РЅРёС… СѓСЃР»РѕРІРёСЏС….
РџРѕСЌС‚РѕРјСѓ СЃРѕРІСЃРµРј РЅРµСѓРґРёРІРёС‚РµР»СЊРЅРѕ, С‡С‚Рѕ РјРЅРѕРіРёРµ РѕС‚РµС‡РµСЃС‚РІРµРЅРЅС‹Рµ С…РѕР·СЏР№РєРё РјРѕРіСѓС‚ Р·Р°РїСЂРѕСЃС‚Рѕ РїСЂРёРіРѕС‚РѕРІРёС‚СЊ РїРёСЂРѕР¶РЅРѕРµ 'РљР°СЂС‚РѕС€РєР°' СЃР°РјРѕСЃС‚РѕСЏС‚РµР»СЊРЅРѕ Рё РїРѕСЂР°РґРѕРІР°С‚СЊ СЃРІРѕРёС… Р±Р»РёР·РєРёС… РІРєСѓСЃРЅС‹Рј Р»Р°РєРѕРјСЃС‚РІРѕРј."
}

func _physics_process(delta: float) -> void:
	if reading and dialogue_point and (p == 0 or Input.is_action_just_pressed("interact")):
		dialogue(dialogue_point)

func dialogue(checkpoint):
	pages = dialogue_en[checkpoint].split("\n")
	if p < pages.size():
		if p == 0:
			text_field_bg.show()
			Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
		text_field.text = pages[p]
		p += 1
	else:
		text_field_bg.hide()
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		text_field.text = ""
		reading = false
		p = 0
		
