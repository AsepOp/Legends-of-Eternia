extends Node2D

const WORLD_SIZE := Vector2(3600, 2800)
const TILE := 96.0
const PIXEL_UNIT := 3.0
const PROFILE_COUNT := 3
const HEROES := [
	{"name":"RANGER", "role":"THE WAYFINDER", "style":"A swift crossbow hunter who turns a clean dodge into a freezing snare.", "weapon":"Rapid crossbow bolts", "ability":"Combat Roll · dodge and freeze nearby villains", "ultimate":"DEADLY BARRAGE", "ultimate_short":"BARRAGE", "hp":145, "speed":285.0, "damage":23.0, "range":340.0, "fire_rate":0.46, "color":Color("72bd87"), "shot_size":0.9, "passive":"FREE · a nimble all-rounder", "price":0, "icon":"bow"},
	{"name":"CLERIC", "role":"THE DAWNKEEPER", "style":"A devoted healer whose radiant bolts mend the living.", "weapon":"Holy light projectiles", "ability":"Healing Totem · restore health in its aura", "ultimate":"DIVINE SANCTUARY", "ultimate_short":"SANCTUARY", "hp":165, "speed":235.0, "damage":20.0, "range":310.0, "fire_rate":0.62, "color":Color("f2d27a"), "shot_size":1.05, "passive":"FREE · sturdy with a healing gift", "price":0, "icon":"sun"},
	{"name":"PYROMANCER", "role":"THE EMBERLORD", "style":"A wildfire wrapped in a travelling mage's cloak.", "weapon":"Explosive fireballs", "ability":"Wall of Fire · burn a wide path", "ultimate":"INFERNO", "ultimate_short":"INFERNO", "hp":120, "speed":250.0, "damage":31.0, "range":320.0, "fire_rate":0.78, "color":Color("f0a344"), "shot_size":1.3, "passive":"PAID · fireballs burst on impact", "price":80, "icon":"flame"},
	{"name":"ROGUE", "role":"THE VEIL", "style":"A phantom duelist, gone before the daggers land.", "weapon":"Piercing shadow daggers", "ability":"Smoke Bomb · vanish and drop enemy aggro", "ultimate":"PHANTOM EXECUTION", "ultimate_short":"EXECUTE", "hp":112, "speed":325.0, "damage":24.0, "range":290.0, "fire_rate":0.42, "color":Color("ad8de0"), "shot_size":0.88, "passive":"PAID · swift, precise, elusive", "price":180, "icon":"dagger"},
	{"name":"GEOMANCER", "role":"THE STONEWARD", "style":"An ancient earth shaper who makes cover from the ground.", "weapon":"Heavy stone boulders", "ability":"Stone Pillars · raise destructible magic cover", "ultimate":"CATACLYSM", "ultimate_short":"CATACLYSM", "hp":190, "speed":195.0, "damage":35.0, "range":300.0, "fire_rate":0.92, "color":Color("b5a07c"), "shot_size":1.55, "passive":"PAID · sturdy with crushing shots", "price":350, "icon":"stone"},
	{"name":"NECROMANCER", "role":"THE SOULWEAVER", "style":"A keeper of the restless dead, sustained by every foe.", "weapon":"Life-draining soul bolts", "ability":"Raise the Fallen · summon your stored souls", "ultimate":"ARMY OF THE DEAD", "ultimate_short":"DEAD ARMY", "hp":132, "speed":225.0, "damage":25.0, "range":355.0, "fire_rate":0.72, "color":Color("73c7ae"), "shot_size":1.05, "passive":"PAID · soul bolts steal life", "price":600, "icon":"skull"},
	{"name":"ARCHMAGE", "role":"THE STARCALLER", "style":"A master of the arcane: meteor, blink, and a ward that returns fire.", "weapon":"Arcane star bolts", "ability":"Meteor · call a screen-clearing starfall", "secondary":"Blink · teleport through danger", "ultimate":"ARCANE SINGULARITY", "ultimate_short":"SINGULARITY", "hp":118, "speed":260.0, "damage":29.0, "range":390.0, "fire_rate":0.68, "color":Color("68b9ee"), "shot_size":1.1, "passive":"PAID · reflect one projectile every 10 seconds", "price":1000, "icon":"star"}
]
const ITEM_DEFINITIONS := [
	{"name":"Briarfang", "slot":"Weapon", "rarity":"Common", "description":"A keen little blade, worn smooth by the road.", "damage":4.0, "color":Color("c6c4b7")},
	{"name":"Ashwood Longbow", "slot":"Weapon", "rarity":"Rare", "description":"Its flexible limbs hum with stored force.", "damage":9.0, "color":Color("71b9a0")},
	{"name":"Grovekeeper's Mantle", "slot":"Armor", "rarity":"Rare", "description":"Leafsteel scales protect without weighing you down.", "defense":3.0, "health":18.0, "color":Color("71b9a0")},
	{"name":"Wayfarer's Boots", "slot":"Boots", "rarity":"Common", "description":"Soft soles made for leaving no trail.", "speed":24.0, "color":Color("c6c4b7")},
	{"name":"Moonstone Ring", "slot":"Ring", "rarity":"Epic", "description":"A cool blue spark answers your heartbeat.", "critical":0.12, "color":Color("aa82d4")},
	{"name":"Sunthread Charm", "slot":"Accessory", "rarity":"Epic", "description":"The last warmth of dawn clings to its thread.", "cooldown":0.08, "health":12.0, "color":Color("aa82d4")},
	{"name":"Elderwood Aegis", "slot":"Armor", "rarity":"Legendary", "description":"A barkbound relic from the first forest king.", "defense":7.0, "health":40.0, "color":Color("e3b95f")},
	{"name":"Starfall Edge", "slot":"Weapon", "rarity":"Mythic", "description":"A fallen star's light lives in this blade.", "damage":18.0, "critical":0.08, "color":Color("ef8276")}
]
const CHALLENGE_REWARDS := [
	{"title":"MYTHIC ASCENSION", "description":"Replace your weapon with a homing black hole staff for this run.", "kind":"ascension", "color":Color("aa7bea")},
	{"title":"COLOSSUS RAGE", "description":"Unlock a rage meter. Fill it with kills, then brawl as an invulnerable giant.", "kind":"avatar", "color":Color("e48062")},
	{"title":"PERMANENT SKILL RUNE", "description":"Earn a rune shard to unlock a lasting skill-tree node at the title screen.", "kind":"rune", "color":Color("7bd9d0")},
	{"title":"PREMIUM COIN CACHE", "description":"Claim 500 permanent coins for heroes and weapon blueprints.", "kind":"currency", "color":Color("f1ce78")}
]
const CHEST_REWARDS := [
	{"title":"ARCANE FAMILIAR", "description":"A loyal wisp orbits you and fires homing shots at nearby villains.", "kind":"familiar", "color":Color("92dcff")},
	{"title":"FROST INFUSION", "description":"Hits apply stacking slow. Enough frost locks enemies in place.", "kind":"frost", "color":Color("9ee8f1")},
	{"title":"EARTHSHAPER RELIC", "description":"Any hero can dodge. Each dodge leaves a destructible stone barricade.", "kind":"earthshaper", "color":Color("c4a77c")},
	{"title":"GLASS CANNON PACT", "description":"Double damage and projectile speed, but half maximum health.", "kind":"glass_cannon", "color":Color("ef8f90")}
]
const WEAPON_BLUEPRINTS := [
	{"id":"crossbow", "name":"STANDARD CROSSBOW", "tier":1, "blueprint_cost":0, "shop_cost":18, "damage":1.0, "speed":760.0, "fire_rate":1.0, "color":Color("d9c28a"), "description":"Single straight bolts. Reliable, direct, and built for precise aim."},
	{"id":"scatter_wand", "name":"SCATTER-WAND", "tier":2, "blueprint_cost":18, "shop_cost":34, "damage":0.55, "speed":610.0, "fire_rate":1.12, "color":Color("83c7ff"), "description":"Fires five magic pellets in a broad spread. Devastating up close."},
	{"id":"piercing_ballista", "name":"PIERCING BALLISTA", "tier":2, "blueprint_cost":75, "shop_cost":42, "damage":1.45, "speed":650.0, "fire_rate":0.72, "color":Color("d5c9ad"), "description":"Heavy bolts pass through a line of foes. Lead enemies into a row."},
	{"id":"seeker_swarm", "name":"SEEKER SWARM", "tier":3, "blueprint_cost":110, "shop_cost":58, "damage":0.82, "speed":350.0, "fire_rate":1.22, "color":Color("9be6d1"), "description":"Slow wisps bend toward nearby enemies and correct their course."},
	{"id":"glaive_rebound", "name":"GLAIVE OF REBOUND", "tier":3, "blueprint_cost":135, "shop_cost":67, "damage":0.9, "speed":520.0, "fire_rate":0.88, "color":Color("d8a8ff"), "description":"A returning glaive ricochets between up to three different foes."},
	{"id":"alchemist_mortar", "name":"ALCHEMIST'S MORTAR", "tier":4, "blueprint_cost":175, "shop_cost":82, "damage":0.78, "speed":440.0, "fire_rate":0.82, "color":Color("b6df80"), "description":"Lobbed shots ignore cover and leave damaging pools of acid."},
	{"id":"storm_javelin", "name":"STORM-JAVELIN", "tier":4, "blueprint_cost":210, "shop_cost":94, "damage":1.0, "speed":690.0, "fire_rate":0.78, "color":Color("8ed8ff"), "description":"On impact, lightning chains to nearby enemies for heavy damage."},
	{"id":"void_singularity", "name":"VOID SINGULARITY", "tier":5, "blueprint_cost":275, "shop_cost":125, "damage":1.25, "speed":310.0, "fire_rate":0.52, "color":Color("b38bdf"), "description":"A black hole drags enemies inward, weakens them, then erupts."},
	{"id":"prismatic_laser", "name":"PRISMATIC LASER", "tier":5, "blueprint_cost":340, "shop_cost":145, "damage":0.78, "speed":0.0, "fire_rate":0.6, "color":Color("ffb7ea"), "description":"An instant beam strikes a foe, then refracts toward three others."}
]
const COLORS := {
	"ink": Color("0a0d15"), "panel": Color("151721"), "gold": Color("d9b76b"),
	"cream": Color("eee7d8"), "muted": Color("9ca5ad"), "green": Color("35483b"),
	"deep": Color("1d3029"), "light": Color("53694d"), "water": Color("203c45")
}

var mode := "title"
var active_profile := 0
var profile_cursor := 0
var show_delete_profile_confirm := false
var profile_notice := ""
@export var main_menu_background: Texture2D
@export var mode_selection_background: Texture2D
@onready var character_selection_video: VideoStreamPlayer = $CharacterSelectionVideo
@onready var menu_music_player: AudioStreamPlayer = $MenuMusic
@onready var battle_music_player: AudioStreamPlayer = $BattleMusic
var sfx_players: Array[AudioStreamPlayer] = []
var sound_bank: Dictionary = {}
var sfx_player_cursor := 0
var game_mode := "arcade"
var auto_shoot := true
var settings_return_mode := "title"
var manual_fire_pressed := false
var manual_aim_direction := Vector2.DOWN
var manual_touch_id := -1
var attack_stick_touch := false
var campaign_stage := 1
var campaign_kills := 0
var campaign_target := 10
var campaign_boss_defeated := false
var survival_wave := 1
var survival_time := 0.0
var wave_remaining_spawns := 0
var wave_elite_pending := false
var bosses_defeated := 0
var elites_defeated := 0
var boss_active := false
var stage_notice := ""
var notice_timer := 0.0
var hero_position := Vector2(1800, 1400)
var camera_position := Vector2(1800, 1400)
var obstacles: Array[Dictionary] = []
var decorations: Array[Dictionary] = []
var time := 0.0
var music_volume := 0.65
var effects_volume := 0.8
var hero_index := 0
var banked_coins := 0
var unlocked_weapon_blueprints: Array[String] = ["crossbow"]
var starting_weapon_id := "crossbow"
var temporary_weapon_id := ""
var weapon_selection := 0
var merchant_present := false
var merchant_position := Vector2.ZERO
var merchant_stock: Array[String] = []
var merchant_purchased := false
var acid_pools: Array[Dictionary] = []
var boss_hazards: Array[Dictionary] = []
var boss_warning_timer := 0.0
var boss_warning_text := ""
var ultimate_flash_timer := 0.0
var ultimate_flash_color := Color("b6b3e9")
var unlocked_heroes: Array[int] = [0, 1]
var show_insufficient_coins := false
var player_hp := 115.0
var level := 1
var gold := 0
var kills := 0
var score := 0
var high_score := 0
var arcade_high_score := 0
var survival_high_score := 0
var enemies: Array[Dictionary] = []
var attacks: Array[Dictionary] = []
var facing := Vector2.DOWN
var attack_cooldown := 0.0
var fire_speed_bonus := 0.0
var shoot_range_bonus := 0.0
var bullet_size_bonus := 0.0
var fragment_rank := 0
var projectiles: Array[Dictionary] = []
var enemy_shots: Array[Dictionary] = []
var next_enemy_id := 1
var elapsed := 0.0
var invulnerability := 0.0
var xp := 0.0
var xp_to_next := 30.0
var xp_orbs: Array[Dictionary] = []
var owned_run_powers: Dictionary = {}
var attack_bonus := 0.0
var speed_bonus := 0.0
var max_hp_bonus := 0.0
var defense_bonus := 0.0
var crit_chance := 0.0
var cooldown_bonus := 0.0
var spawn_timer := 0.0
var inventory: Array[Dictionary] = []
var loot_drops: Array[Dictionary] = []
var coin_drops: Array[Dictionary] = []
var equipped := {"Weapon": -1, "Armor": -1, "Boots": -1, "Ring": -1, "Accessory": -1}
var inventory_selection := 0
var inventory_scroll := 0
var touch_move_id := -1
var touch_move := Vector2.ZERO
var touch_move_origin := Vector2.ZERO
var attack_touch_origin := Vector2.ZERO
var back_swipe_id := -1
var back_swipe_direction := 0.0
var back_swipe_origin := Vector2.ZERO
var mouse_position := Vector2(-1000, -1000)
var ability_cooldown := 0.0
var secondary_cooldown := 0.0
var relic_dodge_cooldown := 0.0
var damage_flash_timer := 0.0
var camera_shake_timer := 0.0
var camera_shake_offset := Vector2.ZERO
var invisible_timer := 0.0
var reflect_cooldown := 0.0
var necro_souls := 0
var minions: Array[Dictionary] = []
var healing_totem: Dictionary = {}
var fire_wall: Dictionary = {}
var stone_pillars: Array[Dictionary] = []
var minion_attack_timer := 0.0
var tutorial_remaining := 0.0
var tutorial_open := false
var chest_position := Vector2.ZERO
var miniboss_position := Vector2.ZERO
var chest_present := false
var miniboss_present := false
var chest_opened := false
var chest_ready := false
var guardian_started := false
var guardian_defeated := false
var guardian_enemy_id := -1
var miniboss_started := false
var miniboss_defeated := false
var miniboss_reward_claimed := false
var miniboss_active := false
var miniboss_enemy_id := -1
var chest_choices: Array[Dictionary] = []
var challenge_choices: Array[Dictionary] = []
var selected_special_reward := -1
var familiar_active := false
var familiar_cooldown := 0.0
var frost_infusion := false
var earthshaper_relic := false
var glass_cannon := false
var weapon_ascended := false
var avatar_unlocked := false
var avatar_charge := 0.0
var avatar_timer := 0.0
var avatar_attack_cooldown := 0.0
var ultimate_unlocks := 0
var ultimate_rank := 0
var ultimate_charge := 0.0
var selected_ultimate := 0
var chrono_timer := 0.0
var overload_timer := 0.0
var phantom_wall: Dictionary = {}
var permanent_runes := 0
var permanent_nodes: Array[int] = [0, 0, 0]

func _ready() -> void:
	get_window().title = "LEGENDS OF ETERNIA"
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if menu_music_player.stream is AudioStreamMP3:
		(menu_music_player.stream as AudioStreamMP3).loop = true
	if battle_music_player.stream is AudioStreamMP3:
		(battle_music_player.stream as AudioStreamMP3).loop = true
	menu_music_player.volume_db = linear_to_db(music_volume)
	battle_music_player.volume_db = linear_to_db(music_volume)
	build_sound_bank()
	for voice_index in range(12):
		var voice := AudioStreamPlayer.new()
		voice.name = "SoundEffectVoice%d" % voice_index
		voice.volume_db = linear_to_db(effects_volume)
		add_child(voice)
		sfx_players.append(voice)
	_resize_character_video()
	get_viewport().size_changed.connect(_resize_character_video)
	character_selection_video.finished.connect(_loop_character_video)
	character_selection_video.visible = false
	load_active_profile()
	migrate_legacy_profile()
	load_high_score()
	load_progression()
	load_settings()
	generate_forest()
	for i in range(5):
		enemies.append({"position": Vector2(1740 + (i % 3) * 62, 1240 + floori(float(i) / 3.0) * 68), "hp": 52.0, "max_hp": 52.0, "speed": 75.0, "attack": 7.0, "cooldown": 0.0, "phase": i * 1.7, "type": "SLIME"})
	queue_redraw()

func _exit_tree() -> void:
	if menu_music_player != null:
		menu_music_player.stop()
		menu_music_player.stream = null
	if battle_music_player != null:
		battle_music_player.stop()
		battle_music_player.stream = null
	for voice in sfx_players:
		voice.stop()
		voice.stream = null
	sound_bank.clear()

func build_sound_bank() -> void:
	for hero_id in range(HEROES.size()):
		var shot_frequency := 520.0 + float(hero_id) * 92.0
		var skill_frequency := 250.0 + float(hero_id) * 105.0
		sound_bank["shot_%d" % hero_id] = make_tone(shot_frequency, shot_frequency * 0.58, 0.105, 0.18, hero_id % 4)
		sound_bank["skill_%d" % hero_id] = make_tone(skill_frequency, skill_frequency * 1.75, 0.34, 0.26, (hero_id + 1) % 4)
		sound_bank["ultimate_%d" % hero_id] = make_tone(skill_frequency * 0.72, skill_frequency * 2.2, 0.72, 0.34, (hero_id + 2) % 4)
	sound_bank["boss_windup"] = make_tone(150.0, 72.0, 0.62, 0.28, 3)
	sound_bank["boss_explosion"] = make_tone(118.0, 42.0, 0.48, 0.38, 3)
	sound_bank["boss_toxic"] = make_tone(240.0, 92.0, 0.55, 0.27, 2)
	sound_bank["hostile_shot"] = make_tone(390.0, 170.0, 0.18, 0.16, 3)
	sound_bank["blink"] = make_tone(780.0, 310.0, 0.22, 0.22, 0)
	sound_bank["dodge"] = make_tone(640.0, 290.0, 0.2, 0.2, 3)

func make_tone(start_frequency: float, end_frequency: float, duration: float, amplitude: float, waveform: int) -> AudioStreamWAV:
	const SAMPLE_RATE := 22050
	var sample_count := maxi(1, int(SAMPLE_RATE * duration))
	var pcm := PackedByteArray()
	pcm.resize(sample_count * 2)
	var phase := 0.0
	var rng := RandomNumberGenerator.new()
	rng.seed = int(start_frequency * 13.0 + end_frequency)
	for sample_index in range(sample_count):
		var progress := float(sample_index) / float(sample_count)
		var frequency := lerpf(start_frequency, end_frequency, progress)
		phase += TAU * frequency / float(SAMPLE_RATE)
		var sample := sin(phase)
		if waveform == 1: sample = sin(phase) * 0.72 + sin(phase * 2.01) * 0.28
		elif waveform == 2: sample = sin(phase) * 0.52 + rng.randf_range(-1.0, 1.0) * 0.48
		elif waveform == 3: sample = sin(phase) * 0.3 + rng.randf_range(-1.0, 1.0) * 0.7
		var envelope := pow(1.0 - progress, 1.8) * minf(1.0, progress * 35.0)
		pcm.encode_s16(sample_index * 2, int(clampf(sample * envelope * amplitude, -1.0, 1.0) * 32767.0))
	var sound := AudioStreamWAV.new()
	sound.format = AudioStreamWAV.FORMAT_16_BITS
	sound.mix_rate = SAMPLE_RATE
	sound.stereo = false
	sound.data = pcm
	return sound

func play_game_sound(sound_name: String, pitch: float = 1.0) -> void:
	if not sound_bank.has(sound_name) or sfx_players.is_empty(): return
	var voice := sfx_players[sfx_player_cursor]
	sfx_player_cursor = (sfx_player_cursor + 1) % sfx_players.size()
	if voice.playing: voice.stop()
	voice.stream = sound_bank[sound_name]
	voice.pitch_scale = pitch
	voice.volume_db = linear_to_db(effects_volume)
	voice.play()

func _resize_character_video() -> void:
	if is_node_ready():
		character_selection_video.position = Vector2.ZERO
		character_selection_video.size = get_viewport_rect().size

func _loop_character_video() -> void:
	if mode == "hero_select":
		character_selection_video.play()

func generate_forest() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 381917
	for i in range(42):
		var p := Vector2(rng.randf_range(100, WORLD_SIZE.x - 100), rng.randf_range(100, WORLD_SIZE.y - 100))
		if p.distance_to(Vector2(1800, 1400)) < 240: continue
		var radius := rng.randf_range(24, 42)
		obstacles.append({"position": p, "radius": radius})
		decorations.append({"position": p + Vector2(0, -radius * 0.35), "radius": radius, "kind": "tree", "tone": rng.randi_range(0, 2)})
	for i in range(100):
		var p := Vector2(rng.randf_range(80, WORLD_SIZE.x - 80), rng.randf_range(80, WORLD_SIZE.y - 80))
		decorations.append({"position": p, "kind": ["flower", "stone", "fern"][rng.randi_range(0, 2)], "tone": rng.randi_range(0, 3)})
	for i in range(26):
		var grave_position := Vector2(rng.randf_range(110, WORLD_SIZE.x - 110), rng.randf_range(110, WORLD_SIZE.y - 110))
		if grave_position.distance_to(Vector2(1800, 1400)) < 280.0: continue
		decorations.append({"position":grave_position, "kind":"grave", "tone":rng.randi_range(0, 3), "radius":rng.randf_range(17.0, 24.0)})
		obstacles.append({"position":grave_position, "radius":15.0})
	for i in range(10):
		var ruin_position := Vector2(rng.randf_range(130, WORLD_SIZE.x - 130), rng.randf_range(130, WORLD_SIZE.y - 130))
		if ruin_position.distance_to(Vector2(1800, 1400)) < 330.0: continue
		decorations.append({"position":ruin_position, "kind":"ruin", "tone":rng.randi_range(0, 2), "radius":rng.randf_range(22.0, 34.0)})
		obstacles.append({"position":ruin_position, "radius":27.0})
	for i in range(18):
		var lantern_position := Vector2(rng.randf_range(90, WORLD_SIZE.x - 90), rng.randf_range(90, WORLD_SIZE.y - 90))
		decorations.append({"position":lantern_position, "kind":"lantern", "tone":rng.randi_range(0, 2)})
	# A moonlit pond and weathered shrine anchor the haunted forest clearing.
	decorations.append({"position": Vector2(2380, 1080), "kind": "pond", "radius": 190.0})
	decorations.append({"position": Vector2(1630, 1200), "kind": "shrine", "radius": 38.0})
	obstacles.append({"position": Vector2(2380, 1080), "radius": 115.0})

func _process(delta: float) -> void:
	time += delta
	_sync_menu_music()
	boss_warning_timer = maxf(0.0, boss_warning_timer - delta)
	ultimate_flash_timer = maxf(0.0, ultimate_flash_timer - delta)
	damage_flash_timer = maxf(0.0, damage_flash_timer - delta)
	camera_shake_timer = maxf(0.0, camera_shake_timer - delta)
	camera_shake_offset = camera_shake_offset.lerp(Vector2.ZERO, minf(1.0, delta * 15.0))
	if camera_shake_timer <= 0.0: camera_shake_offset = Vector2.ZERO
	var show_character_video := mode == "hero_select"
	if character_selection_video.visible != show_character_video:
		character_selection_video.visible = show_character_video
		if show_character_video:
			character_selection_video.play()
		else:
			character_selection_video.stop()
	if mode == "playing":
		if tutorial_open:
			queue_redraw()
			return
		tutorial_remaining = maxf(0.0, tutorial_remaining - delta)
		var preparing := tutorial_remaining > 0.0
		if not preparing: elapsed += delta
		if game_mode == "survival" and not preparing: survival_time += delta
		if notice_timer > 0.0: notice_timer -= delta
		attack_cooldown = maxf(0.0, attack_cooldown - delta)
		invulnerability = maxf(0.0, invulnerability - delta)
		ability_cooldown = maxf(0.0, ability_cooldown - delta)
		relic_dodge_cooldown = maxf(0.0, relic_dodge_cooldown - delta)
		secondary_cooldown = maxf(0.0, secondary_cooldown - delta)
		invisible_timer = maxf(0.0, invisible_timer - delta)
		reflect_cooldown = maxf(0.0, reflect_cooldown - delta)
		familiar_cooldown = maxf(0.0, familiar_cooldown - delta)
		chrono_timer = maxf(0.0, chrono_timer - delta)
		overload_timer = maxf(0.0, overload_timer - delta)
		avatar_timer = maxf(0.0, avatar_timer - delta)
		avatar_attack_cooldown = maxf(0.0, avatar_attack_cooldown - delta)
		var input := Vector2.ZERO
		if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): input.x -= 1
		if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): input.x += 1
		if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP): input.y -= 1
		if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN): input.y += 1
		input = (input + touch_move).limit_length(1.0)
		if input.length_squared() > 0.0: facing = input
		var speed_multiplier := 1.28 if avatar_timer > 0.0 else 1.0
		var next := hero_position + input * (float(HEROES[hero_index].speed) + speed_bonus + gear_bonus("speed") + float(permanent_nodes[2]) * 5.0) * speed_multiplier * delta
		var margin := Vector2(42, 42)
		next.x = clampf(next.x, margin.x, WORLD_SIZE.x - margin.x)
		next.y = clampf(next.y, margin.y, WORLD_SIZE.y - margin.y)
		for obstacle in obstacles:
			var away: Vector2 = next - obstacle.position
			var limit: float = obstacle.radius + 16.0
			if away.length() < limit:
				if away.length() < 0.001: away = Vector2.RIGHT
				next = obstacle.position + away.normalized() * limit
		for pillar in stone_pillars:
			var pillar_away: Vector2 = next - pillar.position
			if pillar_away.length() < 32.0:
				if pillar_away.length() < 0.001: pillar_away = Vector2.RIGHT
				next = pillar.position + pillar_away.normalized() * 32.0
		hero_position = next
		if not preparing:
			update_enemies(delta)
			update_projectiles(delta)
			update_enemy_shots(delta)
			update_attacks(delta)
			update_hero_abilities(delta)
			update_ultimate_effects(delta)
			update_familiar(delta)
			update_xp_orbs(delta)
			update_loot(delta)
			update_coin_drops(delta)
			update_boss_hazards(delta)
		if player_hp <= 0.0 and mode == "game_over": record_high_score()
		if not preparing: spawn_timer -= delta
		if not preparing and mode == "playing" and game_mode == "survival":
			if wave_remaining_spawns > 0 and spawn_timer <= 0.0 and enemies.size() < enemy_limit():
				var make_elite := wave_elite_pending and wave_remaining_spawns == 1
				spawn_enemy(Vector2.ZERO, make_elite)
				if make_elite: wave_elite_pending = false
				wave_remaining_spawns -= 1
				spawn_timer = spawn_interval()
			elif wave_remaining_spawns == 0 and enemies.is_empty() and enemy_shots.is_empty() and not boss_active:
				advance_survival_wave()
		elif not preparing and mode == "playing":
			if spawn_timer <= 0.0 and enemies.size() < enemy_limit() and campaign_kills < campaign_target:
				spawn_enemy()
				spawn_timer = spawn_interval()
		if avatar_timer > 0.0:
			if avatar_attack_cooldown <= 0.0: avatar_melee_attack()
		elif not preparing and attack_cooldown <= 0.0:
			if auto_shoot and manual_touch_id < 0: auto_fire()
			elif manual_fire_pressed or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): manual_fire()
		minion_attack_timer = maxf(0.0, minion_attack_timer - delta)
		if not preparing and minion_attack_timer <= 0.0 and not minions.is_empty(): update_minions()
		camera_position = camera_position.lerp(hero_position, minf(1.0, delta * 6.0))
	queue_redraw()

func _sync_menu_music() -> void:
	if menu_music_player == null or battle_music_player == null: return
	var menu_open := mode in ["title", "mode_select", "hero_select", "weapon_armory", "skill_tree", "profiles"] or (mode == "settings" and settings_return_mode != "paused")
	var battle_open := mode in ["playing", "inventory", "challenge_reward", "chest_reward", "merchant"]
	if menu_open and not menu_music_player.playing:
		menu_music_player.play()
	elif not menu_open and menu_music_player.playing:
		menu_music_player.stop()
	if battle_open and not battle_music_player.playing:
		battle_music_player.play()
	elif not battle_open and battle_music_player.playing:
		battle_music_player.stop()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var viewport_size := get_viewport_rect().size
		if mobile_ui() and event.pressed and back_swipe_id < 0 and (event.position.x <= 28.0 * touch_scale(viewport_size) or event.position.x >= viewport_size.x - 28.0 * touch_scale(viewport_size)):
			back_swipe_id = event.index
			back_swipe_origin = event.position
			back_swipe_direction = 1.0 if event.position.x <= viewport_size.x * 0.5 else -1.0
		if not event.pressed and event.index == back_swipe_id:
			back_swipe_id = -1
			back_swipe_direction = 0.0
		if not event.pressed and event.index == manual_touch_id:
			manual_touch_id = -1
			manual_fire_pressed = false
		if mode == "playing":
			if tutorial_open:
				if event.pressed and (tutorial_close_rect(viewport_size).has_point(event.position) or tutorial_button_rect(viewport_size).has_point(event.position)):
					tutorial_open = false
				get_viewport().set_input_as_handled()
				queue_redraw()
				return
			if event.pressed and viewport_size.x >= 760.0 and ultimate_widget_rect().has_point(event.position):
				cycle_selected_ultimate()
				get_viewport().set_input_as_handled()
				queue_redraw()
				return
			if event.pressed and tutorial_button_rect(viewport_size).has_point(event.position):
				tutorial_open = true
				get_viewport().set_input_as_handled()
				queue_redraw()
				return
			if event.pressed:
				if event.position.distance_to(touch_hud_center(1, viewport_size)) < 35.0 * touch_scale(viewport_size):
					stop_manual_fire()
					mode = "paused"
				elif event.position.distance_to(touch_hud_center(2, viewport_size)) < 35.0 * touch_scale(viewport_size):
					activate_hero_ability()
				elif hero_index == 6 and event.position.distance_to(touch_hud_center(3, viewport_size)) < 35.0 * touch_scale(viewport_size):
					activate_secondary_ability()
				elif has_relic_dodge() and event.position.distance_to(touch_hud_center(relic_dodge_touch_index(), viewport_size)) < 35.0 * touch_scale(viewport_size):
					activate_relic_dodge()
				elif ultimate_unlocks > 0 and handle_ultimate_touch(event.position, viewport_size):
					pass
				elif avatar_unlocked and event.position.distance_to(touch_hud_center(avatar_touch_index(), viewport_size)) < 35.0 * touch_scale(viewport_size):
					activate_avatar()
				elif challenge_interaction_available() and event.position.distance_to(touch_hud_center(interact_touch_index(), viewport_size)) < 35.0 * touch_scale(viewport_size):
					interact_with_challenge()
				elif event.position.x > viewport_size.x * 0.52 and event.position.y > viewport_size.y * 0.45 and manual_touch_id == -1:
					manual_touch_id = event.index
					attack_stick_touch = true
					attack_touch_origin = event.position
					manual_fire_pressed = true
					manual_aim_direction = facing.normalized()
				elif event.position.x < viewport_size.x * 0.48 and event.position.y > viewport_size.y * 0.42 and touch_move_id == -1:
					touch_move_id = event.index
					touch_move_origin = event.position
					touch_move = Vector2.ZERO
				elif not auto_shoot and manual_touch_id == -1:
					manual_touch_id = event.index
					attack_stick_touch = false
					manual_fire_pressed = true
					manual_aim_direction = (event.position - viewport_size * 0.5).normalized()
				else:
					pass
			else:
				if event.index == touch_move_id:
					touch_move_id = -1
					touch_move = Vector2.ZERO
				if event.index == manual_touch_id:
					manual_touch_id = -1
					attack_stick_touch = false
					manual_fire_pressed = false
			get_viewport().set_input_as_handled()
			queue_redraw()
		elif event.pressed and mode == "inventory" and viewport_size.x < 760.0 and inventory_close_rect(viewport_size).has_point(event.position):
			mode = "playing"
			get_viewport().set_input_as_handled()
			queue_redraw()
			return
		elif event.pressed:
			var mouse_event := InputEventMouseButton.new()
			mouse_event.position = event.position
			mouse_event.button_index = MOUSE_BUTTON_LEFT
			mouse_event.pressed = true
			_input(mouse_event)
		get_viewport().set_input_as_handled()
		return
	if event is InputEventScreenDrag:
		if event.index == back_swipe_id:
			var back_delta: Vector2 = event.position - back_swipe_origin
			if back_delta.x * back_swipe_direction >= 96.0 * touch_scale(get_viewport_rect().size) and absf(back_delta.y) < 72.0 * touch_scale(get_viewport_rect().size):
				back_swipe_id = -1
				back_swipe_direction = 0.0
				touch_move_id = -1
				touch_move = Vector2.ZERO
				stop_manual_fire()
				handle_mobile_back()
				get_viewport().set_input_as_handled()
				return
		if event.index == touch_move_id:
			var vector: Vector2 = event.position - touch_move_origin
			touch_move = vector.limit_length(joystick_radius(get_viewport_rect().size)) / joystick_radius(get_viewport_rect().size)
			get_viewport().set_input_as_handled()
			queue_redraw()
			return
		if event.index == manual_touch_id:
			var aim_center: Vector2 = attack_stick_center(get_viewport_rect().size) if attack_stick_touch else get_viewport_rect().size * 0.5
			var aim_vector: Vector2 = event.position - aim_center
			if aim_vector.length_squared() > 64.0: manual_aim_direction = aim_vector.normalized()
			get_viewport().set_input_as_handled()
			return
	if event is InputEventMouseMotion:
		mouse_position = event.position
		if mode == "mode_select":
			var hover_index := hovered_mode_index(get_viewport_rect().size)
			DisplayServer.cursor_set_shape(DisplayServer.CURSOR_POINTING_HAND if hover_index >= 0 else DisplayServer.CURSOR_ARROW)
			queue_redraw()
		elif mode == "playing" and not auto_shoot:
			manual_aim_direction = (camera_position + event.position - get_viewport_rect().size * 0.5 - hero_position).normalized()
	if event is InputEventKey and event.pressed and not event.echo:
		if mobile_ui() and event.keycode == KEY_ESCAPE:
			handle_mobile_back()
			get_viewport().set_input_as_handled()
			return
		if mode == "playing" and event.keycode == KEY_F1:
			tutorial_open = not tutorial_open
			queue_redraw()
			return
		if mode == "playing" and tutorial_open:
			if event.keycode == KEY_ESCAPE or event.keycode == KEY_ENTER or event.keycode == KEY_SPACE: tutorial_open = false
			queue_redraw()
			return
		if mode == "skill_tree":
			if event.keycode == KEY_ESCAPE: mode = "title"
			elif event.keycode in [KEY_1, KEY_2, KEY_3]: purchase_rune_node(event.keycode - KEY_1)
			queue_redraw()
			return
		if mode == "weapon_armory":
			if event.keycode == KEY_ESCAPE: mode = "title"
			elif event.keycode in [KEY_LEFT, KEY_UP]: weapon_selection = posmod(weapon_selection - 1, WEAPON_BLUEPRINTS.size())
			elif event.keycode in [KEY_RIGHT, KEY_DOWN]: weapon_selection = posmod(weapon_selection + 1, WEAPON_BLUEPRINTS.size())
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE: unlock_or_equip_blueprint(weapon_selection)
			queue_redraw()
			return
		if mode == "merchant":
			if event.keycode == KEY_ESCAPE or event.keycode == KEY_F: mode = "playing"
			elif event.keycode in [KEY_LEFT, KEY_UP]: weapon_selection = posmod(weapon_selection - 1, maxi(merchant_stock.size(), 1))
			elif event.keycode in [KEY_RIGHT, KEY_DOWN]: weapon_selection = posmod(weapon_selection + 1, maxi(merchant_stock.size(), 1))
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE: buy_merchant_weapon(weapon_selection)
			queue_redraw()
			return
		if mode == "profiles":
			if show_delete_profile_confirm:
				if event.keycode == KEY_ENTER: delete_active_profile_progress()
				elif event.keycode == KEY_ESCAPE: show_delete_profile_confirm = false
			else:
				if event.keycode == KEY_ESCAPE: mode = "settings"
				elif event.keycode == KEY_LEFT or event.keycode == KEY_A: profile_cursor = posmod(profile_cursor - 1, PROFILE_COUNT)
				elif event.keycode == KEY_RIGHT or event.keycode == KEY_D: profile_cursor = posmod(profile_cursor + 1, PROFILE_COUNT)
				elif event.keycode == KEY_ENTER: activate_profile(profile_cursor)
				elif event.keycode == KEY_DELETE: show_delete_profile_confirm = true
			queue_redraw()
			return
		if mode == "challenge_reward" or mode == "chest_reward":
			if event.keycode in [KEY_1, KEY_2, KEY_3, KEY_4]: choose_special_reward(event.keycode - KEY_1)
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE: confirm_special_reward()
			elif event.keycode == KEY_LEFT or event.keycode == KEY_UP: move_special_selection(-1)
			elif event.keycode == KEY_RIGHT or event.keycode == KEY_DOWN: move_special_selection(1)
			queue_redraw()
			return
		if mode == "hero_select" and show_insufficient_coins:
			show_insufficient_coins = false
			queue_redraw()
			return
		if mode == "mode_select":
			if event.keycode == KEY_LEFT or event.keycode == KEY_A: game_mode = "arcade"
			elif event.keycode == KEY_RIGHT or event.keycode == KEY_D: game_mode = "survival"
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE: mode = "hero_select"
			elif event.keycode == KEY_ESCAPE: mode = "title"
			queue_redraw()
			return
		if mode == "settings":
			if event.keycode == KEY_ESCAPE: mode = settings_return_mode
			elif (event.keycode == KEY_ENTER or event.keycode == KEY_SPACE) and settings_return_mode != "paused": profile_cursor = active_profile; profile_notice = ""; mode = "profiles"
			queue_redraw()
			return
		if mode == "hero_select":
			if event.keycode == KEY_LEFT or event.keycode == KEY_A: hero_index = posmod(hero_index - 1, HEROES.size())
			elif event.keycode == KEY_RIGHT or event.keycode == KEY_D: hero_index = posmod(hero_index + 1, HEROES.size())
			elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE: select_or_buy_hero()
			elif event.keycode == KEY_ESCAPE: mode = "mode_select"
			queue_redraw()
			return
		if mode == "inventory":
			if event.keycode == KEY_ESCAPE or event.keycode == KEY_I: mode = "playing"
			elif event.keycode == KEY_UP: inventory_selection = posmod(inventory_selection - 1, maxi(inventory.size(), 1))
			elif event.keycode == KEY_DOWN: inventory_selection = posmod(inventory_selection + 1, maxi(inventory.size(), 1))
			elif event.keycode == KEY_ENTER and inventory.size() > 0: equip_item(inventory_selection)
			var visible_count := inventory_visible_count(get_viewport_rect().size)
			inventory_scroll = clampi(inventory_scroll, 0, maxi(0, inventory.size() - visible_count))
			if inventory_selection < inventory_scroll: inventory_scroll = inventory_selection
			if inventory_selection >= inventory_scroll + visible_count: inventory_scroll = inventory_selection - visible_count + 1
			queue_redraw()
			return
		if mode == "playing" and event.keycode == KEY_I:
			stop_manual_fire()
			mode = "inventory"
			queue_redraw()
		if mode == "playing" and event.keycode == KEY_Q:
			activate_hero_ability()
			queue_redraw()
		if mode == "playing" and event.keycode == KEY_SHIFT and has_relic_dodge():
			activate_relic_dodge()
			queue_redraw()
		if mode == "playing" and event.keycode == KEY_E and hero_index == 6:
			activate_secondary_ability()
			queue_redraw()
		if mode == "playing" and event.keycode == KEY_F:
			if merchant_interaction_available(): open_merchant()
			else: interact_with_challenge()
			queue_redraw()
		if mode == "playing" and event.keycode == KEY_R:
			activate_ultimate()
			queue_redraw()
		if mode == "playing" and event.keycode == KEY_T:
			activate_avatar()
			queue_redraw()
		if mode == "playing" and event.keycode in [KEY_1, KEY_2, KEY_3, KEY_4]:
			select_ultimate(event.keycode - KEY_1)
			queue_redraw()
		if mode == "game_over" and event.keycode == KEY_R:
			start_game()
			return
		if mode == "game_over" and event.keycode == KEY_M:
			gold = 0
			temporary_weapon_id = ""
			mode = "title"
			queue_redraw()
			return
		if event.keycode == KEY_ESCAPE:
			if mode == "playing" and tutorial_open: tutorial_open = false
			elif mode == "playing": stop_manual_fire(); mode = "paused"
			elif mode == "paused": mode = "playing"
			queue_redraw()
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var size := get_viewport_rect().size
		var p: Vector2 = event.position
		if mode == "playing":
			if tutorial_open:
				if tutorial_close_rect(size).has_point(p) or tutorial_button_rect(size).has_point(p): tutorial_open = false
				queue_redraw()
				get_viewport().set_input_as_handled()
				return
			if size.x >= 760.0 and ultimate_widget_rect().has_point(p):
				cycle_selected_ultimate()
				queue_redraw()
				get_viewport().set_input_as_handled()
				return
			if tutorial_button_rect(size).has_point(p):
				tutorial_open = true
				queue_redraw()
				get_viewport().set_input_as_handled()
				return
		if mode == "skill_tree":
			if back_button_rect(size).has_point(p): mode = "title"
			else:
				for i in range(3):
					if rune_node_rect(i, size).has_point(p): purchase_rune_node(i)
			queue_redraw()
			return
		if mode == "challenge_reward" or mode == "chest_reward":
			if reward_confirm_rect(size).has_point(p):
				confirm_special_reward()
			else:
				for i in range(4):
					if reward_choice_rect(i, size).has_point(p): choose_special_reward(i)
			queue_redraw()
			return
		if mode == "hero_select" and show_insufficient_coins:
			show_insufficient_coins = false
			queue_redraw()
			get_viewport().set_input_as_handled()
			return
		if mode == "title":
			if Rect2(size * Vector2(0.5, 0.66) - Vector2(124, 29), Vector2(248, 58)).has_point(p):
				mode = "mode_select"
			elif rune_tree_button_rect(size).has_point(p):
				mode = "skill_tree"
			elif weapon_armory_button_rect(size).has_point(p):
				mode = "weapon_armory"
			elif settings_button_rect(size).has_point(p):
				settings_return_mode = "title"
				mode = "settings"
		elif mode == "hero_select":
			if back_button_rect(size).has_point(p): mode = "mode_select"
			else:
				for i in range(HEROES.size()):
					if hero_card_rect(i, size).has_point(p): hero_index = i
				if hero_action_rect(size).has_point(p): select_or_buy_hero()
		elif mode == "mode_select":
			if back_button_rect(size).has_point(p): mode = "title"
			elif mode_card_rect(0, size).has_point(p): choose_game_mode("arcade")
			elif mode_card_rect(1, size).has_point(p): choose_game_mode("survival")
			elif Rect2(Vector2(size.x * 0.5 - 118, size.y * 0.81), Vector2(236, 54)).has_point(p): mode = "hero_select"
		elif mode == "settings":
			if back_button_rect(size).has_point(p): mode = settings_return_mode
			elif settings_choice_rect(0, size).has_point(p): auto_shoot = true; save_settings()
			elif settings_choice_rect(1, size).has_point(p): auto_shoot = false; save_settings()
			elif settings_return_mode != "paused" and profile_manager_button_rect(size).has_point(p): profile_cursor = active_profile; profile_notice = ""; mode = "profiles"
		elif mode == "profiles":
			if show_delete_profile_confirm:
				var confirm_buttons := profile_confirm_rects(size)
				if confirm_buttons[0].has_point(p): delete_active_profile_progress()
				elif confirm_buttons[1].has_point(p): show_delete_profile_confirm = false
			else:
				if back_button_rect(size).has_point(p): mode = "settings"
				else:
					for profile_index in range(PROFILE_COUNT):
						if profile_card_rect(profile_index, size).has_point(p):
							profile_cursor = profile_index
							activate_profile(profile_index)
					if delete_profile_button_rect(size).has_point(p): show_delete_profile_confirm = true
		elif mode == "playing":
			if not auto_shoot: manual_aim_direction = (camera_position + p - size * 0.5 - hero_position).normalized()
		elif mode == "weapon_armory":
			if back_button_rect(size).has_point(p): mode = "title"
			else:
				for i in range(WEAPON_BLUEPRINTS.size()):
					if armory_card_rect(i, size).has_point(p): weapon_selection = i
				if armory_action_rect(size).has_point(p): unlock_or_equip_blueprint(weapon_selection)
		elif mode == "merchant":
			if back_button_rect(size).has_point(p): mode = "playing"
			else:
				for i in range(merchant_stock.size()):
					if merchant_card_rect(i, size).has_point(p): weapon_selection = i
				if merchant_action_rect(size).has_point(p): buy_merchant_weapon(weapon_selection)
		elif mode == "paused":
			if pause_button_rect(0, size).has_point(p): mode = "playing"
			elif pause_button_rect(1, size).has_point(p): settings_return_mode = "paused"; mode = "settings"
			elif pause_button_rect(2, size).has_point(p): gold = 0; temporary_weapon_id = ""; mode = "title"
		elif mode == "game_over":
			if game_over_button_rect(0, size).has_point(p): start_game()
			elif game_over_button_rect(1, size).has_point(p): gold = 0; temporary_weapon_id = ""; mode = "title"
		elif mode == "victory":
			mode = "title"
		elif mode == "inventory":
			if back_button_rect(size).has_point(p) or (size.x < 760.0 and inventory_close_rect(size).has_point(p)): mode = "playing"
			else:
				var visible_count := inventory_visible_count(size)
				for visible_index in range(mini(inventory.size() - inventory_scroll, visible_count)):
					if inventory_row_rect(visible_index, size).has_point(p): inventory_selection = inventory_scroll + visible_index
				if inventory_equip_rect(size).has_point(p): equip_item(inventory_selection)
				if inventory_unequip_rect(size).has_point(p): unequip_selected()
		queue_redraw()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT and mode == "playing":
		pass

func _draw() -> void:
	var viewport := get_viewport_rect().size
	if mode == "title":
		draw_title(viewport)
		return
	if mode == "hero_select":
		draw_hero_select(viewport)
		return
	if mode == "mode_select":
		draw_mode_select(viewport)
		return
	if mode == "settings":
		draw_settings(viewport)
		return
	if mode == "profiles":
		draw_profiles(viewport)
		return
	if mode == "skill_tree":
		draw_skill_tree(viewport)
		return
	if mode == "weapon_armory":
		draw_weapon_armory(viewport)
		return
	if mode == "merchant":
		draw_world(viewport)
		draw_merchant_shop(viewport)
		return
	if mode == "paused":
		draw_world(viewport)
		draw_pause(viewport)
		return
	draw_world(viewport)
	if mode == "playing" and tutorial_open:
		draw_hud(viewport)
		draw_tutorial_guide(viewport)
		return
	if mode == "game_over":
		draw_hud(viewport)
		draw_rect(Rect2(Vector2.ZERO, viewport), Color("081114", 0.76))
		var center := viewport * 0.5
		var result_width := minf(600.0, viewport.x - 24.0)
		var result_font := 18 if viewport.x < 560.0 else 28
		draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y - 82), "YOUR TALE CONTINUES", HORIZONTAL_ALIGNMENT_CENTER, result_width, result_font, COLORS.cream)
		if mode == "playing" and game_mode == "survival":
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y - 35), "%s  ·  %02d:%02d SURVIVED" % [HEROES[hero_index].name, int(survival_time) / 60, int(survival_time) % 60], HORIZONTAL_ALIGNMENT_CENTER, result_width, 11, COLORS.muted)
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y - 8), "WAVE %d  ·  %d KILLS  ·  LEVEL %d" % [survival_wave, kills, level], HORIZONTAL_ALIGNMENT_CENTER, result_width, 10, COLORS.cream)
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y + 17), "%d GOLD  ·  %d BOSSES DEFEATED" % [gold, bosses_defeated], HORIZONTAL_ALIGNMENT_CENTER, result_width, 10, COLORS.gold)
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y + 41), "SCORE %d  ·  HIGH SCORE %d" % [score, high_score], HORIZONTAL_ALIGNMENT_CENTER, result_width, 11, Color("f0cf83"))
		elif mode == "playing":
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y - 35), "%s  ·  STAGE %d" % [HEROES[hero_index].name, campaign_stage], HORIZONTAL_ALIGNMENT_CENTER, result_width, 11, COLORS.muted)
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y - 8), "%d KILLS  ·  LEVEL %d  ·  %d GOLD" % [kills, level, gold], HORIZONTAL_ALIGNMENT_CENTER, result_width, 10, COLORS.cream)
			draw_string(ThemeDB.fallback_font, Vector2(center.x - result_width * 0.5, center.y + 17), "%d BOSSES  ·  SCORE %d  ·  BEST %d" % [bosses_defeated, score, high_score], HORIZONTAL_ALIGNMENT_CENTER, result_width, 10, COLORS.gold)
		draw_button(game_over_button_rect(0, viewport), "PLAY AGAIN  ·  R", true)
		draw_button(game_over_button_rect(1, viewport), "MAIN MENU  ·  M")
		return
	if mode == "victory":
		draw_hud(viewport)
		draw_rect(Rect2(Vector2.ZERO, viewport), Color("081114", 0.8))
		var center := viewport * 0.5
		var victory_width := minf(500.0, viewport.x - 24.0)
		draw_string(ThemeDB.fallback_font, Vector2(center.x - victory_width * 0.5, center.y - 30), "THE WILDWOOD IS SAFE", HORIZONTAL_ALIGNMENT_CENTER, victory_width, 18 if viewport.x < 560.0 else 28, COLORS.gold)
		draw_string(ThemeDB.fallback_font, Vector2(center.x - victory_width * 0.5, center.y + 12), "%d BOSSES DEFEATED  ·  %d GOLD" % [bosses_defeated, gold], HORIZONTAL_ALIGNMENT_CENTER, victory_width, 10, COLORS.cream)
		draw_button(Rect2(center - Vector2(115, -49), Vector2(230, 54)), "RETURN TO TITLE", true)
		return
	if mode == "challenge_reward" or mode == "chest_reward":
		draw_hud(viewport)
		draw_special_reward(viewport)
		return
	if mode == "inventory":
		draw_hud(viewport)
		draw_inventory(viewport)
		return
	draw_hud(viewport)

func start_game() -> void:
	if not unlocked_heroes.has(hero_index): return
	mode = "playing"
	tutorial_open = false
	high_score = survival_high_score if game_mode == "survival" else arcade_high_score
	campaign_stage = 1
	campaign_kills = 0
	campaign_target = 10
	campaign_boss_defeated = false
	survival_wave = 1
	survival_time = 0.0
	wave_remaining_spawns = 0
	wave_elite_pending = false
	bosses_defeated = 0
	elites_defeated = 0
	boss_active = false
	stage_notice = "THE GRAVEWOOD AWAKENS"
	notice_timer = 3.0
	hero_position = Vector2(1800, 1400)
	camera_position = hero_position
	player_hp = float(HEROES[hero_index].hp)
	attack_cooldown = 0.0
	fire_speed_bonus = 0.0
	shoot_range_bonus = 0.0
	bullet_size_bonus = 0.0
	fragment_rank = 0
	projectiles.clear()
	enemy_shots.clear()
	next_enemy_id = 1
	level = 1
	kills = 0
	score = 0
	gold = 0
	temporary_weapon_id = ""
	merchant_purchased = false
	acid_pools.clear()
	boss_hazards.clear()
	ability_cooldown = 0.0
	relic_dodge_cooldown = 0.0
	secondary_cooldown = 0.0
	invisible_timer = 0.0
	reflect_cooldown = 0.0
	necro_souls = 0
	minions.clear()
	familiar_active = false
	familiar_cooldown = 0.0
	frost_infusion = false
	earthshaper_relic = false
	glass_cannon = false
	weapon_ascended = false
	avatar_unlocked = false
	avatar_charge = 0.0
	avatar_timer = 0.0
	ultimate_unlocks = 0
	ultimate_rank = 0
	ultimate_charge = 0.0
	selected_ultimate = 0
	chrono_timer = 0.0
	overload_timer = 0.0
	phantom_wall.clear()
	chest_choices.clear()
	challenge_choices.clear()
	selected_special_reward = -1
	owned_run_powers.clear()
	healing_totem.clear()
	fire_wall.clear()
	stone_pillars.clear()
	elapsed = 0.0
	tutorial_remaining = 10.0
	xp = 0.0
	xp_to_next = 30.0
	xp_orbs.clear()
	loot_drops.clear()
	coin_drops.clear()
	inventory.clear()
	equipped = {"Weapon": -1, "Armor": -1, "Boots": -1, "Ring": -1, "Accessory": -1}
	add_item(0)
	attack_bonus = 0.0
	speed_bonus = 0.0
	max_hp_bonus = 0.0
	defense_bonus = 0.0
	crit_chance = 0.0
	cooldown_bonus = 0.0
	player_hp = player_max_hp()
	spawn_timer = 3.7 if game_mode == "survival" else 2.0
	enemies.clear()
	var opening_pack := 3 if game_mode == "survival" else 6
	for i in range(opening_pack): spawn_enemy(Vector2(1800, 1400) + Vector2(170 + (i % 3) * 52, -100 + floori(float(i) / 3.0) * 58))
	if game_mode == "survival": wave_remaining_spawns = 2
	spawn_level_chest()

func update_enemies(delta: float) -> void:
	for enemy in enemies:
		enemy.cooldown = maxf(0.0, float(enemy.cooldown) - delta)
		enemy.slow_timer = maxf(0.0, float(enemy.get("slow_timer", 0.0)) - delta)
		enemy.freeze_timer = maxf(0.0, float(enemy.get("freeze_timer", 0.0)) - delta)
		if float(enemy.freeze_timer) > 0.0: continue
		if enemy.type == "TOTEM_GUARDIAN":
			if enemy.cooldown <= 0.0:
				var aim: Vector2 = (hero_position - enemy.position).normalized()
				var pressure := float(maxi(0, survival_wave - 1)) if game_mode == "survival" else float(maxi(0, campaign_stage - 1))
				for spread in [-0.32, 0.0, 0.32]:
					var shot_dir: Vector2 = aim.rotated(spread)
					enemy_shots.append({"position":enemy.position, "velocity":shot_dir * (255.0 + pressure * 3.0), "damage":float(enemy.attack), "lifetime":3.5, "color":Color("b789ed")})
				play_game_sound("hostile_shot", 0.86)
				enemy.cooldown = 1.55
			continue
		if hero_index == 3 and invisible_timer > 0.0:
			continue
		if not fire_wall.is_empty() and point_segment_distance(enemy.position, fire_wall.position - fire_wall.direction * 110.0, fire_wall.position + fire_wall.direction * 110.0) < 22.0:
			continue
		var move_speed: float = float(enemy.speed) * (0.0 if float(enemy.freeze_timer) > 0.0 else 0.58 if float(enemy.slow_timer) > 0.0 else 1.0) * (0.2 if chrono_timer > 0.0 else 1.0)
		var delta_to_player: Vector2 = hero_position - enemy.position
		if enemy.type == "BOSS" or enemy.type == "MINIBOSS":
			update_boss(enemy, delta, delta_to_player)
		elif enemy.type == "ARCHER":
			if delta_to_player.length() < 205.0:
				enemy.position -= delta_to_player.normalized() * move_speed * delta
			elif delta_to_player.length() > 340.0:
				enemy.position += delta_to_player.normalized() * move_speed * delta
			elif enemy.cooldown <= 0.0:
				var shot_direction: Vector2 = delta_to_player.normalized()
				var wave_pressure := float(maxi(0, survival_wave - 1)) if game_mode == "survival" else float(maxi(0, campaign_stage - 1))
				var shot_speed := minf(520.0, 285.0 + wave_pressure * 7.0)
				enemy_shots.append({"position":enemy.position + shot_direction * 20.0, "velocity":shot_direction * shot_speed, "damage":float(enemy.attack) * 0.78, "lifetime":3.0, "color":Color("d68bdc")})
				play_game_sound("hostile_shot", 1.12)
				enemy.cooldown = maxf(0.68, 1.9 - wave_pressure * 0.045)
		elif enemy.type == "LASER":
			if enemy.laser_windup > 0.0:
				enemy.laser_windup = maxf(0.0, float(enemy.laser_windup) - delta)
				if enemy.laser_windup <= 0.0:
					var start: Vector2 = enemy.laser_start
					var finish: Vector2 = enemy.laser_end
					var beam := finish - start
					var t := clampf((hero_position - start).dot(beam) / maxf(1.0, beam.length_squared()), 0.0, 1.0)
					if hero_position.distance_to(start + beam * t) < 30.0 and invulnerability <= 0.0:
						take_player_damage(maxf(1.0, float(enemy.attack) - defense_bonus - gear_bonus("defense")))
						invulnerability = 0.65
					enemy.cooldown = 2.6
			elif enemy.cooldown <= 0.0:
				var direction: Vector2 = delta_to_player.normalized()
				play_game_sound("hostile_shot", 0.72)
				enemy.laser_start = enemy.position
				enemy.laser_end = enemy.position + direction * 560.0
				enemy.laser_windup = 0.85
			elif delta_to_player.length() < 210.0:
				enemy.position -= delta_to_player.normalized() * move_speed * delta
		elif delta_to_player.length() > 340.0:
				enemy.position += delta_to_player.normalized() * move_speed * delta
		elif delta_to_player.length() > 42.0:
			enemy.position += delta_to_player.normalized() * move_speed * delta
		elif enemy.cooldown <= 0.0 and invulnerability <= 0.0 and avatar_timer <= 0.0:
			take_player_damage(maxf(1.0, float(enemy.attack) - defense_bonus - gear_bonus("defense")))
			invulnerability = 0.55
			enemy.cooldown = 1.4 if enemy.type == "ARCHER" else 1.15
	if player_hp <= 0.0: end_run()

func update_boss(boss: Dictionary, delta: float, to_player: Vector2) -> void:
	var old_windup: float = float(boss.windup)
	boss.windup = maxf(0.0, old_windup - delta)
	var phase_two: bool = float(boss.hp) <= float(boss.max_hp) * 0.5
	var enhanced: bool = bool(boss.get("enhanced", false))
	if old_windup > 0.0:
		if old_windup <= delta:
			var target: Vector2 = boss.target
			var radius: float = float(boss.attack_radius) * (1.25 if phase_two else 1.0)
			var toxic_attack := int(boss.pattern) % 2 == 0
			var impact_color := Color("91d078") if toxic_attack else Color("e3263d")
			play_game_sound("boss_toxic" if toxic_attack else "boss_explosion", 0.88 if phase_two else 1.0)
			attacks.append({"position":target, "time":0.82, "kind":"boss_toxic_impact" if toxic_attack else "boss_explosion", "color":impact_color, "radius":radius})
			if hero_position.distance_to(target) <= radius and invulnerability <= 0.0:
				take_player_damage(maxf(1.0, float(boss.attack) - defense_bonus - gear_bonus("defense")))
				invulnerability = 0.7
			if toxic_attack:
				boss_hazards.append({"position":target, "radius":radius * 0.78, "time":6.5 if not phase_two else 8.0, "tick":1.0, "damage":float(boss.attack) * (0.42 if not enhanced else 0.52), "kind":"toxic"})
			boss.cooldown = 1.65 if phase_two and enhanced else 2.1 if phase_two else 2.2 if enhanced else 2.8
		return
	if float(boss.cooldown) > 0.0:
		if to_player.length() > 165.0: boss.position += to_player.normalized() * float(boss.speed) * delta * (0.2 if chrono_timer > 0.0 else 1.0)
		return
	boss.windup = 0.98 if not phase_two and enhanced else 1.15 if not phase_two else 0.68 if enhanced else 0.82
	play_game_sound("boss_windup", 0.94 if phase_two else 0.78)
	boss.target = hero_position
	var pattern_radius := 118.0 if int(boss.pattern) % 2 == 0 else 176.0
	boss.attack_radius = pattern_radius * (1.22 if enhanced else 1.0)
	boss.pattern = int(boss.pattern) + 1

func update_attacks(delta: float) -> void:
	for i in range(attacks.size() - 1, -1, -1):
		attacks[i].time = float(attacks[i].time) - delta
		if attacks[i].time <= 0.0: attacks.remove_at(i)

func update_boss_hazards(delta: float) -> void:
	for i in range(boss_hazards.size() - 1, -1, -1):
		var hazard: Dictionary = boss_hazards[i]
		hazard.time = float(hazard.time) - delta
		hazard.tick = float(hazard.tick) - delta
		if float(hazard.tick) <= 0.0:
			hazard.tick = 0.9
			if hero_position.distance_to(hazard.position) <= float(hazard.radius) and invulnerability <= 0.0 and avatar_timer <= 0.0:
				take_player_damage(maxf(1.0, float(hazard.damage) - defense_bonus - gear_bonus("defense")))
				invulnerability = 0.62
				attacks.append({"position":hero_position, "time":0.35, "kind":"toxic_burst", "color":Color("9bda73"), "radius":42.0})
		if float(hazard.time) <= 0.0: boss_hazards.remove_at(i)
	if player_hp <= 0.0: end_run()

func nearest_enemy(origin: Vector2, reach: float) -> int:
	var best := -1
	var best_distance := reach
	for i in range(enemies.size()):
		var distance: float = origin.distance_to(enemies[i].position)
		if distance < best_distance:
			best = i
			best_distance = distance
	return best

func auto_fire() -> void:
	if mode != "playing": return
	var hero: Dictionary = HEROES[hero_index]
	var target_index := nearest_enemy(hero_position, float(hero.range) + shoot_range_bonus)
	if target_index < 0: return
	var target: Dictionary = enemies[target_index]
	var direction: Vector2 = (target.position - hero_position).normalized()
	facing = direction
	fire_weapon(direction, int(target.id), false)

func manual_fire() -> void:
	if mode != "playing" or manual_aim_direction.length_squared() < 0.01: return
	var hero: Dictionary = HEROES[hero_index]
	var direction := manual_aim_direction.normalized()
	facing = direction
	fire_weapon(direction, -1, true)

func fire_weapon(direction: Vector2, target_id: int, manual: bool) -> void:
	var hero: Dictionary = HEROES[hero_index]
	var weapon := equipped_weapon()
	var weapon_id := str(weapon.get("id", "crossbow"))
	var ascended := weapon_ascended
	var damage := (float(hero.damage) + attack_bonus + gear_bonus("damage")) * (1.0 + float(permanent_nodes[0]) * 0.05) * (2.0 if glass_cannon else 1.0) * (2.5 if ascended else 1.0) * float(weapon.get("damage", 1.0))
	var speed := float(weapon.get("speed", 620.0)) * (2.0 if glass_cannon else 1.0) * (0.62 if ascended else 1.0)
	var color: Color = Color("161220") if ascended else weapon.get("color", hero.color)
	var size := float(hero.shot_size) + bullet_size_bonus + (9.0 if ascended else 0.0)
	var range_value := float(hero.range) + shoot_range_bonus
	if weapon_id == "prismatic_laser" and not ascended:
		var laser_target := enemy_index_by_id(target_id) if target_id >= 0 else nearest_enemy(hero_position + direction * range_value * 0.5, range_value)
		if manual:
			laser_target = -1
			var nearest_distance := range_value
			for i in range(enemies.size()):
				var rel: Vector2 = enemies[i].position - hero_position
				if rel.dot(direction) > 0.0 and rel.dot(direction) < range_value and point_segment_distance(enemies[i].position, hero_position, hero_position + direction * range_value) < 28.0 and rel.length() < nearest_distance:
					laser_target = i
					nearest_distance = rel.length()
		if laser_target >= 0:
			var first_id := int(enemies[laser_target].id)
			var beam_end: Vector2 = enemies[laser_target].position
			var laser_hit_ids: Array = [first_id]
			damage_weapon_enemy(laser_target, damage, weapon_id)
			attacks.append({"position":beam_end, "origin":hero_position, "time":0.38, "kind":"prismatic", "color":color, "radius":52.0})
			var chained := 0
			while chained < 3:
				var next_index := nearest_unhit_enemy(beam_end, 265.0, laser_hit_ids)
				if next_index < 0: break
				laser_hit_ids.append(int(enemies[next_index].id))
				var next_point: Vector2 = enemies[next_index].position
				attacks.append({"position":next_point, "origin":beam_end, "time":0.32, "kind":"prismatic", "color":color, "radius":42.0})
				damage_weapon_enemy(next_index, damage * 0.52, weapon_id)
				beam_end = next_point
				chained += 1
		else:
			attacks.append({"position":hero_position + direction * range_value, "time":0.16, "kind":"prismatic", "color":color, "radius":range_value})
	else:
		var count := 5 if weapon_id == "scatter_wand" else 1
		for pellet in range(count):
			var spread := (float(pellet) - 2.0) * 0.13 if count > 1 else 0.0
			var shot_direction := direction.rotated(spread)
			var projectile := {"position":hero_position + shot_direction * 18.0, "velocity":shot_direction * speed, "target_id":target_id, "manual":manual or weapon_id in ["crossbow", "scatter_wand", "piercing_ballista", "alchemist_mortar", "storm_javelin"], "lifetime":range_value / maxf(speed, 1.0), "speed":speed, "damage":damage, "fragments":fragment_rank, "size":size, "color":color, "hero_type":hero_index, "black_hole":ascended, "weapon_id":"void_singularity" if ascended else weapon_id, "pierce_left":4 if weapon_id == "piercing_ballista" else 0, "hit_ids":[]}
			if weapon_id in ["seeker_swarm", "glaive_rebound"] and not manual:
				projectile.manual = false
				projectile.speed = speed
			projectile.target_id = target_id
			projectile.bounce_left = 2 if weapon_id == "glaive_rebound" else 0
			projectiles.append(projectile)
	attack_cooldown = maxf(0.08, float(hero.fire_rate) * float(weapon.get("fire_rate", 1.0)) / (1.0 + fire_speed_bonus))
	if overload_timer > 0.0: attack_cooldown = maxf(0.04, attack_cooldown / 3.0)
	play_game_sound("shot_%d" % hero_index)

func damage_weapon_enemy(index: int, damage: float, weapon_id: String) -> void:
	if index < 0 or index >= enemies.size(): return
	var target_id := int(enemies[index].id)
	enemies[index].hp = float(enemies[index].hp) - damage * (1.8 if randf() < crit_chance + gear_bonus("critical") else 1.0)
	if frost_infusion: apply_frost_hit(enemies[index])
	if weapon_id == "void_singularity":
		var impact: Vector2 = enemies[index].position
		for pull_index in range(enemies.size() - 1, -1, -1):
			if int(enemies[pull_index].id) == target_id: continue
			if enemies[pull_index].position.distance_to(impact) <= 210.0:
				enemies[pull_index].position = enemies[pull_index].position.move_toward(impact, 125.0)
				enemies[pull_index].hp = float(enemies[pull_index].hp) - damage * 0.38
				resolve_enemy(pull_index)
		attacks.append({"position":impact, "time":0.7, "kind":"black_hole", "color":Color("9471c6"), "radius":180.0})
	elif weapon_id == "alchemist_mortar":
		acid_pools.append({"position":enemies[index].position, "time":4.5, "tick":0.2, "radius":90.0, "damage":damage * 0.32})
	elif weapon_id == "storm_javelin":
		var impact: Vector2 = enemies[index].position
		var chain_count := 0
		for other_index in range(enemies.size()):
			if other_index != index and enemies[other_index].position.distance_to(impact) < 190.0 and chain_count < 3:
				attacks.append({"position":enemies[other_index].position, "time":0.28, "kind":"lightning", "color":Color("8ed8ff"), "radius":36.0})
				enemies[other_index].hp = float(enemies[other_index].hp) - damage * 0.55
				resolve_enemy(other_index)
				chain_count += 1
		attacks.append({"position":impact, "time":0.32, "kind":"lightning", "color":Color("8ed8ff"), "radius":48.0})
	elif weapon_id == "glaive_rebound":
		var impact: Vector2 = enemies[index].position
		for bounce in range(2):
			var other_index := nearest_enemy(impact, 270.0)
			if other_index < 0 or int(enemies[other_index].id) == target_id: break
			var next_id := int(enemies[other_index].id)
			attacks.append({"position":enemies[other_index].position, "time":0.3, "kind":"lightning", "color":Color("d8a8ff"), "radius":33.0})
			enemies[other_index].hp = float(enemies[other_index].hp) - damage * 0.7
			resolve_enemy(enemy_index_by_id(next_id))
			impact = enemies[enemy_index_by_id(next_id)].position if enemy_index_by_id(next_id) >= 0 else impact
	resolve_enemy(enemy_index_by_id(target_id))

func update_projectiles(delta: float) -> void:
	for projectile_index in range(projectiles.size() - 1, -1, -1):
		var projectile: Dictionary = projectiles[projectile_index]
		var target_index := -1
		if bool(projectile.get("manual", false)):
			projectile.position += projectile.velocity * delta
			projectile.lifetime = float(projectile.lifetime) - delta
			for i in range(enemies.size()):
				if projectile.get("hit_ids", []).has(int(enemies[i].id)): continue
				var hit_radius := (48.0 if enemies[i].type == "BOSS" else 40.0 if enemies[i].type == "MINIBOSS" else 20.0) + float(projectile.get("size", 1.0)) * 3.0
				if projectile.position.distance_to(enemies[i].position) <= hit_radius:
					target_index = i
					break
			if target_index < 0:
				if float(projectile.lifetime) <= 0.0: projectiles.remove_at(projectile_index)
				continue
			projectile.target_id = int(enemies[target_index].id)
		else:
			for i in range(enemies.size()):
				if int(enemies[i].id) == int(projectile.target_id):
					target_index = i
					break
			if target_index < 0:
				projectiles.remove_at(projectile_index)
				continue
			var destination: Vector2 = enemies[target_index].position
			var distance: float = projectile.position.distance_to(destination)
			var travel: float = float(projectile.speed) * delta
			var target_radius := 46.0 if enemies[target_index].type == "BOSS" else 40.0 if enemies[target_index].type == "MINIBOSS" else 18.0
			if distance > travel + target_radius + float(projectile.get("size", 1.0)) * 3.0:
				projectile.position = projectile.position.move_toward(destination, travel)
				continue
		var target: Dictionary = enemies[target_index]
		var damage: float = float(projectile.damage) * (1.8 if randf() < crit_chance + gear_bonus("critical") else 1.0)
		target.hp = float(target.hp) - damage
		var impact: Vector2 = target.position
		var fragments: int = int(projectile.fragments)
		var shooter_type := int(projectile.get("hero_type", hero_index))
		var weapon_id := str(projectile.get("weapon_id", "crossbow"))
		var direct_id := int(target.id)
		var hit_ids: Array = projectile.get("hit_ids", [])
		hit_ids.append(direct_id)
		if frost_infusion: apply_frost_hit(target)
		var attack_kind := "fire_hit" if shooter_type == 2 else "dagger_hit" if shooter_type == 3 else "basic"
		attacks.append({"position":impact, "time":0.34, "kind":attack_kind, "color":projectile.color, "radius":52.0})
		if weapon_id == "alchemist_mortar":
			acid_pools.append({"position":impact, "time":4.5, "tick":0.3, "radius":84.0, "damage":damage * 0.28})
		elif weapon_id == "storm_javelin":
			var chained := 0
			for other_index in range(enemies.size() - 1, -1, -1):
				if int(enemies[other_index].id) != direct_id and enemies[other_index].position.distance_to(impact) <= 185.0 and chained < 3:
					attacks.append({"position":enemies[other_index].position, "time":0.28, "kind":"lightning", "color":Color("8ed8ff"), "radius":34.0})
					enemies[other_index].hp = float(enemies[other_index].hp) - damage * 0.5
					resolve_enemy(other_index)
					chained += 1
		elif weapon_id == "glaive_rebound":
			var bounce_count := 0
			var last_position := impact
			while bounce_count < 2:
				var bounce_target := nearest_unhit_enemy(last_position, 285.0, hit_ids)
				if bounce_target < 0: break
				var bounce_id := int(enemies[bounce_target].id)
				last_position = enemies[bounce_target].position
				hit_ids.append(bounce_id)
				attacks.append({"position":last_position, "time":0.28, "kind":"lightning", "color":Color("d8a8ff"), "radius":34.0})
				enemies[bounce_target].hp = float(enemies[bounce_target].hp) - damage * 0.72
				resolve_enemy(enemy_index_by_id(bounce_id))
				bounce_count += 1
		elif weapon_id == "void_singularity" or bool(projectile.get("black_hole", false)):
			attacks.append({"position":impact, "time":0.6, "kind":"black_hole", "color":Color("9471c6"), "radius":180.0})
			for pull_index in range(enemies.size() - 1, -1, -1):
				if int(enemies[pull_index].id) != direct_id and enemies[pull_index].position.distance_to(impact) <= 210.0:
					enemies[pull_index].position = enemies[pull_index].position.move_toward(impact, 115.0 * delta)
					enemies[pull_index].hp = float(enemies[pull_index].hp) - damage * 0.24
					resolve_enemy(pull_index)
		if int(projectile.get("pierce_left", 0)) > 0:
			projectile.hit_ids = hit_ids
			projectile.pierce_left = int(projectile.pierce_left) - 1
			# Resolve each impact before continuing the piercing projectile, or defeated
			# enemies stay in the world until the bolt finishes its full pierce count.
			resolve_enemy(enemy_index_by_id(direct_id))
			if bool(projectile.get("manual", false)):
				projectile.position = impact + projectile.velocity.normalized() * 26.0
				projectile.lifetime = maxf(0.0, float(projectile.lifetime))
				continue
			var next_target := nearest_unhit_enemy(impact, 900.0, hit_ids)
			if next_target >= 0:
				projectile.position = impact
				projectile.target_id = int(enemies[next_target].id)
				continue
		projectiles.remove_at(projectile_index)
		if shooter_type == 2 or shooter_type == 3:
			var splash_radius := 78.0 if shooter_type == 2 else 52.0
			for other_index in range(enemies.size() - 1, -1, -1):
				if int(enemies[other_index].id) != int(target.id) and enemies[other_index].position.distance_to(impact) <= splash_radius:
					enemies[other_index].hp = float(enemies[other_index].hp) - damage * (0.52 if shooter_type == 2 else 0.72)
					if frost_infusion: apply_frost_hit(enemies[other_index])
					resolve_enemy(other_index)
		if shooter_type == 5: player_hp = minf(player_max_hp(), player_hp + damage * 0.12)
		if fragments > 0:
			attacks.append({"position":impact, "time":0.44, "kind":"fragment", "color":Color("a6d9df"), "radius":92.0})
			var target_id := int(projectile.target_id)
			for other_index in range(enemies.size() - 1, -1, -1):
				if int(enemies[other_index].id) != target_id and enemies[other_index].position.distance_to(impact) <= 92.0:
					enemies[other_index].hp = float(enemies[other_index].hp) - damage * minf(0.8, 0.38 + fragments * 0.1)
					if frost_infusion: apply_frost_hit(enemies[other_index])
					resolve_enemy(other_index)
		resolve_enemy(enemy_index_by_id(int(projectile.target_id)))
	update_acid_pools(delta)

func nearest_unhit_enemy(origin: Vector2, reach: float, ignored: Array) -> int:
	var best := -1
	var best_distance := reach
	for i in range(enemies.size()):
		if ignored.has(int(enemies[i].id)): continue
		var distance := origin.distance_to(enemies[i].position)
		if distance < best_distance: best = i; best_distance = distance
	return best

func update_acid_pools(delta: float) -> void:
	for pool_index in range(acid_pools.size() - 1, -1, -1):
		acid_pools[pool_index].time = float(acid_pools[pool_index].time) - delta
		acid_pools[pool_index].tick = float(acid_pools[pool_index].tick) - delta
		if float(acid_pools[pool_index].tick) <= 0.0:
			acid_pools[pool_index].tick = 0.55
			var center: Vector2 = acid_pools[pool_index].position
			for enemy_index in range(enemies.size() - 1, -1, -1):
				if enemies[enemy_index].position.distance_to(center) <= float(acid_pools[pool_index].radius):
					enemies[enemy_index].hp = float(enemies[enemy_index].hp) - float(acid_pools[pool_index].damage)
					resolve_enemy(enemy_index)
		if float(acid_pools[pool_index].time) <= 0.0: acid_pools.remove_at(pool_index)

func enemy_index_by_id(enemy_id: int) -> int:
	for i in range(enemies.size()):
		if int(enemies[i].id) == enemy_id: return i
	return -1

func update_enemy_shots(delta: float) -> void:
	for i in range(enemy_shots.size() - 1, -1, -1):
		var shot: Dictionary = enemy_shots[i]
		shot.lifetime = float(shot.lifetime) - delta
		shot.position += shot.velocity * delta * (0.2 if chrono_timer > 0.0 else 1.0)
		if float(shot.lifetime) <= 0.0 or shot.position.x < 0.0 or shot.position.y < 0.0 or shot.position.x > WORLD_SIZE.x or shot.position.y > WORLD_SIZE.y:
			enemy_shots.remove_at(i)
			continue
		var blocked := false
		for pillar in stone_pillars:
			if shot.position.distance_to(pillar.position) < 22.0:
				pillar.hp = float(pillar.hp) - 1.0
				blocked = true
				break
		if blocked:
			enemy_shots.remove_at(i)
			continue
		if not phantom_wall.is_empty():
			var wall_direction: Vector2 = phantom_wall.direction
			var wall_side := Vector2(-wall_direction.y, wall_direction.x) * 155.0
			if point_segment_distance(shot.position, phantom_wall.position - wall_side, phantom_wall.position + wall_side) < 25.0:
				enemy_shots.remove_at(i)
				continue
		if hero_index == 6 and reflect_cooldown <= 0.0 and shot.position.distance_to(hero_position) <= 36.0:
			reflect_cooldown = 10.0
			attacks.append({"position":hero_position, "time":0.65, "kind":"reflect", "color":HEROES[hero_index].color, "radius":45.0})
			enemy_shots.remove_at(i)
			continue
		if hero_index == 3 and invisible_timer > 0.0:
			continue
		if shot.position.distance_to(hero_position) <= 19.0:
			if invulnerability <= 0.0:
				take_player_damage(maxf(1.0, float(shot.damage) - defense_bonus - gear_bonus("defense")))
				invulnerability = 0.48
			attacks.append({"position":shot.position, "time":0.2, "kind":"shot_hit", "color":shot.color})
			enemy_shots.remove_at(i)
	if player_hp <= 0.0: end_run()

func end_run() -> void:
	mode = "game_over"
	temporary_weapon_id = ""

func take_player_damage(amount: float) -> void:
	var previous_hp := player_hp
	player_hp = maxf(0.0, player_hp - maxf(0.0, amount))
	if player_hp >= previous_hp: return
	damage_flash_timer = 0.2
	camera_shake_timer = 0.14
	camera_shake_offset = Vector2(randf_range(-7.0, 7.0), randf_range(-5.0, 5.0))
	attacks.append({"position":hero_position, "time":0.3, "kind":"hurt", "color":Color("ff4454"), "radius":35.0})
	if OS.has_feature("android") or OS.has_feature("ios") or OS.has_feature("web"):
		Input.vibrate_handheld(100, 0.7)
	queue_redraw()

func activate_hero_ability() -> void:
	if mode != "playing" or tutorial_remaining > 0.0 or ability_cooldown > 0.0: return
	if hero_index == 5 and necro_souls <= 0: return
	var origin := hero_position
	var direction := facing.normalized()
	if direction.length_squared() < 0.01: direction = Vector2.DOWN
	spawn_cast_effect("skill_cast", origin, HEROES[hero_index].color, 96.0, hero_index)
	play_game_sound("skill_%d" % hero_index)
	match hero_index:
		0: # Ranger: a quick roll leaves a frost snare behind.
			var destination := (hero_position + direction * 132.0).clamp(Vector2(42, 42), WORLD_SIZE - Vector2(42, 42))
			if earthshaper_relic:
				leave_earthshaper_barricade(origin)
			hero_position = destination
			camera_position = camera_position.lerp(hero_position, 0.6)
			invulnerability = maxf(invulnerability, 0.65)
			spawn_ability_effect("freeze", origin, 112.0, 3.5, Color("9be9ef"))
			for enemy in enemies:
				if enemy.position.distance_to(origin) < 112.0: enemy.slow_timer = maxf(float(enemy.slow_timer), 3.5)
			ability_cooldown = 8.0
		1: # Cleric: a planted beacon heals while the player stays nearby.
			healing_totem = {"position":origin, "time":14.0, "pulse":0.0}
			attacks.append({"position":origin, "time":1.1, "kind":"totem", "color":HEROES[hero_index].color, "radius":78.0})
			ability_cooldown = 18.0
		2: # Pyromancer: a burning cross-path damages anything crossing it.
			fire_wall = {"position":hero_position + direction * 58.0, "direction":Vector2(-direction.y, direction.x), "time":4.5, "tick":0.0}
			attacks.append({"position":fire_wall.position, "time":1.0, "kind":"fire_wall", "color":HEROES[hero_index].color, "radius":145.0})
			ability_cooldown = 13.0
		3: # Rogue: vanish and break enemy focus.
			invisible_timer = 4.5
			invulnerability = maxf(invulnerability, 0.5)
			enemy_shots.clear()
			attacks.append({"position":hero_position, "time":1.0, "kind":"smoke", "color":HEROES[hero_index].color, "radius":105.0})
			ability_cooldown = 14.0
		4: # Geomancer: raise a short-lived wall that blocks magic shots.
			var across := Vector2(-direction.y, direction.x)
			for pillar_index in range(3):
				var pillar_pos: Vector2 = (hero_position + direction * 65.0 + across * (float(pillar_index - 1) * 45.0)).clamp(Vector2(30, 30), WORLD_SIZE - Vector2(30, 30))
				stone_pillars.append({"position":pillar_pos, "hp":4.0, "time":18.0})
			while stone_pillars.size() > 9: stone_pillars.pop_front()
			attacks.append({"position":hero_position + direction * 65.0, "time":0.9, "kind":"stone_wall", "color":HEROES[hero_index].color, "radius":125.0})
			ability_cooldown = 16.0
		5: # Necromancer: spend the souls collected from fallen enemies.
			if necro_souls <= 0: return
			var summon_count := mini(4, necro_souls)
			necro_souls -= summon_count
			for minion_index in range(summon_count):
				minions.append({"position":hero_position + Vector2.from_angle(float(minion_index) * TAU / float(summon_count)) * 34.0, "time":22.0, "cooldown":0.0})
			attacks.append({"position":hero_position, "time":1.0, "kind":"summon", "color":HEROES[hero_index].color, "radius":96.0})
			ability_cooldown = 20.0
		6: # Archmage: starfall strikes the nearest villain, or the aimed direction.
			var target_index := nearest_enemy(hero_position, 950.0)
			var impact := hero_position + direction * 210.0
			if target_index >= 0: impact = enemies[target_index].position
			apply_area_damage(impact, 360.0, 360.0 + attack_bonus)
			attacks.append({"position":impact, "time":1.35, "kind":"meteor", "color":Color("a8dcff"), "radius":360.0})
			ability_cooldown = 19.0

func has_relic_dodge() -> bool:
	return earthshaper_relic and hero_index != 0

func relic_dodge_touch_index() -> int:
	return 4 if hero_index == 6 else 3

func leave_earthshaper_barricade(position: Vector2) -> void:
	stone_pillars.append({"position":position, "hp":4.0, "time":14.0})
	while stone_pillars.size() > 9: stone_pillars.pop_front()
	attacks.append({"position":position, "time":0.65, "kind":"stone_wall", "color":Color("c4a77c"), "radius":42.0})

func activate_relic_dodge() -> void:
	if not has_relic_dodge() or mode != "playing" or tutorial_remaining > 0.0 or relic_dodge_cooldown > 0.0: return
	var origin := hero_position
	var direction := facing.normalized()
	if direction.length_squared() < 0.01: direction = Vector2.DOWN
	spawn_cast_effect("skill_cast", origin, Color("c4a77c"), 74.0, 4)
	play_game_sound("dodge")
	var destination := (origin + direction * 142.0).clamp(Vector2(42, 42), WORLD_SIZE - Vector2(42, 42))
	leave_earthshaper_barricade(origin)
	hero_position = destination
	camera_position = camera_position.lerp(hero_position, 0.65)
	invulnerability = maxf(invulnerability, 0.48)
	relic_dodge_cooldown = 5.5
	spawn_ability_effect("stone_wall", destination, 36.0, 0.45, Color("c4a77c"))
	queue_redraw()

func activate_secondary_ability() -> void:
	if hero_index != 6 or mode != "playing" or tutorial_remaining > 0.0 or secondary_cooldown > 0.0: return
	var direction := facing.normalized()
	if direction.length_squared() < 0.01: direction = Vector2.DOWN
	spawn_cast_effect("skill_cast", hero_position, HEROES[hero_index].color, 88.0, hero_index)
	play_game_sound("blink")
	hero_position = (hero_position + direction * 210.0).clamp(Vector2(42, 42), WORLD_SIZE - Vector2(42, 42))
	camera_position = hero_position
	invulnerability = maxf(invulnerability, 0.45)
	secondary_cooldown = 6.5
	attacks.append({"position":hero_position, "time":0.7, "kind":"blink", "color":HEROES[hero_index].color, "radius":48.0})

func update_hero_abilities(delta: float) -> void:
	if not healing_totem.is_empty():
		healing_totem.time = float(healing_totem.time) - delta
		healing_totem.pulse = float(healing_totem.pulse) - delta
		if float(healing_totem.pulse) <= 0.0:
			healing_totem.pulse = 0.5
			if hero_position.distance_to(healing_totem.position) <= 178.0: player_hp = minf(player_max_hp(), player_hp + 3.5)
		if float(healing_totem.time) <= 0.0: healing_totem.clear()
	if not fire_wall.is_empty():
		fire_wall.time = float(fire_wall.time) - delta
		fire_wall.tick = float(fire_wall.tick) - delta
		if float(fire_wall.tick) <= 0.0:
			fire_wall.tick = 0.42
			for enemy_index in range(enemies.size() - 1, -1, -1):
				if point_segment_distance(enemies[enemy_index].position, fire_wall.position - fire_wall.direction * 110.0, fire_wall.position + fire_wall.direction * 110.0) < 28.0:
					enemies[enemy_index].hp = float(enemies[enemy_index].hp) - 15.0
					resolve_enemy(enemy_index)
		if float(fire_wall.time) <= 0.0: fire_wall.clear()
	for i in range(stone_pillars.size() - 1, -1, -1):
		stone_pillars[i].time = float(stone_pillars[i].time) - delta
		if float(stone_pillars[i].time) <= 0.0 or float(stone_pillars[i].hp) <= 0.0: stone_pillars.remove_at(i)
	for i in range(minions.size() - 1, -1, -1):
		minions[i].time = float(minions[i].time) - delta
		if float(minions[i].time) <= 0.0: minions.remove_at(i)
		else: minions[i].cooldown = maxf(0.0, float(minions[i].cooldown) - delta)

func update_minions() -> void:
	minion_attack_timer = 0.68
	for minion in minions:
		var target_index := nearest_enemy(minion.position, 440.0)
		if target_index < 0: continue
		var target: Dictionary = enemies[target_index]
		minion.position = minion.position.move_toward(target.position, 60.0)
		if float(minion.cooldown) <= 0.0 and minion.position.distance_to(target.position) < 340.0:
			target.hp = float(target.hp) - float(minion.get("damage", 12.0))
			minion.cooldown = 0.72
			attacks.append({"position":target.position, "time":0.2, "kind":"minion_bolt", "color":HEROES[hero_index].color})
			resolve_enemy(enemy_index_by_id(int(target.id)))

func apply_area_damage(center: Vector2, radius: float, damage: float) -> void:
	for i in range(enemies.size() - 1, -1, -1):
		if enemies[i].position.distance_to(center) <= radius:
			enemies[i].hp = float(enemies[i].hp) - damage
			resolve_enemy(i)

func point_segment_distance(point: Vector2, start: Vector2, finish: Vector2) -> float:
	var segment := finish - start
	var length_sq := segment.length_squared()
	if length_sq <= 0.001: return point.distance_to(start)
	var projection := clampf((point - start).dot(segment) / length_sq, 0.0, 1.0)
	return point.distance_to(start + segment * projection)

func spawn_ability_effect(kind: String, position: Vector2, radius: float, duration: float, color: Color) -> void:
	attacks.append({"position":position, "time":0.8, "kind":kind, "color":color, "radius":radius, "duration":duration})

func spawn_cast_effect(kind: String, position: Vector2, color: Color, radius: float, style: int) -> void:
	attacks.append({"position":position, "time":0.9 if kind == "skill_cast" else 1.25, "kind":kind, "color":color, "radius":radius, "style":style})
	if kind == "ultimate_cast":
		ultimate_flash_color = color
		ultimate_flash_timer = 0.24
		camera_shake_timer = maxf(camera_shake_timer, 0.2)
		camera_shake_offset = Vector2(randf_range(-5.0, 5.0), randf_range(-4.0, 4.0))

func mobile_ui() -> bool:
	return OS.has_feature("mobile") or DisplayServer.is_touchscreen_available()

func touch_scale(viewport: Vector2) -> float:
	return clampf(minf(viewport.x / 1280.0, viewport.y / 720.0), 0.8, 1.0)

func joystick_center(viewport: Vector2) -> Vector2:
	var scale := touch_scale(viewport)
	return touch_move_origin if touch_move_id >= 0 else Vector2(112.0 * scale, viewport.y - 132.0 * scale)

func joystick_radius(viewport: Vector2) -> float:
	return 92.0 * touch_scale(viewport)

func attack_stick_center(viewport: Vector2) -> Vector2:
	var scale := touch_scale(viewport)
	return attack_touch_origin if attack_stick_touch else Vector2(viewport.x - 104.0 * scale, viewport.y - 132.0 * scale)

func attack_stick_radius(viewport: Vector2) -> float:
	return 58.0 * touch_scale(viewport)

func hero_card_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var gap := 8.0
		var width := (viewport.x - 36.0) * 0.5
		var height := minf(82.0, viewport.y * 0.115)
		return Rect2(Vector2(12.0 + float(index % 2) * (width + gap), viewport.y * 0.19 + float(index / 2) * (height + gap)), Vector2(width, height))
	var columns := 4.0
	var gap := 12.0
	var width := minf(250.0, (viewport.x - 72.0 - gap * (columns - 1.0)) / columns)
	var total := width * columns + gap * (columns - 1.0)
	if viewport.y < 560.0:
		gap = 8.0
		width = minf(250.0, (viewport.x - 44.0 - gap * 3.0) / 4.0)
		total = width * 4.0 + gap * 3.0
		return Rect2(Vector2((viewport.x - total) * 0.5 + float(index % 4) * (width + gap), 58.0 + float(index / 4) * 48.0), Vector2(width, 42.0))
	return Rect2(Vector2((viewport.x - total) * 0.5 + float(index % 4) * (width + gap), viewport.y * 0.245 + float(index / 4) * 175.0), Vector2(width, 158.0))

func hero_action_rect(viewport: Vector2) -> Rect2:
	if viewport.x >= 760.0 and viewport.y < 720.0:
		return Rect2(Vector2(viewport.x * 0.5 - 110.0, viewport.y - 42.0), Vector2(220.0, 34.0))
	return Rect2(Vector2(viewport.x * 0.5 - 124.0, viewport.y * 0.86 - 27.0), Vector2(248.0, 54.0))

func mode_card_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var width := viewport.x - 44.0
		return Rect2(Vector2(22, viewport.y * (0.32 + index * 0.19)), Vector2(width, minf(142.0, viewport.y * 0.18)))
	var gap := viewport.x * 0.09
	var card_width := minf(440.0, viewport.x * 0.39)
	var card_height := minf(300.0, viewport.y * 0.74)
	var total_width := card_width * 2.0 + gap
	return Rect2(Vector2((viewport.x - total_width) * 0.5 + float(index) * (card_width + gap), (viewport.y - card_height) * 0.5), Vector2(card_width, card_height))

func hovered_mode_index(viewport: Vector2) -> int:
	for i in range(2):
		if mode_card_rect(i, viewport).has_point(mouse_position): return i
	return -1

func choose_game_mode(selected_mode: String) -> void:
	game_mode = selected_mode
	mode = "hero_select"
	DisplayServer.cursor_set_shape(DisplayServer.CURSOR_ARROW)

func inventory_visible_count(viewport: Vector2) -> int:
	if viewport.x < 760.0: return maxi(1, int((viewport.y - 320.0) / 44.0))
	return 7

func inventory_row_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var small_panel := Rect2(Vector2(10, 10), viewport - Vector2(20, 20))
		return Rect2(small_panel.position + Vector2(12, 132 + index * 44), Vector2(small_panel.size.x - 24, 40))
	var panel := Rect2(viewport * 0.5 - Vector2(345, 250), Vector2(690, 500))
	return Rect2(panel.position + Vector2(26, 91 + index * 48), Vector2(400, 42))

func inventory_equip_rect(viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var small_panel := Rect2(Vector2(10, 10), viewport - Vector2(20, 20))
		return Rect2(small_panel.position + Vector2(12, small_panel.size.y - 62), Vector2(small_panel.size.x * 0.5 - 18, 48))
	var panel := Rect2(viewport * 0.5 - Vector2(345, 250), Vector2(690, 500))
	return Rect2(panel.position + Vector2(448, 391), Vector2(210, 54))

func inventory_unequip_rect(viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var small_panel := Rect2(Vector2(10, 10), viewport - Vector2(20, 20))
		return Rect2(small_panel.position + Vector2(small_panel.size.x * 0.5 + 6, small_panel.size.y - 62), Vector2(small_panel.size.x * 0.5 - 18, 48))
	var panel := Rect2(viewport * 0.5 - Vector2(345, 250), Vector2(690, 500))
	return Rect2(panel.position + Vector2(448, 457), Vector2(210, 30))

func inventory_close_rect(viewport: Vector2) -> Rect2:
	return Rect2(Vector2(viewport.x - 102, 16), Vector2(86, 42))

func game_over_button_rect(index: int, viewport: Vector2) -> Rect2:
	var width := minf(230.0, viewport.x - 40.0)
	return Rect2(Vector2((viewport.x - width) * 0.5, viewport.y * 0.5 + 62 + index * 62), Vector2(width, 50))

func back_button_rect(viewport: Vector2) -> Rect2:
	return Rect2(Vector2(18, 16), Vector2(120, 42))

func tutorial_button_rect(viewport: Vector2) -> Rect2:
	var width := 100.0 if viewport.x < 760.0 else 132.0
	var height := 36.0 if viewport.x < 760.0 else 38.0
	var top := 18.0 if viewport.x < 760.0 else 16.0
	return Rect2(Vector2(viewport.x - width - 14.0, top), Vector2(width, height))

func tutorial_close_rect(viewport: Vector2) -> Rect2:
	var panel_width := minf(720.0, viewport.x - 28.0)
	var panel_height := minf(440.0, viewport.y - 24.0)
	var panel := Rect2(viewport * 0.5 - Vector2(panel_width, panel_height) * 0.5, Vector2(panel_width, panel_height))
	return Rect2(panel.position + Vector2(panel.size.x - 96.0, 20.0), Vector2(82.0, 30.0))

func ultimate_widget_rect() -> Rect2:
	return Rect2(Vector2(248.0, 28.0), Vector2(48.0, 66.0))

func cycle_selected_ultimate() -> void:
	if ultimate_unlocks > 0 and ultimate_charge >= 100.0: activate_ultimate()

func settings_button_rect(viewport: Vector2) -> Rect2:
	return Rect2(Vector2(viewport.x - 146, 18), Vector2(128, 44))

func rune_tree_button_rect(viewport: Vector2) -> Rect2:
	if viewport.x < 540.0: return Rect2(Vector2((viewport.x - minf(232.0, viewport.x - 32.0)) * 0.5, viewport.y * 0.735), Vector2(minf(232.0, viewport.x - 32.0), 38))
	return Rect2(Vector2(viewport.x * 0.5 - 245, viewport.y * 0.75 - 21), Vector2(232, 42))

func weapon_armory_button_rect(viewport: Vector2) -> Rect2:
	if viewport.x < 540.0: return Rect2(Vector2((viewport.x - minf(232.0, viewport.x - 32.0)) * 0.5, viewport.y * 0.81), Vector2(minf(232.0, viewport.x - 32.0), 38))
	return Rect2(Vector2(viewport.x * 0.5 + 13, viewport.y * 0.75 - 21), Vector2(232, 42))

func armory_card_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var width := (viewport.x - 36.0) * 0.5
		var height := 48.0 if viewport.y < 600.0 else 68.0
		var top := 96.0
		return Rect2(Vector2(12.0 + float(index % 2) * (width + 12.0), top + float(index / 2) * (height + 8.0)), Vector2(width, height))
	if viewport.y < 600.0:
		var gap_compact := 10.0
		var width_compact := minf(300.0, (viewport.x - 80.0 - gap_compact * 2.0) / 3.0)
		var total_compact := width_compact * 3.0 + gap_compact * 2.0
		return Rect2(Vector2((viewport.x - total_compact) * 0.5 + float(index % 3) * (width_compact + gap_compact), 76.0 + float(index / 3) * 76.0), Vector2(width_compact, 68.0))
	var gap := 14.0
	var width := minf(300.0, (viewport.x - 80.0 - gap * 2.0) / 3.0)
	var total := width * 3.0 + gap * 2.0
	return Rect2(Vector2((viewport.x - total) * 0.5 + float(index % 3) * (width + gap), 146.0 + float(index / 3) * 116.0), Vector2(width, 100.0))

func armory_action_rect(viewport: Vector2) -> Rect2:
	return Rect2(Vector2(viewport.x * 0.5 - 130.0, viewport.y - (52.0 if viewport.y < 600.0 else 72.0)), Vector2(260.0, 42.0 if viewport.y < 600.0 else 48.0))

func merchant_card_rect(index: int, viewport: Vector2) -> Rect2:
	var count := maxi(merchant_stock.size(), 1)
	var width := minf(270.0, (viewport.x - 36.0 - 14.0 * float(count - 1)) / float(count))
	var total := width * float(count) + 14.0 * float(count - 1)
	var compact := viewport.y < 600.0
	return Rect2(Vector2((viewport.x - total) * 0.5 + float(index) * (width + 14.0), viewport.y * (0.38 if compact else 0.42)), Vector2(width, 120.0 if compact else 150.0))

func merchant_action_rect(viewport: Vector2) -> Rect2:
	return Rect2(Vector2(viewport.x * 0.5 - 130.0, viewport.y * (0.78 if viewport.y < 600.0 else 0.72)), Vector2(260.0, 42.0 if viewport.y < 600.0 else 50.0))

func rune_node_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var width := viewport.x - 44.0
		return Rect2(Vector2(22, viewport.y * 0.35 + index * 105.0), Vector2(width, 86.0))
	var width := minf(300.0, (viewport.x - 100.0) / 3.0)
	return Rect2(Vector2(viewport.x * 0.5 - width * 1.5 - 20.0 + index * (width + 20.0), viewport.y * 0.43), Vector2(width, 210.0))

func reward_choice_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0 and viewport.y < 520.0 and viewport.x >= 520.0:
		var height := clampf(viewport.y * 0.24, 64.0, 92.0)
		var width := (viewport.x - 52.0) * 0.5
		return Rect2(Vector2(24.0 + float(index % 2) * (width + 8.0), viewport.y * 0.27 + float(index / 2) * (height + 8.0)), Vector2(width, height))
	if viewport.x < 760.0:
		var height := minf(100.0, maxf(72.0, (viewport.y - 260.0) / 4.0))
		return Rect2(Vector2(18, viewport.y * 0.16 + index * (height + 8.0)), Vector2(viewport.x - 36.0, height))
	var width := minf(270.0, (viewport.x - 90.0) / 2.0)
	return Rect2(Vector2(viewport.x * 0.5 - width - 14.0 + (index % 2) * (width + 28.0), viewport.y * 0.30 + (index / 2) * 178.0), Vector2(width, 160.0))

func reward_confirm_rect(viewport: Vector2) -> Rect2:
	var width := minf(250.0, viewport.x - 40.0)
	return Rect2(Vector2((viewport.x - width) * 0.5, viewport.y - 62.0), Vector2(width, 46.0))

func settings_choice_rect(index: int, viewport: Vector2) -> Rect2:
	var width := minf(360.0, viewport.x - 40.0)
	if viewport.y < 520.0:
		return Rect2(Vector2((viewport.x - width) * 0.5, viewport.y * 0.32 + float(index) * 62.0), Vector2(width, 52.0))
	return Rect2(Vector2((viewport.x - width) * 0.5, viewport.y * 0.43 + float(index) * 94.0), Vector2(width, 68))

func pause_button_rect(index: int, viewport: Vector2) -> Rect2:
	return Rect2(viewport * 0.5 + Vector2(-116, -90 + float(index) * 70), Vector2(232, 56))

func load_settings() -> void:
	auto_shoot = true
	var settings := ConfigFile.new()
	if settings.load(profile_data_path()) == OK and settings.has_section_key("controls", "auto_shoot"):
		auto_shoot = bool(settings.get_value("controls", "auto_shoot", true))
	elif active_profile == 0 and settings.load("user://eternia_settings.cfg") == OK:
		auto_shoot = bool(settings.get_value("controls", "auto_shoot", true))

func save_settings() -> void:
	var settings := ConfigFile.new()
	var load_error := settings.load(profile_data_path())
	if load_error != OK and load_error != ERR_FILE_NOT_FOUND:
		push_warning("Could not read settings; saving a fresh settings file.")
	settings.set_value("controls", "auto_shoot", auto_shoot)
	var save_error := settings.save(profile_data_path())
	if save_error != OK: push_warning("Could not save control settings.")

func profile_data_path() -> String:
	return profile_data_path_for(active_profile)

func profile_data_path_for(profile_index: int) -> String:
	return "user://eternia_profile_%d.cfg" % (profile_index + 1)

func load_active_profile() -> void:
	var config := ConfigFile.new()
	if config.load("user://eternia_profiles.cfg") == OK:
		active_profile = clampi(int(config.get_value("profiles", "active", 0)), 0, PROFILE_COUNT - 1)
	profile_cursor = active_profile

func save_active_profile() -> void:
	var config := ConfigFile.new()
	var load_error := config.load("user://eternia_profiles.cfg")
	if load_error != OK and load_error != ERR_FILE_NOT_FOUND:
		push_warning("Could not read profile selection.")
	config.set_value("profiles", "active", active_profile)
	var save_error := config.save("user://eternia_profiles.cfg")
	if save_error != OK: push_warning("Could not save profile selection.")

func migrate_legacy_profile() -> void:
	if active_profile != 0 or FileAccess.file_exists(profile_data_path()) or not FileAccess.file_exists("user://eternia_records.cfg"): return
	var source := FileAccess.open("user://eternia_records.cfg", FileAccess.READ)
	if source == null: return
	var data := source.get_buffer(source.get_length())
	source.close()
	var destination := FileAccess.open(profile_data_path(), FileAccess.WRITE)
	if destination == null:
		push_warning("Could not migrate the existing save into Player 1.")
		return
	destination.store_buffer(data)
	destination.close()

func activate_profile(profile_index: int) -> void:
	if profile_index < 0 or profile_index >= PROFILE_COUNT or profile_index == active_profile: return
	save_progression()
	save_high_score()
	save_settings()
	active_profile = profile_index
	profile_cursor = active_profile
	save_active_profile()
	banked_coins = 0
	unlocked_weapon_blueprints = ["crossbow"]
	starting_weapon_id = "crossbow"
	unlocked_heroes = [0, 1]
	permanent_runes = 0
	permanent_nodes = [0, 0, 0]
	arcade_high_score = 0
	survival_high_score = 0
	high_score = 0
	auto_shoot = true
	migrate_legacy_profile()
	load_high_score()
	load_progression()
	load_settings()
	profile_notice = "%s IS NOW ACTIVE" % profile_name(active_profile)
	show_delete_profile_confirm = false
	queue_redraw()

func profile_name(profile_index: int) -> String:
	return "PLAYER %d" % (profile_index + 1)

func delete_active_profile_progress() -> void:
	banked_coins = 0
	unlocked_weapon_blueprints = ["crossbow"]
	starting_weapon_id = "crossbow"
	unlocked_heroes = [0, 1]
	permanent_runes = 0
	permanent_nodes = [0, 0, 0]
	arcade_high_score = 0
	survival_high_score = 0
	high_score = 0
	auto_shoot = true
	save_progression()
	save_high_score()
	save_settings()
	show_delete_profile_confirm = false
	profile_notice = "%s PROGRESS CLEARED" % profile_name(active_profile)
	queue_redraw()

func profile_card_rect(index: int, viewport: Vector2) -> Rect2:
	if viewport.x < 760.0:
		var height := minf(76.0, viewport.y * 0.105)
		return Rect2(Vector2(20.0, viewport.y * 0.27 + float(index) * (height + 10.0)), Vector2(viewport.x - 40.0, height))
	var gap := 16.0
	var width := minf(280.0, (viewport.x - 72.0 - gap * 2.0) / 3.0)
	var total := width * 3.0 + gap * 2.0
	return Rect2(Vector2((viewport.x - total) * 0.5 + float(index) * (width + gap), viewport.y * 0.35), Vector2(width, 156.0))

func profile_manager_button_rect(viewport: Vector2) -> Rect2:
	var height := 48.0 if viewport.y < 520.0 else 54.0
	var y := viewport.y * (0.71 if viewport.y < 520.0 else 0.76)
	return Rect2(Vector2((viewport.x - minf(360.0, viewport.x - 40.0)) * 0.5, y), Vector2(minf(360.0, viewport.x - 40.0), height))

func delete_profile_button_rect(viewport: Vector2) -> Rect2:
	return Rect2(Vector2((viewport.x - minf(360.0, viewport.x - 40.0)) * 0.5, viewport.y * 0.72), Vector2(minf(360.0, viewport.x - 40.0), 54.0))

func profile_confirm_rects(viewport: Vector2) -> Array[Rect2]:
	var box_size := Vector2(minf(440.0, viewport.x - 36.0), 220.0)
	var origin := viewport * 0.5 - box_size * 0.5
	var button_width := minf(160.0, (box_size.x - 52.0) * 0.5)
	return [Rect2(origin + Vector2(18.0, box_size.y - 62.0), Vector2(button_width, 42.0)), Rect2(origin + Vector2(box_size.x - button_width - 18.0, box_size.y - 62.0), Vector2(button_width, 42.0))]

func touch_hud_center(index: int, viewport: Vector2) -> Vector2:
	var scale := touch_scale(viewport)
	# Keep pause below the Tutorial button's top-right hit area.
	if index == 1: return Vector2(viewport.x - 116.0 * scale, 102.0 * scale)
	if index == 2: return Vector2(viewport.x - 225.0 * scale, viewport.y - 142.0 * scale)
	if index == 3 and hero_index == 6: return Vector2(viewport.x - 108.0 * scale, viewport.y - 238.0 * scale)
	var special_index := index - 3
	var x_offset := 365.0
	var y_offset := 245.0
	match special_index:
		1:
			x_offset = 255.0
			y_offset = 325.0
		2:
			x_offset = 365.0
			y_offset = 325.0
		_:
			if special_index > 2:
				x_offset = 175.0 + float((special_index - 3) % 2) * 110.0
				y_offset = 360.0 + float(floori(float(special_index - 3) / 2.0)) * 76.0
	return Vector2(viewport.x - x_offset * scale, viewport.y - y_offset * scale)

func stop_manual_fire() -> void:
	manual_fire_pressed = false
	manual_touch_id = -1
	attack_stick_touch = false

func handle_mobile_back() -> void:
	match mode:
		"playing":
			if tutorial_open:
				tutorial_open = false
			else:
				stop_manual_fire()
				mode = "paused"
		"paused": mode = "playing"
		"inventory", "merchant", "challenge_reward", "chest_reward": mode = "playing"
		"settings": mode = settings_return_mode
		"profiles":
			if show_delete_profile_confirm:
				show_delete_profile_confirm = false
			else:
				mode = "settings"
		"hero_select": mode = "mode_select"
		"mode_select": mode = "title"
		"skill_tree", "weapon_armory": mode = "title"
		"game_over": mode = "title"
	queue_redraw()

func resolve_enemy(index: int) -> void:
	if index >= 0 and index < enemies.size() and float(enemies[index].hp) <= 0.0:
		attacks.append({"position": enemies[index].position, "time": 0.7, "kind": "death", "color": Color("bfe38a")})
		var dead_enemy: Dictionary = enemies[index]
		enemies.remove_at(index)
		if hero_index == 5: necro_souls = mini(8, necro_souls + 1)
		kills += 1
		add_ultimate_charge(8.0)
		if avatar_unlocked: avatar_charge = minf(100.0, avatar_charge + 10.0)
		var points := 1000 if dead_enemy.type == "BOSS" else 250 if dead_enemy.elite else 100
		if game_mode == "survival": points += (survival_wave - 1) * 15
		score += points
		update_high_score()
		coin_drops.append({"position":dead_enemy.position, "amount":100 if dead_enemy.type == "BOSS" else 18 if dead_enemy.elite else 3 + (2 if dead_enemy.type == "ARCHER" else 0), "phase":randf() * TAU})
		if dead_enemy.type == "BOSS":
			boss_active = false
			boss_hazards.clear()
			bosses_defeated += 1
			if game_mode == "arcade": campaign_boss_defeated = true
			xp_orbs.append({"position": dead_enemy.position, "value": 70.0, "phase": randf() * TAU})
			loot_drops.append({"position": dead_enemy.position, "item": randi_range(2, 7), "phase": randf() * TAU})
			stage_notice = "THE ANCIENT WARDEN FALLS · RELIC CLAIMED"
			notice_timer = 4.0
			if game_mode == "arcade": try_complete_campaign_stage()
		elif dead_enemy.type == "MINIBOSS":
			miniboss_active = false
			miniboss_defeated = true
			add_banked_coins(18)
			xp_orbs.append({"position":dead_enemy.position, "value":36.0, "phase":randf() * TAU})
			challenge_choices.clear()
			for reward in CHALLENGE_REWARDS: challenge_choices.append(reward.duplicate(true))
			selected_special_reward = -1
			mode = "challenge_reward"
			stage_notice = "ASHEN KNIGHT FALLS · +18 PERMANENT COINS"
			notice_timer = 3.0
		elif dead_enemy.type == "TOTEM_GUARDIAN":
			guardian_defeated = true
			chest_ready = true
			stage_notice = "TOTEM GUARDIAN SHATTERED · CHEST UNLOCKED"
			notice_timer = 3.0
		elif dead_enemy.elite:
			elites_defeated += 1
			xp_orbs.append({"position": dead_enemy.position, "value": 18.0, "phase": randf() * TAU})
		else:
			xp_orbs.append({"position": dead_enemy.position, "value": 9.0 if dead_enemy.type == "WOLF" else 7.0, "phase": randf() * TAU})
		if dead_enemy.type != "BOSS" and dead_enemy.type != "MINIBOSS" and dead_enemy.type != "TOTEM_GUARDIAN" and randf() < (0.24 if not dead_enemy.elite else 0.65):
			var item_index := randi_range(0, 5)
			if level >= 5 and randf() < 0.12: item_index = 6
			if level >= 10 and randf() < 0.025: item_index = 7
			loot_drops.append({"position": dead_enemy.position + Vector2(12, 0), "item": item_index, "phase": randf() * TAU})
		if dead_enemy.type != "BOSS" and dead_enemy.type != "MINIBOSS" and dead_enemy.type != "TOTEM_GUARDIAN" and game_mode == "arcade":
			campaign_kills += 1
			if campaign_kills >= campaign_target and not boss_active: spawn_boss()
		if enemies.size() < enemy_limit() and not (game_mode == "arcade" and campaign_kills >= campaign_target): spawn_timer = minf(spawn_timer, 0.8)

func complete_campaign_stage() -> void:
	if campaign_kills < campaign_target or boss_active or not campaign_boss_defeated: return
	add_gold(45 + campaign_stage * 3)
	score += 500 + campaign_stage * 50
	update_high_score()
	if campaign_stage >= 50:
		mode = "victory"
		temporary_weapon_id = ""
		stage_notice = "ETERNIA REMEMBERS YOUR NAME"
		return
	campaign_stage += 1
	campaign_kills = 0
	campaign_target = 10 + campaign_stage * 2
	campaign_boss_defeated = false
	boss_active = false
	enemies.clear()
	enemy_shots.clear()
	spawn_level_chest()
	stage_notice = "STAGE %02d · %d ENEMIES" % [campaign_stage, campaign_target]
	notice_timer = 4.0
	spawn_timer = 1.1

func try_complete_campaign_stage() -> void:
	if game_mode != "arcade" or campaign_kills < campaign_target or boss_active or not campaign_boss_defeated: return
	complete_campaign_stage()

func advance_survival_wave() -> void:
	survival_wave += 1
	spawn_level_chest()
	wave_remaining_spawns = 5 + int(floor(float(survival_wave - 1) * 0.8))
	wave_elite_pending = survival_wave % 5 == 0
	spawn_timer = 0.9
	stage_notice = "WAVE %d" % survival_wave
	notice_timer = 2.8
	if survival_wave % 10 == 0 and not boss_active: spawn_boss()

func enemy_limit() -> int:
	if game_mode != "survival": return 14
	return mini(30, 8 + int(floor(float(survival_wave - 1) * 0.68)))

func spawn_interval() -> float:
	if game_mode != "survival": return maxf(0.72, 3.2 - elapsed * 0.012)
	return maxf(0.52, 4.2 - float(survival_wave - 1) * 0.14)

func survival_threat() -> String:
	if survival_wave <= 3: return "EASY"
	if survival_wave <= 8: return "RISING"
	if survival_wave <= 15: return "HARD"
	if survival_wave <= 25: return "BRUTAL"
	return "NIGHTMARE"

func spawn_boss() -> void:
	if boss_active: return
	boss_active = true
	var stage_scale := float(campaign_stage) if game_mode == "arcade" else float(survival_wave)
	var enhanced := game_mode == "arcade" and campaign_stage % 5 == 0
	var hp := (620.0 + stage_scale * 35.0) * (1.55 if enhanced else 1.0)
	var attack := (27.0 + stage_scale * 0.75) * (1.35 if enhanced else 1.0)
	var boss_spawn_position := hero_position + Vector2(330, 0)
	enemies.append({"id":next_enemy_id, "position":boss_spawn_position, "hp":hp, "max_hp":hp, "speed":68.0 + stage_scale * 0.45 + (14.0 if enhanced else 0.0), "attack":attack, "cooldown":0.0, "phase":0.0, "type":"BOSS", "elite":false, "enhanced":enhanced, "windup":0.0, "target":hero_position, "attack_radius":130.0, "pattern":0, "slow_timer":0.0})
	next_enemy_id += 1
	stage_notice = "ENHANCED ANCIENT WARDEN · STAGE %02d" % campaign_stage if enhanced else "THE ANCIENT WARDEN · STAGE %02d" % campaign_stage if game_mode == "arcade" else "THE ANCIENT WARDEN APPROACHES"
	notice_timer = 4.0
	boss_warning_text = "ENHANCED WARDEN · STAGE %02d" % campaign_stage if enhanced else "THE ANCIENT WARDEN · STAGE %02d" % campaign_stage if game_mode == "arcade" else "ANCIENT WARDEN · WAVE %d" % survival_wave
	boss_warning_timer = 3.4
	attacks.append({"position":boss_spawn_position, "time":1.25, "kind":"boss_arrival", "color":Color("d87987"), "radius":150.0})
	camera_shake_timer = maxf(camera_shake_timer, 0.35)
	camera_shake_offset = Vector2(randf_range(-7.0, 7.0), randf_range(-5.0, 5.0))

func spawn_level_chest() -> void:
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var candidate := hero_position + Vector2.RIGHT * 520.0
	for attempt in range(18):
		var angle := rng.randf_range(0.0, TAU)
		var distance := rng.randf_range(430.0, 660.0)
		candidate = hero_position + Vector2.from_angle(angle) * distance
		candidate.x = clampf(candidate.x, 180.0, WORLD_SIZE.x - 180.0)
		candidate.y = clampf(candidate.y, 180.0, WORLD_SIZE.y - 180.0)
		var blocked := false
		for obstacle in obstacles:
			if candidate.distance_to(obstacle.position) < obstacle.radius + 80.0:
				blocked = true
				break
		if not blocked: break
	chest_position = candidate
	chest_present = true
	chest_opened = false
	chest_ready = false
	guardian_started = false
	guardian_defeated = false
	guardian_enemy_id = -1
	chest_choices.clear()
	miniboss_present = true
	miniboss_started = false
	miniboss_defeated = false
	miniboss_reward_claimed = false
	miniboss_active = false
	miniboss_enemy_id = -1
	spawn_level_miniboss(rng)
	spawn_traveling_merchant(rng)

func challenge_interaction_available() -> bool:
	return mode == "playing" and tutorial_remaining <= 0.0 and (chest_interaction_available() or miniboss_interaction_available() or merchant_interaction_available())

func merchant_interaction_available() -> bool:
	return merchant_present and not merchant_purchased and mode == "playing" and tutorial_remaining <= 0.0 and hero_position.distance_to(merchant_position) <= 155.0

func spawn_traveling_merchant(rng: RandomNumberGenerator) -> void:
	merchant_present = true
	merchant_purchased = false
	merchant_stock.clear()
	var available: Array[String] = []
	for weapon in WEAPON_BLUEPRINTS:
		var weapon_id := str(weapon.id)
		if unlocked_weapon_blueprints.has(weapon_id) and weapon_id != starting_weapon_id: available.append(weapon_id)
	available.shuffle()
	for i in range(mini(3, available.size())): merchant_stock.append(available[i])
	var candidate := hero_position + Vector2.RIGHT * 460.0
	for attempt in range(20):
		candidate = hero_position + Vector2.from_angle(rng.randf_range(0.0, TAU)) * rng.randf_range(470.0, 700.0)
		candidate.x = clampf(candidate.x, 180.0, WORLD_SIZE.x - 180.0)
		candidate.y = clampf(candidate.y, 180.0, WORLD_SIZE.y - 180.0)
		var blocked := false
		for obstacle in obstacles:
			if candidate.distance_to(obstacle.position) < obstacle.radius + 82.0: blocked = true; break
		if not blocked and candidate.distance_to(chest_position) > 240.0 and candidate.distance_to(miniboss_position) > 240.0: break
	merchant_position = candidate

func chest_interaction_available() -> bool:
	return chest_present and not chest_opened and (not guardian_started or guardian_defeated) and hero_position.distance_to(chest_position) <= 145.0

func miniboss_interaction_available() -> bool:
	return miniboss_present and not miniboss_reward_claimed and (not miniboss_started or miniboss_defeated) and hero_position.distance_to(miniboss_position) <= 145.0

func interact_with_challenge() -> void:
	if merchant_interaction_available():
		open_merchant()
		return
	if not challenge_interaction_available(): return
	var near_miniboss := miniboss_interaction_available()
	var near_chest := chest_interaction_available()
	if near_miniboss and (not near_chest or hero_position.distance_to(miniboss_position) <= hero_position.distance_to(chest_position)):
		if not miniboss_started:
			start_miniboss_trial()
		elif miniboss_defeated and not miniboss_reward_claimed:
			challenge_choices.clear()
			for reward in CHALLENGE_REWARDS: challenge_choices.append(reward.duplicate(true))
			mode = "challenge_reward"
		return
	if not guardian_started:
		start_totem_trial()
	elif guardian_defeated and chest_ready and not chest_opened:
		chest_choices.clear()
		for reward in CHEST_REWARDS: chest_choices.append(reward.duplicate(true))
		var all_relics_claimed := true
		for reward in chest_choices:
			if not is_run_power_owned(str(reward.kind)):
				all_relics_claimed = false
				break
		if all_relics_claimed:
			chest_choices.append({"title":"CACHE COINS", "description":"Every relic is claimed. Take 100 bonus coins instead.", "kind":"chest_currency", "color":Color("f1ce78")})
		selected_special_reward = -1
		mode = "chest_reward"

func open_merchant() -> void:
	if not merchant_interaction_available(): return
	weapon_selection = 0
	mode = "merchant"
	stop_manual_fire()
	queue_redraw()

func buy_merchant_weapon(index: int) -> void:
	if index < 0 or index >= merchant_stock.size(): return
	var weapon := weapon_definition(merchant_stock[index])
	if weapon.is_empty(): return
	var price := int(weapon.shop_cost)
	if gold < price:
		stage_notice = "NOT ENOUGH RUN COINS · NEED %d" % price
		notice_timer = 2.2
		return
	gold -= price
	temporary_weapon_id = str(weapon.id)
	merchant_purchased = true
	merchant_present = false
	stage_notice = "%s EQUIPPED · EXPIRES AFTER THIS RUN" % weapon.name
	notice_timer = 3.0
	mode = "playing"
	queue_redraw()

func spawn_level_miniboss(rng: RandomNumberGenerator) -> void:
	var candidate := hero_position + Vector2.LEFT * 540.0
	for attempt in range(24):
		var angle := rng.randf_range(0.0, TAU)
		var distance := rng.randf_range(470.0, 720.0)
		candidate = hero_position + Vector2.from_angle(angle) * distance
		candidate.x = clampf(candidate.x, 220.0, WORLD_SIZE.x - 220.0)
		candidate.y = clampf(candidate.y, 220.0, WORLD_SIZE.y - 220.0)
		var blocked := candidate.distance_to(chest_position) < 820.0
		for obstacle in obstacles:
			if candidate.distance_to(obstacle.position) < obstacle.radius + 95.0:
				blocked = true
				break
		if not blocked: break
	miniboss_position = candidate

func start_miniboss_trial() -> void:
	miniboss_started = true
	miniboss_active = true
	var stage_scale := float(campaign_stage) if game_mode == "arcade" else float(survival_wave)
	var hp := 560.0 + stage_scale * 100.0
	miniboss_enemy_id = next_enemy_id
	enemies.append({"id":next_enemy_id, "position":miniboss_position + Vector2(44, 0), "hp":hp, "max_hp":hp, "speed":84.0 + stage_scale * 0.35, "attack":20.0 + stage_scale * 1.25, "cooldown":0.0, "phase":0.0, "type":"MINIBOSS", "elite":true, "windup":0.0, "target":hero_position, "attack_radius":104.0, "pattern":0, "slow_timer":0.0})
	next_enemy_id += 1
	stage_notice = "THE ASHEN KNIGHT AWAKENS"
	notice_timer = 4.0

func start_totem_trial() -> void:
	guardian_started = true
	var stage_scale := float(campaign_stage) if game_mode == "arcade" else float(survival_wave)
	var hp := 420.0 + stage_scale * 95.0
	guardian_enemy_id = next_enemy_id
	enemies.append({"id":next_enemy_id, "position":chest_position + Vector2(54, 0), "hp":hp, "max_hp":hp, "speed":0.0, "attack":12.0 + stage_scale * 1.1, "cooldown":1.1, "phase":0.0, "type":"TOTEM_GUARDIAN", "elite":true, "windup":0.0, "slow_timer":0.0, "frost_stacks":0})
	next_enemy_id += 1
	stage_notice = "TOTEM GUARDIAN · BREAK THE WARD TO OPEN THE CHEST"
	notice_timer = 4.0

func choose_special_reward(index: int) -> void:
	var choice_count := challenge_choices.size() if mode == "challenge_reward" else chest_choices.size() if mode == "chest_reward" else 0
	if index < 0 or index >= choice_count: return
	var reward: Dictionary = challenge_choices[index] if mode == "challenge_reward" else chest_choices[index]
	if is_run_power_owned(str(reward.kind)): return
	selected_special_reward = index
	queue_redraw()

func move_special_selection(direction: int) -> void:
	var choice_count := challenge_choices.size() if mode == "challenge_reward" else chest_choices.size() if mode == "chest_reward" else 0
	if choice_count <= 0: return
	for _step in range(choice_count):
		selected_special_reward = posmod(selected_special_reward + direction, choice_count)
		var reward: Dictionary = challenge_choices[selected_special_reward] if mode == "challenge_reward" else chest_choices[selected_special_reward]
		if not is_run_power_owned(str(reward.kind)): break
	queue_redraw()

func confirm_special_reward() -> void:
	if mode == "challenge_reward":
		if selected_special_reward < 0 or selected_special_reward >= challenge_choices.size(): return
		var chosen: Dictionary = challenge_choices[selected_special_reward]
		if is_run_power_owned(str(chosen.kind)): return
		apply_challenge_reward(chosen)
		mark_run_power_owned(str(chosen.kind))
		challenge_choices.clear()
		selected_special_reward = -1
		miniboss_reward_claimed = true
		mode = "playing"
		if game_mode == "arcade" and campaign_kills >= campaign_target and not boss_active: try_complete_campaign_stage()
	elif mode == "chest_reward":
		if selected_special_reward < 0 or selected_special_reward >= chest_choices.size(): return
		var chosen: Dictionary = chest_choices[selected_special_reward]
		if is_run_power_owned(str(chosen.kind)): return
		apply_chest_reward(chosen)
		mark_run_power_owned(str(chosen.kind))
		chest_choices.clear()
		selected_special_reward = -1
		chest_opened = true
		mode = "playing"
		stage_notice = "CACHE CLAIMED · TOTEM GUARDIAN DEFEATED"
		notice_timer = 3.0
		if game_mode == "arcade" and campaign_kills >= campaign_target and not boss_active: complete_campaign_stage()
	queue_redraw()

func apply_challenge_reward(reward: Dictionary) -> void:
	match str(reward.kind):
		"ascension": weapon_ascended = true
		"avatar": avatar_unlocked = true
		"rune":
			permanent_runes += 1
			save_progression()
		"currency": add_banked_coins(500)
	stage_notice = "%s CLAIMED" % str(reward.title)
	notice_timer = 3.0

func is_run_power_owned(key: String) -> bool:
	if key in ["rune", "currency", "chest_currency"]: return false
	return bool(owned_run_powers.get(key, false))

func mark_run_power_owned(key: String) -> void:
	if key in ["rune", "currency", "chest_currency"]: return
	owned_run_powers[key] = true

func apply_chest_reward(reward: Dictionary) -> void:
	match str(reward.kind):
		"familiar": familiar_active = true
		"frost": frost_infusion = true
		"earthshaper": earthshaper_relic = true
		"chest_currency": add_gold(100)
		"glass_cannon":
			glass_cannon = true
			player_hp = minf(player_hp, player_max_hp())
	stage_notice = "%s AWAKENS" % str(reward.title)
	notice_timer = 3.0

func apply_frost_hit(enemy: Dictionary) -> void:
	if not frost_infusion: return
	enemy.frost_stacks = int(enemy.get("frost_stacks", 0)) + 1
	if int(enemy.frost_stacks) >= 5:
		enemy.frost_stacks = 0
		enemy.freeze_timer = 1.8
		enemy.slow_timer = maxf(float(enemy.get("slow_timer", 0.0)), 4.0)
		attacks.append({"position":enemy.position, "time":0.5, "kind":"freeze", "color":Color("a7efff"), "radius":38.0})
	else:
		enemy.slow_timer = maxf(float(enemy.get("slow_timer", 0.0)), 0.45)

func gear_bonus(stat: String) -> float:
	var total := 0.0
	for slot in equipped:
		var index: int = equipped[slot]
		if index >= 0 and index < inventory.size(): total += float(inventory[index].get(stat, 0.0))
	return total

func player_max_hp() -> float:
	var total := float(HEROES[hero_index].hp) + max_hp_bonus + gear_bonus("health") + float(permanent_nodes[1]) * 10.0
	return total * 0.5 if glass_cannon else total

func add_item(definition_index: int) -> void:
	if definition_index < 0 or definition_index >= ITEM_DEFINITIONS.size(): return
	var item: Dictionary = ITEM_DEFINITIONS[definition_index].duplicate(true)
	item["source_id"] = definition_index
	inventory.append(item)
	if inventory.size() == 1: equipped["Weapon"] = 0

func update_loot(delta: float) -> void:
	for i in range(loot_drops.size() - 1, -1, -1):
		var loot: Dictionary = loot_drops[i]
		var distance: float = hero_position.distance_to(loot.position)
		if distance < 100.0: loot.position = loot.position.move_toward(hero_position, 180.0 * delta)
		if hero_position.distance_to(loot.position) < 25.0:
			add_item(int(loot.item))
			add_gold(12)
			loot_drops.remove_at(i)

func update_coin_drops(delta: float) -> void:
	for i in range(coin_drops.size() - 1, -1, -1):
		var coin: Dictionary = coin_drops[i]
		var distance := hero_position.distance_to(coin.position)
		if distance < 120.0: coin.position = coin.position.move_toward(hero_position, 225.0 * delta)
		if hero_position.distance_to(coin.position) <= 28.0:
			add_gold(int(coin.amount))
			coin_drops.remove_at(i)

func equip_item(index: int) -> void:
	if index < 0 or index >= inventory.size(): return
	var item: Dictionary = inventory[index]
	var slot: String = item.slot
	var before := gear_bonus("health")
	equipped[slot] = index
	var added_health := gear_bonus("health") - before
	if added_health > 0.0: player_hp += added_health
	player_hp = minf(player_hp, player_max_hp())

func unequip_selected() -> void:
	if inventory_selection < 0 or inventory_selection >= inventory.size(): return
	var slot: String = inventory[inventory_selection].slot
	if int(equipped.get(slot, -1)) == inventory_selection: equipped[slot] = -1
	player_hp = minf(player_hp, player_max_hp())

func spawn_enemy(at_position: Vector2 = Vector2.ZERO, elite: bool = false) -> void:
	if enemies.size() >= enemy_limit(): return
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var p := at_position
	if p == Vector2.ZERO:
		var angle := rng.randf_range(0.0, TAU)
		p = hero_position + Vector2(cos(angle) * rng.randf_range(340, 480), sin(angle) * rng.randf_range(260, 390))
		p.x = clampf(p.x, 70, WORLD_SIZE.x - 70)
		p.y = clampf(p.y, 70, WORLD_SIZE.y - 70)
	var kind: String
	var pressure := float(maxi(0, survival_wave - 1)) if game_mode == "survival" else float(maxi(0, campaign_stage - 1))
	var roll := rng.randf()
	if roll < minf(0.30, 0.08 + pressure * 0.008): kind = "ARCHER"
	elif roll < minf(0.48, 0.16 + pressure * 0.01): kind = "LASER"
	else: kind = ["GHOUL", "BRUTE", "HOUND"][rng.randi_range(0, 2)]
	var hp := 68.0
	var speed := 66.0
	var attack := 9.0
	if kind == "BRUTE": hp = 125.0; speed = 48.0; attack = 18.0
	elif kind == "HOUND": hp = 52.0; speed = 138.0; attack = 11.0
	elif kind == "ARCHER": hp = 58.0; speed = 52.0; attack = 12.0
	elif kind == "LASER": hp = 82.0; speed = 42.0; attack = 22.0
	var scale := 1.0 + floorf(elapsed / 75.0) * 0.12
	var hp_multiplier := scale
	var damage_multiplier := scale
	if game_mode == "survival":
		var waves := float(survival_wave - 1)
		hp_multiplier *= 1.0 + waves * 0.075 + waves * waves * 0.0025
		damage_multiplier *= 1.0 + waves * 0.045 + waves * waves * 0.001
	else:
		hp_multiplier += float(campaign_stage - 1) * 0.035
		damage_multiplier += float(campaign_stage - 1) * 0.035
	if elite: hp *= 2.4; attack *= 1.65; speed *= 1.18
	var initial_cooldown := rng.randf_range(0.7, 1.4) if kind == "ARCHER" else 1.6 if kind == "LASER" else 0.0
	enemies.append({"id":next_enemy_id, "position": p, "hp": hp * hp_multiplier, "max_hp": hp * hp_multiplier, "speed": speed + elapsed * 0.025 + float(maxi(0, survival_wave - 1)) * 1.4, "attack": attack * damage_multiplier, "cooldown": initial_cooldown, "phase": rng.randf_range(0.0, TAU), "type": kind, "elite": elite, "slow_timer":0.0, "laser_windup":0.0, "laser_start":p, "laser_end":p})
	next_enemy_id += 1

func update_xp_orbs(delta: float) -> void:
	for i in range(xp_orbs.size() - 1, -1, -1):
		var orb: Dictionary = xp_orbs[i]
		var distance: float = hero_position.distance_to(orb.position)
		if distance < 135.0:
			orb.position = orb.position.move_toward(hero_position, (160.0 + (135.0 - distance) * 3.0) * delta)
		if hero_position.distance_to(orb.position) < 24.0:
			xp += float(orb.value)
			ultimate_charge = minf(100.0, ultimate_charge + float(orb.value) * 0.55)
			xp_orbs.remove_at(i)
			while xp >= xp_to_next:
				xp -= xp_to_next
				level += 1
				xp_to_next = 30.0 + float(level - 1) * 19.0
				player_hp = minf(player_max_hp(), player_hp + 5.0)
				var rank := mini(4, int(floor(float(level) / 3.0)))
				if rank > ultimate_rank:
					ultimate_rank = rank
					ultimate_unlocks = 1
					stage_notice = ("ULTIMATE UNLOCKED · %s" % HEROES[hero_index].ultimate) if rank == 1 else ("ULTIMATE RANK %d · POWER INCREASED" % rank)
					notice_timer = 4.0

func add_ultimate_charge(amount: float) -> void:
	ultimate_charge = minf(100.0, ultimate_charge + amount)

func ultimate_touch_index() -> int:
	return (4 if hero_index == 6 else 3) + (1 if has_relic_dodge() else 0)

func avatar_touch_index() -> int:
	return ultimate_touch_index() + ultimate_unlocks

func interact_touch_index() -> int:
	return ultimate_touch_index() + ultimate_unlocks + (1 if avatar_unlocked else 0)

func handle_ultimate_touch(position: Vector2, viewport: Vector2) -> bool:
	if ultimate_unlocks <= 0: return false
	if position.distance_to(touch_hud_center(ultimate_touch_index(), viewport)) >= 35.0 * touch_scale(viewport): return false
	if ultimate_charge >= 100.0: activate_ultimate()
	return true

func activate_avatar() -> void:
	if mode != "playing" or tutorial_remaining > 0.0 or not avatar_unlocked or avatar_charge < 100.0 or avatar_timer > 0.0: return
	avatar_charge = 0.0
	avatar_timer = 15.0
	invulnerability = maxf(invulnerability, 15.0)
	spawn_cast_effect("ultimate_cast", hero_position, Color("f3b765"), 190.0, 4)
	attacks.append({"position":hero_position, "time":1.1, "kind":"colossus", "color":Color("f3b765"), "radius":110.0})

func avatar_melee_attack() -> void:
	avatar_attack_cooldown = 0.42
	var direction := facing.normalized()
	if direction.length_squared() < 0.01: direction = Vector2.DOWN
	var center := hero_position + direction * 78.0
	attacks.append({"position":center, "time":0.32, "kind":"colossus_hit", "color":Color("f3b765"), "radius":108.0})
	for index in range(enemies.size() - 1, -1, -1):
		var foe: Dictionary = enemies[index]
		if foe.position.distance_to(center) <= 112.0:
			foe.hp = float(foe.hp) - 52.0 + attack_bonus
			var knockback: Vector2 = (foe.position - center).normalized()
			if knockback.length_squared() < 0.01: knockback = Vector2.RIGHT
			foe.position += knockback * 78.0
			resolve_enemy(index)

func activate_ultimate() -> void:
	if mode != "playing" or tutorial_remaining > 0.0 or ultimate_unlocks <= 0 or ultimate_charge < 100.0: return
	ultimate_charge = 0.0
	play_game_sound("ultimate_%d" % hero_index, 0.82)
	var rank_scale := 1.0 + float(maxi(0, ultimate_rank - 1)) * 0.25
	var tint: Color = HEROES[hero_index].color
	var direction := facing.normalized()
	if direction.length_squared() < 0.01: direction = Vector2.DOWN
	spawn_cast_effect("ultimate_cast", hero_position, tint, 300.0, hero_index)
	match hero_index:
		0:
			attacks.append({"position":hero_position + direction * 100.0, "time":1.1, "kind":"ranger_barrage", "color":tint, "radius":240.0})
			for i in range(enemies.size() - 1, -1, -1):
				var foe: Dictionary = enemies[i]
				var offset: Vector2 = foe.position - hero_position
				if offset.length() <= 620.0 and (offset.length() < 1.0 or direction.dot(offset.normalized()) > 0.45):
					foe.hp = float(foe.hp) - 150.0 * rank_scale
					resolve_enemy(i)
		1:
			player_hp = minf(player_max_hp(), player_hp + player_max_hp() * 0.45)
			invulnerability = maxf(invulnerability, 3.0 + float(ultimate_rank) * 0.4)
			apply_area_damage(hero_position, 270.0, 90.0 * rank_scale)
			attacks.append({"position":hero_position, "time":1.2, "kind":"sanctuary", "color":tint, "radius":270.0})
		2:
			apply_area_damage(hero_position, 450.0, 190.0 * rank_scale)
			attacks.append({"position":hero_position, "time":1.35, "kind":"inferno", "color":tint, "radius":450.0})
		3:
			var start := hero_position
			var finish := hero_position + direction * 380.0
			hero_position = Vector2(clampf(finish.x, 80.0, WORLD_SIZE.x - 80.0), clampf(finish.y, 80.0, WORLD_SIZE.y - 80.0))
			invulnerability = maxf(invulnerability, 1.5)
			for i in range(enemies.size() - 1, -1, -1):
				if point_segment_distance(enemies[i].position, start, finish) < 100.0:
					enemies[i].hp = float(enemies[i].hp) - 175.0 * rank_scale
					resolve_enemy(i)
			attacks.append({"position":(start + finish) * 0.5, "time":1.0, "kind":"rogue_execution", "color":tint, "radius":210.0})
		4:
			apply_area_damage(hero_position, 350.0, 165.0 * rank_scale)
			for foe in enemies:
				if foe.position.distance_to(hero_position) <= 350.0: foe.slow_timer = maxf(float(foe.get("slow_timer", 0.0)), 3.0)
			for i in range(8):
				var angle := TAU * float(i) / 8.0
				stone_pillars.append({"position":hero_position + Vector2.from_angle(angle) * 190.0, "hp":90.0, "radius":28.0, "time":9.0})
			attacks.append({"position":hero_position, "time":1.3, "kind":"cataclysm", "color":tint, "radius":350.0})
		5:
			for i in range(8):
				var angle := TAU * float(i) / 8.0
				minions.append({"position":hero_position + Vector2.from_angle(angle) * 45.0, "time":30.0, "cooldown":0.2, "damage":26.0 * rank_scale, "ultimate_minion":true})
			attacks.append({"position":hero_position, "time":1.1, "kind":"necromancer_rise", "color":tint, "radius":260.0})
		6:
			var target_index := nearest_enemy(hero_position, 700.0)
			var center: Vector2 = enemies[target_index].position if target_index >= 0 else hero_position
			for i in range(enemies.size() - 1, -1, -1):
				if enemies[i].position.distance_to(center) <= 300.0:
					enemies[i].position = enemies[i].position.move_toward(center, 180.0)
					enemies[i].hp = float(enemies[i].hp) - 240.0 * rank_scale
					resolve_enemy(i)
			attacks.append({"position":center, "time":1.45, "kind":"singularity", "color":tint, "radius":300.0})
	queue_redraw()

func select_ultimate(index: int) -> void:
	if index != 0 or ultimate_unlocks <= 0: return
	selected_ultimate = 0
	if ultimate_charge >= 100.0: activate_ultimate()

func update_ultimate_effects(delta: float) -> void:
	if overload_timer > 0.0:
		attack_cooldown = minf(attack_cooldown, 0.025)
	if phantom_wall.is_empty(): return
	phantom_wall.time = float(phantom_wall.time) - delta
	phantom_wall.tick = float(phantom_wall.tick) - delta
	var direction: Vector2 = phantom_wall.direction
	phantom_wall.position += direction * 72.0 * delta
	var start: Vector2 = phantom_wall.position - Vector2(-direction.y, direction.x) * 155.0
	var finish: Vector2 = phantom_wall.position + Vector2(-direction.y, direction.x) * 155.0
	if float(phantom_wall.tick) <= 0.0:
		phantom_wall.tick = 0.28
		for index in range(enemies.size() - 1, -1, -1):
			if point_segment_distance(enemies[index].position, start, finish) < 64.0:
				enemies[index].position += direction * 56.0
				enemies[index].hp = float(enemies[index].hp) - 18.0
				resolve_enemy(index)
	if float(phantom_wall.time) <= 0.0: phantom_wall.clear()

func update_familiar(delta: float) -> void:
	if not familiar_active or familiar_cooldown > 0.0: return
	var target_index := nearest_enemy(hero_position, 520.0)
	if target_index < 0: return
	var target: Dictionary = enemies[target_index]
	var start := hero_position + Vector2(cos(time * 2.0), sin(time * 2.0)) * 34.0
	projectiles.append({"position":start, "target_id":int(target.id), "speed":400.0, "damage":17.0 * (1.0 + float(permanent_nodes[0]) * 0.05), "fragments":0, "size":2.2, "color":Color("9ee9df"), "hero_type":-1, "familiar":true})
	familiar_cooldown = 0.9

func load_high_score() -> void:
	var records := ConfigFile.new()
	arcade_high_score = 0
	survival_high_score = 0
	if records.load(profile_data_path()) == OK:
		var legacy_best := maxi(0, int(records.get_value("records", "high_score", 0)))
		arcade_high_score = maxi(legacy_best, int(records.get_value("records", "arcade_high_score", 0)))
		survival_high_score = maxi(0, int(records.get_value("records", "survival_high_score", 0)))
	high_score = arcade_high_score

func load_progression() -> void:
	var records := ConfigFile.new()
	if records.load(profile_data_path()) != OK: return
	banked_coins = maxi(0, int(records.get_value("progression", "coins", 0)))
	var stored_blueprints: Variant = records.get_value("progression", "weapon_blueprints", ["crossbow"])
	unlocked_weapon_blueprints = ["crossbow"]
	if stored_blueprints is Array:
		for value in stored_blueprints:
			var stored_id := str(value)
			if not weapon_definition(stored_id).is_empty() and not unlocked_weapon_blueprints.has(stored_id): unlocked_weapon_blueprints.append(stored_id)
	starting_weapon_id = str(records.get_value("progression", "starting_weapon", "crossbow"))
	if not unlocked_weapon_blueprints.has(starting_weapon_id): starting_weapon_id = "crossbow"
	var stored: Variant = records.get_value("progression", "unlocked_heroes", [0, 1])
	unlocked_heroes.clear()
	if stored is Array:
		for value in stored:
			var index := int(value)
			if index >= 0 and index < HEROES.size() and not unlocked_heroes.has(index): unlocked_heroes.append(index)
	if not unlocked_heroes.has(0): unlocked_heroes.append(0)
	if not unlocked_heroes.has(1): unlocked_heroes.append(1)
	permanent_runes = maxi(0, int(records.get_value("progression", "rune_shards", 0)))
	var stored_nodes: Variant = records.get_value("progression", "permanent_nodes", [0, 0, 0])
	permanent_nodes = [0, 0, 0]
	if stored_nodes is Array:
		for i in range(mini(3, stored_nodes.size())): permanent_nodes[i] = clampi(int(stored_nodes[i]), 0, 5)
	if not unlocked_heroes.has(hero_index): hero_index = 0

func save_progression() -> void:
	var records := ConfigFile.new()
	var load_error := records.load(profile_data_path())
	if load_error != OK and load_error != ERR_FILE_NOT_FOUND:
		push_warning("Could not read progression data; preserving the current session.")
		return
	records.set_value("progression", "coins", banked_coins)
	records.set_value("progression", "weapon_blueprints", unlocked_weapon_blueprints)
	records.set_value("progression", "starting_weapon", starting_weapon_id)
	records.set_value("progression", "unlocked_heroes", unlocked_heroes)
	records.set_value("progression", "rune_shards", permanent_runes)
	records.set_value("progression", "permanent_nodes", permanent_nodes)
	var save_error := records.save(profile_data_path())
	if save_error != OK: push_warning("Could not save hero and coin progression.")

func add_gold(amount: int) -> void:
	if amount <= 0: return
	gold += amount

func add_banked_coins(amount: int) -> void:
	if amount <= 0: return
	banked_coins += amount
	save_progression()

func weapon_definition(weapon_id: String) -> Dictionary:
	for weapon in WEAPON_BLUEPRINTS:
		if str(weapon.id) == weapon_id: return weapon
	return {}

func equipped_weapon() -> Dictionary:
	return weapon_definition(temporary_weapon_id if not temporary_weapon_id.is_empty() else starting_weapon_id)

func unlock_or_equip_blueprint(index: int) -> void:
	if index < 0 or index >= WEAPON_BLUEPRINTS.size(): return
	var weapon: Dictionary = WEAPON_BLUEPRINTS[index]
	var weapon_id := str(weapon.id)
	if unlocked_weapon_blueprints.has(weapon_id):
		starting_weapon_id = weapon_id
		save_progression()
		return
	var price := int(weapon.blueprint_cost)
	if banked_coins < price:
		stage_notice = "NOT ENOUGH PERMANENT COINS · NEED %d" % price
		notice_timer = 2.5
		return
	banked_coins -= price
	unlocked_weapon_blueprints.append(weapon_id)
	starting_weapon_id = weapon_id
	save_progression()
	queue_redraw()

func select_or_buy_hero() -> void:
	if unlocked_heroes.has(hero_index):
		start_game()
		return
	var price := int(HEROES[hero_index].price)
	if banked_coins < price:
		show_insufficient_coins = true
		queue_redraw()
		return
	banked_coins -= price
	unlocked_heroes.append(hero_index)
	save_progression()

func purchase_rune_node(index: int) -> void:
	if index < 0 or index >= permanent_nodes.size() or permanent_runes <= 0 or permanent_nodes[index] >= 5: return
	permanent_runes -= 1
	permanent_nodes[index] += 1
	save_progression()
	queue_redraw()

func save_high_score() -> void:
	var records := ConfigFile.new()
	var load_error := records.load(profile_data_path())
	if load_error != OK and load_error != ERR_FILE_NOT_FOUND:
		push_warning("Could not read the record file; creating a fresh record.")
	records.set_value("records", "high_score", maxi(arcade_high_score, survival_high_score))
	records.set_value("records", "arcade_high_score", arcade_high_score)
	records.set_value("records", "survival_high_score", survival_high_score)
	var save_error := records.save(profile_data_path())
	if save_error != OK: push_warning("Could not save the high score.")

func update_high_score() -> void:
	if score <= high_score: return
	high_score = score
	if game_mode == "survival": survival_high_score = score
	else: arcade_high_score = score
	save_high_score()

func record_high_score() -> void:
	update_high_score()

func draw_hero_select(viewport: Vector2) -> void:
	var compact_landscape := viewport.x >= 760.0 and viewport.y < 560.0
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("10121b", 0.42))
	draw_button(back_button_rect(viewport), "BACK")
	var center := viewport.x * 0.5
	draw_string(ThemeDB.fallback_font, Vector2(center - 280, 35 if compact_landscape else 66), "CHOOSE YOUR CHAMPION", HORIZONTAL_ALIGNMENT_CENTER, 560, 18 if compact_landscape else 27, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2(center - 210, 52 if compact_landscape else 91), "UNLOCK NEW POWERS WITH THE COINS YOU EARN", HORIZONTAL_ALIGNMENT_CENTER, 420, 8 if compact_landscape else 11, COLORS.muted)
	draw_string(ThemeDB.fallback_font, Vector2(viewport.x - 236, 33), "PURSE  %d COINS" % banked_coins, HORIZONTAL_ALIGNMENT_RIGHT, 210, 13, COLORS.gold)
	if viewport.x < 760.0:
		for i in range(HEROES.size()):
			var hero: Dictionary = HEROES[i]
			var rect := hero_card_rect(i, viewport)
			var active: bool = i == hero_index
			var owned := unlocked_heroes.has(i)
			draw_rect(rect, Color("b18c50") if active else Color("343943"))
			draw_rect(rect.grow(-3), Color("191c24", 0.94) if owned else Color("12141b", 0.94))
			draw_hero_icon(rect.position + Vector2(24, 23), hero, 14.0)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(45, 22), hero.name, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 52, 11, COLORS.cream if owned else COLORS.muted)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(10, 45), "%d HP  ·  %d ATK" % [hero.hp, int(hero.damage)], HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 18, 9, COLORS.cream)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(10, 64), "OWNED" if owned else "%d COINS" % int(hero.price), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 18, 9, COLORS.gold if owned else Color("d5b971"))
		var chosen_mobile: Dictionary = HEROES[hero_index]
		draw_string(ThemeDB.fallback_font, Vector2(14, viewport.y * 0.735), chosen_mobile.ability, HORIZONTAL_ALIGNMENT_CENTER, viewport.x - 28, 10, COLORS.cream)
		var action_label := "BEGIN JOURNEY" if unlocked_heroes.has(hero_index) else "UNLOCK · %d COINS" % int(chosen_mobile.price)
		draw_button(hero_action_rect(viewport), action_label, true)
		draw_string(ThemeDB.fallback_font, Vector2(center - 180, viewport.y - 13), "TAP A HERO  ·  Q USES ABILITY", HORIZONTAL_ALIGNMENT_CENTER, 360, 9, COLORS.muted)
		if show_insufficient_coins: draw_insufficient_coins_popup(viewport)
		return
	for i in range(HEROES.size()):
		var hero: Dictionary = HEROES[i]
		var rect := hero_card_rect(i, viewport)
		var active: bool = i == hero_index
		var owned := unlocked_heroes.has(i)
		draw_rect(rect, Color("b18c50") if active else Color("41434b"))
		draw_rect(rect.grow(-3), Color("191c24", 0.95) if owned else Color("11141b", 0.95))
		if compact_landscape:
			draw_hero_icon(rect.position + Vector2(17, rect.size.y * 0.5), hero, 10.0)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(32, 17), hero.name, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 38, 9, COLORS.cream if owned else COLORS.muted)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(32, 33), "%d HP  ·  %d ATK" % [hero.hp, int(hero.damage)], HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 38, 7, COLORS.gold if owned else Color("d5b971"))
			continue
		draw_hero_icon(rect.position + Vector2(35, 38), hero, 26.0)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(72, 33), hero.name, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 82, 14, COLORS.cream if owned else COLORS.muted)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(72, 53), hero.role, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 82, 9, hero.color)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(12, 92), "HP %d  ·  DMG %d  ·  SPD %d" % [hero.hp, int(hero.damage), int(hero.speed)], HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 24, 10, COLORS.cream)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(12, 112), hero.weapon, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 24, 9, COLORS.muted)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(12, 140), "OWNED" if owned else "%d COINS" % int(hero.price), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 24, 10, COLORS.gold if owned else Color("d5b971"))
	var chosen: Dictionary = HEROES[hero_index]
	var detail_height := 66.0 if compact_landscape else 68.0
	var detail_y := maxf(hero_card_rect(4, viewport).end.y + 8.0, hero_action_rect(viewport).position.y - detail_height - 10.0) if compact_landscape else maxf(hero_card_rect(4, viewport).end.y + 10.0, viewport.y * 0.70)
	draw_hero_detail_panel(Rect2(Vector2(18.0, detail_y), Vector2(viewport.x - 36.0, detail_height)), chosen, compact_landscape)
	var action_label := "BEGIN JOURNEY" if unlocked_heroes.has(hero_index) else "UNLOCK · %d COINS" % int(chosen.price)
	draw_button(hero_action_rect(viewport), action_label, true)
	if not compact_landscape:
		draw_string(ThemeDB.fallback_font, Vector2(center - 220, viewport.y - 13), "← / → SELECT  ·  ENTER %s  ·  COINS SAVED BETWEEN RUNS" % ("PLAY" if unlocked_heroes.has(hero_index) else "UNLOCK"), HORIZONTAL_ALIGNMENT_CENTER, 440, 9, COLORS.muted)
	if show_insufficient_coins: draw_insufficient_coins_popup(viewport)

func draw_hero_detail_panel(panel: Rect2, chosen: Dictionary, compact: bool) -> void:
	draw_rect(panel.grow(3.0), Color("090b10", 0.72))
	draw_rect(panel, Color("11161e", 0.96))
	draw_rect(panel, Color(chosen.color, 0.82), false, 1.5)
	var accent_width := 4.0 if compact else 5.0
	draw_rect(Rect2(panel.position + Vector2(1, 1), Vector2(accent_width, panel.size.y - 2)), chosen.color)
	var font_size := 8 if compact else 10
	var x := panel.position.x + (12.0 if compact else 18.0)
	var width := panel.size.x - (24.0 if compact else 36.0)
	var row_gap := 15.0 if compact else 17.0
	var y := panel.position.y + (12.0 if compact else 15.0)
	var stat_line := "%s  ·  HP %d  ·  DMG %d  ·  SPD %d" % [chosen.role, int(chosen.hp), int(chosen.damage), int(chosen.speed)]
	draw_string(ThemeDB.fallback_font, Vector2(x, y), stat_line, HORIZONTAL_ALIGNMENT_LEFT, width, font_size, Color(chosen.color).lightened(0.2))
	draw_string(ThemeDB.fallback_font, Vector2(x, y + row_gap), chosen.style, HORIZONTAL_ALIGNMENT_LEFT, width, font_size, COLORS.cream)
	var ability_line := "Q  ABILITY  ·  %s" % chosen.ability
	if chosen.has("secondary"): ability_line += "     E  ·  " + str(chosen.secondary)
	draw_string(ThemeDB.fallback_font, Vector2(x, y + row_gap * 2.0), ability_line, HORIZONTAL_ALIGNMENT_LEFT, width, font_size, chosen.color)
	draw_string(ThemeDB.fallback_font, Vector2(x, y + row_gap * 3.0), "R  ULTIMATE  ·  %s (UNLOCKS AT LEVEL 3)" % chosen.ultimate, HORIZONTAL_ALIGNMENT_LEFT, width, font_size - 1, COLORS.gold)

func draw_insufficient_coins_popup(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("05070c", 0.72))
	var popup_size := Vector2(minf(420.0, viewport.x - 36.0), 220.0)
	var popup := Rect2(viewport * 0.5 - popup_size * 0.5, popup_size)
	draw_rect(popup.grow(5), Color("c7a65e"))
	draw_rect(popup, Color("151820", 0.98))
	draw_rect(Rect2(popup.position + Vector2(18, 16), Vector2(popup.size.x - 36, 2)), Color("d9b76b", 0.72))
	draw_string(ThemeDB.fallback_font, popup.position + Vector2(0, 58), "NOT ENOUGH COINS", HORIZONTAL_ALIGNMENT_CENTER, popup.size.x, 21, Color("f0cf83"))
	var price := int(HEROES[hero_index].price)
	draw_string(ThemeDB.fallback_font, popup.position + Vector2(18, 99), "%s costs %d coins. You have %d." % [HEROES[hero_index].name, price, banked_coins], HORIZONTAL_ALIGNMENT_CENTER, popup.size.x - 36, 13, COLORS.cream)
	draw_string(ThemeDB.fallback_font, popup.position + Vector2(18, 127), "Earn coins by defeating villains and clearing stages.", HORIZONTAL_ALIGNMENT_CENTER, popup.size.x - 36, 10, COLORS.muted)
	draw_button(Rect2(Vector2(viewport.x * 0.5 - 78, popup.end.y - 59), Vector2(156, 40)), "GOT IT", true)

func draw_hero_icon(center: Vector2, hero: Dictionary, radius: float) -> void:
	var tint: Color = hero.color
	draw_circle(center + Vector2(0, 2), radius + 3, Color("090b10", 0.8))
	draw_circle(center, radius + 2, tint.darkened(0.68))
	draw_circle(center, radius - 1, tint.darkened(0.25))
	var icon: String = hero.icon
	if icon == "bow":
		draw_arc(center + Vector2(-3, 0), radius * 0.62, -1.25, 1.25, 16, Color("e7dfc6"), maxf(1.5, radius * 0.09))
		draw_line(center + Vector2(2, -radius * 0.6), center + Vector2(2, radius * 0.6), Color("f0e2b5"), maxf(1.5, radius * 0.08))
		draw_line(center + Vector2(-2, 0), center + Vector2(radius * 0.66, 0), Color("f7ebc9"), maxf(1.5, radius * 0.08))
	elif icon == "sun":
		draw_circle(center, radius * 0.34, Color("fff1ba"))
		for ray in range(8):
			var direction := Vector2.from_angle(float(ray) * TAU / 8.0)
			draw_line(center + direction * radius * 0.54, center + direction * radius * 0.78, Color("fff0ad"), maxf(2.0, radius * 0.09))
	elif icon == "flame":
		draw_colored_polygon(PackedVector2Array([center + Vector2(0, -radius * 0.78), center + Vector2(radius * 0.54, -radius * 0.08), center + Vector2(radius * 0.28, radius * 0.65), center + Vector2(-radius * 0.4, radius * 0.58), center + Vector2(-radius * 0.64, 0)]), Color("ffbf65"))
		draw_colored_polygon(PackedVector2Array([center + Vector2(0, -radius * 0.25), center + Vector2(radius * 0.23, radius * 0.35), center + Vector2(-radius * 0.25, radius * 0.35)]), Color("fff0bd"))
	elif icon == "dagger":
		for side in [-1.0, 1.0]:
			var offset := Vector2(side * radius * 0.2, 0)
			draw_colored_polygon(PackedVector2Array([center + offset + Vector2(0, -radius * 0.7), center + offset + Vector2(radius * 0.16, radius * 0.15), center + offset + Vector2(0, radius * 0.34), center + offset + Vector2(-radius * 0.16, radius * 0.15)]), Color("e8e2f2"))
			draw_line(center + offset + Vector2(0, radius * 0.28), center + offset + Vector2(0, radius * 0.7), Color("282334"), maxf(2.0, radius * 0.12))
	elif icon == "stone":
		draw_colored_polygon(PackedVector2Array([center + Vector2(-radius * 0.65, radius * 0.28), center + Vector2(-radius * 0.48, -radius * 0.4), center + Vector2(-radius * 0.04, -radius * 0.68), center + Vector2(radius * 0.48, -radius * 0.36), center + Vector2(radius * 0.66, radius * 0.3), center + Vector2(radius * 0.24, radius * 0.62), center + Vector2(-radius * 0.38, radius * 0.55)]), Color("ddd0ac"))
		draw_line(center + Vector2(-radius * 0.35, 0), center + Vector2(radius * 0.1, -radius * 0.34), Color("988769"), maxf(1.5, radius * 0.08))
	elif icon == "skull":
		draw_circle(center + Vector2(0, -radius * 0.08), radius * 0.48, Color("e4dfce"))
		draw_rect(Rect2(center + Vector2(-radius * 0.28, radius * 0.23), Vector2(radius * 0.56, radius * 0.25)), Color("e4dfce"))
		draw_circle(center + Vector2(-radius * 0.18, -radius * 0.02), radius * 0.12, Color("392d48"))
		draw_circle(center + Vector2(radius * 0.18, -radius * 0.02), radius * 0.12, Color("392d48"))
	elif icon == "star":
		var points := PackedVector2Array()
		for point in range(10):
			var angle := -PI * 0.5 + float(point) * PI / 5.0
			var length := radius * (0.72 if point % 2 == 0 else 0.32)
			points.append(center + Vector2.from_angle(angle) * length)
		draw_colored_polygon(points, Color("f2e9b8"))

func world_to_screen(p: Vector2, viewport: Vector2) -> Vector2:
	var screen := p - camera_position + viewport * 0.5 + camera_shake_offset
	return (screen / PIXEL_UNIT).round() * PIXEL_UNIT

func draw_world(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("101018"))
	var top_left := camera_position - viewport * 0.5
	var first_x := floori(top_left.x / TILE) - 1
	var first_y := floori(top_left.y / TILE) - 1
	var last_x := ceili((top_left.x + viewport.x) / TILE) + 1
	var last_y := ceili((top_left.y + viewport.y) / TILE) + 1
	for ty in range(first_y, last_y):
		for tx in range(first_x, last_x):
			var world := Vector2(tx * TILE, ty * TILE)
			var screen := world_to_screen(world, viewport)
			var variation := posmod(tx * 37 + ty * 19, 7)
			var grass: Color = [Color("171720"), Color("191821"), Color("1b1923"), Color("17171f"), Color("1d1a24"), Color("191821"), Color("15161e")][variation]
			draw_rect(Rect2(screen, Vector2(TILE, TILE)), grass)
			var seed := posmod(tx * 31 + ty * 17, 13)
			if seed < 7:
				draw_rect(Rect2(screen + Vector2(18 + seed * 3, 27 + seed * 2), Vector2(3, 3)), Color("49404b", 0.42))
			if seed == 2 or seed == 9:
				draw_rect(Rect2(screen + Vector2(54, 63), Vector2(6, 3)), Color("09090f", 0.72))
	# Cold moonlight and low spectral mist give the forest its gothic silhouette.
	draw_circle(Vector2(viewport.x * 0.79, viewport.y * 0.18), 150, Color("a9a2c7", 0.055))
	draw_circle(Vector2(viewport.x * 0.79, viewport.y * 0.18), 78, Color("c3bad9", 0.035))
	for mist_band in range(4):
		var mist_y := viewport.y * (0.28 + float(mist_band) * 0.17) + sin(time * 0.22 + mist_band) * 18.0
		draw_rect(Rect2(Vector2(-80, mist_y), Vector2(viewport.x + 160, 26)), Color("9c90a9", 0.025))
	for star in range(24):
		var star_x := fposmod(float(star * 173 + 31), viewport.x)
		var star_y := fposmod(float(star * 83 + 17), maxf(1.0, viewport.y * 0.5))
		draw_rect(Rect2(Vector2(star_x, star_y), Vector2(3, 3)), Color("dbe2e8", 0.22))
	for item in decorations:
		var screen := world_to_screen(item.position, viewport)
		if screen.x < -240 or screen.x > viewport.x + 240 or screen.y < -240 or screen.y > viewport.y + 240: continue
		draw_decoration(screen, item)
	if miniboss_present and not miniboss_reward_claimed:
		var arena_screen := world_to_screen(miniboss_position, viewport)
		var pulse := 1.0 + sin(time * 3.4) * 0.08
		draw_circle(arena_screen, 76.0 * pulse, Color("b95259", 0.09))
		draw_arc(arena_screen, 68.0 * pulse, 0.0, TAU, 48, Color("df777d", 0.76), 4.0)
		draw_arc(arena_screen, 53.0, 0.0, TAU, 32, Color("a9434d", 0.55), 2.0)
		draw_line(arena_screen + Vector2(-14, -17), arena_screen + Vector2(14, 17), Color("e8cebb", 0.88), 5.0)
		draw_line(arena_screen + Vector2(14, -17), arena_screen + Vector2(-14, 17), Color("e8cebb", 0.88), 5.0)
		draw_string(ThemeDB.fallback_font, arena_screen + Vector2(-130, -83), "MINI-BOSS ARENA", HORIZONTAL_ALIGNMENT_CENTER, 260, 12, Color("edb2a8"))
	if chest_present and not chest_opened:
		var chest_screen := world_to_screen(chest_position, viewport)
		var chest_pulse := 1.0 + sin(time * 4.0) * 0.1
		draw_circle(chest_screen, 58.0 * chest_pulse, Color("d5b675", 0.1))
		draw_arc(chest_screen, 51.0 * chest_pulse, 0.0, TAU, 36, Color("d5b675", 0.74), 3.0)
		draw_rect(Rect2(chest_screen - Vector2(20, 14), Vector2(40, 29)), Color("63472f"))
		draw_rect(Rect2(chest_screen - Vector2(20, 14), Vector2(40, 10)), Color("b38a4e"))
		draw_rect(Rect2(chest_screen - Vector2(3, 0), Vector2(6, 8)), Color("e3d19b"))
		if not guardian_started:
			draw_string(ThemeDB.fallback_font, chest_screen + Vector2(-120, -48), "WARD CHEST", HORIZONTAL_ALIGNMENT_CENTER, 240, 11, Color("e5c98e"))
	draw_world_boundary(viewport)
	for orb in xp_orbs:
		var orb_screen: Vector2 = world_to_screen(orb.position, viewport)
		var pulse := 1.0 + sin(time * 5.0 + float(orb.phase)) * 0.13
		draw_rect(Rect2(orb_screen - Vector2(6, 6) * pulse, Vector2(12, 12) * pulse), Color("8ee0bd", 0.18))
		draw_rect(Rect2(orb_screen - Vector2(3, 3) * pulse, Vector2(6, 6) * pulse), Color("b4f1d4"))
	for coin in coin_drops:
		var coin_screen: Vector2 = world_to_screen(coin.position, viewport)
		var coin_bob := sin(time * 5.0 + float(coin.phase)) * 2.0
		draw_circle(coin_screen + Vector2(0, coin_bob), 9.0, Color("e7c66e", 0.2))
		draw_circle(coin_screen + Vector2(0, coin_bob), 5.0, Color("eac968"))
		draw_circle(coin_screen + Vector2(-1.0, coin_bob - 1.0), 1.5, Color("fff1bf"))
	for projectile in projectiles:
		var shot_screen: Vector2 = world_to_screen(projectile.position, viewport)
		var bullet_size := 5.0 + float(projectile.get("size", 1.0)) * 2.0
		draw_rect(Rect2(shot_screen - Vector2(bullet_size, bullet_size), Vector2.ONE * bullet_size * 2.0), Color(projectile.color, 0.24))
		draw_rect(Rect2(shot_screen - Vector2(3, 3), Vector2(6, 6)), Color("fff0c8"))
	for shot in enemy_shots:
		var hostile_screen: Vector2 = world_to_screen(shot.position, viewport)
		var trail: Vector2 = shot.velocity.normalized() * 16.0
		draw_line(hostile_screen, hostile_screen - trail, Color(shot.color, 0.8), 3.0)
		draw_rect(Rect2(hostile_screen - Vector2(8, 8), Vector2(16, 16)), Color(shot.color, 0.22))
		draw_rect(Rect2(hostile_screen - Vector2(3, 3), Vector2(6, 6)), Color("f8d8f2"))
	for loot in loot_drops:
		var loot_screen: Vector2 = world_to_screen(loot.position, viewport)
		var item_color: Color = ITEM_DEFINITIONS[int(loot.item)].color
		var bob := sin(time * 3.0 + float(loot.phase)) * 3.0
		draw_rect(Rect2(loot_screen + Vector2(-9, bob - 9), Vector2(18, 18)), Color(item_color, 0.22))
		draw_rect(Rect2(loot_screen + Vector2(-6, bob - 6), Vector2(12, 12)), item_color)
		draw_rect(Rect2(loot_screen + Vector2(-2, bob - 2), Vector2(4, 4)), Color("fff1c7"))
	for pool in acid_pools:
		var pool_screen: Vector2 = world_to_screen(pool.position, viewport)
		var pool_alpha := clampf(float(pool.time) / 1.2, 0.0, 1.0)
		draw_circle(pool_screen, float(pool.radius), Color("a6df65", 0.12 * pool_alpha))
		draw_arc(pool_screen, float(pool.radius), 0.0, TAU, 32, Color("c6ed72", 0.6 * pool_alpha), 2.0)
	for hazard in boss_hazards:
		var hazard_screen: Vector2 = world_to_screen(hazard.position, viewport)
		var pulse := 0.92 + sin(time * 4.0) * 0.06
		var radius := float(hazard.radius) * pulse
		draw_circle(hazard_screen, radius, Color("86c96d", 0.12))
		draw_circle(hazard_screen, radius * 0.68, Color("b0df75", 0.08))
		draw_arc(hazard_screen, radius, 0.0, TAU, 40, Color("a7df72", 0.72), 3.0)
		for mote in range(7):
			var angle := time * 0.7 + float(mote) * TAU / 7.0
			var mote_position := hazard_screen + Vector2.from_angle(angle) * radius * (0.4 + 0.16 * sin(time * 2.0 + mote))
			draw_circle(mote_position, 3.0, Color("c6e89a", 0.62))
	for enemy in enemies:
		var ep: Vector2 = world_to_screen(enemy.position, viewport)
		if ep.distance_to(viewport * 0.5) > 900: continue
		draw_enemy(ep, enemy)
	if not phantom_wall.is_empty():
		var wall_pos := world_to_screen(phantom_wall.position, viewport)
		var wall_dir: Vector2 = phantom_wall.direction
		var side := Vector2(-wall_dir.y, wall_dir.x) * 155.0
		draw_line(wall_pos - side, wall_pos + side, Color("c9c6f2", 0.3), 34.0)
		draw_line(wall_pos - side, wall_pos + side, Color("c9c6f2", 0.9), 14.0)
	if familiar_active:
		var wisp := world_to_screen(hero_position + Vector2(cos(time * 2.0), sin(time * 2.0)) * 34.0, viewport)
		draw_circle(wisp, 17.0, Color("9ee9df", 0.14))
		draw_circle(wisp, 7.0, Color("b5fff0"))
		draw_circle(wisp + Vector2(-2, -2), 2.0, Color("ffffff"))
	if merchant_present and not merchant_purchased:
		var merchant_screen := world_to_screen(merchant_position, viewport)
		var merchant_glow := 1.0 + sin(time * 3.2) * 0.08
		draw_circle(merchant_screen, 44.0 * merchant_glow, Color("8ed8c2", 0.12))
		draw_arc(merchant_screen, 38.0 * merchant_glow, 0.0, TAU, 32, Color("8ed8c2", 0.8), 2.0)
		draw_rect(Rect2(merchant_screen + Vector2(-18, -18), Vector2(36, 31)), Color("34483f"))
		draw_rect(Rect2(merchant_screen + Vector2(-22, -22), Vector2(44, 8)), Color("a88b58"))
		draw_circle(merchant_screen + Vector2(0, -29), 7.0, Color("d7bb7b"))
		draw_string(ThemeDB.fallback_font, merchant_screen + Vector2(-80, -47), "WANDERING ARMOURER", HORIZONTAL_ALIGNMENT_CENTER, 160, 9, Color("a9e5d3"))
	if not healing_totem.is_empty():
		var totem_screen := world_to_screen(healing_totem.position, viewport)
		draw_circle(totem_screen, 48, Color("f2d27a", 0.08))
		draw_arc(totem_screen, 48, 0.0, TAU, 36, Color("f2d27a", 0.72), 3.0)
		draw_rect(Rect2(totem_screen - Vector2(9, 24), Vector2(18, 48)), Color("e9dfc8"))
		draw_rect(Rect2(totem_screen - Vector2(16, 6), Vector2(32, 12)), Color("e9dfc8"))
	if not fire_wall.is_empty():
		var wall_center := world_to_screen(fire_wall.position, viewport)
		var across: Vector2 = fire_wall.direction * 110.0
		draw_line(wall_center - across, wall_center + across, Color("f06c38", 0.35), 25.0)
		draw_line(wall_center - across, wall_center + across, Color("ffd272", 0.88), 8.0)
	for pillar in stone_pillars:
		var pillar_screen := world_to_screen(pillar.position, viewport)
		draw_rect(Rect2(pillar_screen - Vector2(17, 23), Vector2(34, 46)), Color("817d75"))
		draw_rect(Rect2(pillar_screen - Vector2(13, 22), Vector2(12, 36)), Color("aaa391"))
		draw_rect(Rect2(pillar_screen - Vector2(17, 23), Vector2(34, 46)), Color("d5c59d", 0.5), false, 2.0)
	for minion in minions:
		var minion_screen := world_to_screen(minion.position, viewport)
		draw_circle(minion_screen, 13, Color("08070d", 0.7))
		draw_circle(minion_screen, 10, Color("b9d2c2"))
		draw_circle(minion_screen + Vector2(-3, -2), 2.5, Color("b78de0"))
		draw_circle(minion_screen + Vector2(3, -2), 2.5, Color("b78de0"))
	for effect in attacks:
		var p: Vector2 = world_to_screen(effect.position, viewport)
		var progress: float = clampf(float(effect.time) / 0.72, 0.0, 1.0)
		var radius: float = float(effect.get("radius", 18.0)) * (1.0 + (1.0 - progress) * 0.22)
		if effect.kind == "skill_cast" or effect.kind == "ultimate_cast":
			var cast_radius := float(effect.radius) * (0.22 + (1.0 - progress) * 0.82)
			var is_ultimate: bool = effect.kind == "ultimate_cast"
			var ray_count := 12 if is_ultimate else 8
			var line_width := 4.0 if is_ultimate else 2.5
			draw_circle(p, cast_radius * 0.72, Color(effect.color, (0.11 if is_ultimate else 0.08) * progress))
			draw_arc(p, cast_radius, time * 0.8, time * 0.8 + TAU * 0.86, 48, Color(effect.color, progress), line_width)
			draw_arc(p, cast_radius * 0.66, -time * 1.4, -time * 1.4 + TAU * 0.68, 40, Color(effect.color.lightened(0.28), progress * 0.8), 2.0)
			for ray in range(ray_count):
				var ray_angle := float(ray) * TAU / float(ray_count) + time * (0.9 if is_ultimate else -0.7)
				var ray_direction := Vector2.from_angle(ray_angle)
				draw_line(p + ray_direction * cast_radius * 0.76, p + ray_direction * (cast_radius * (1.02 if is_ultimate else 0.94)), Color(effect.color.lightened(0.3), progress * 0.9), line_width)
			match int(effect.get("style", 0)):
				0:
					for shard in range(4):
						var angle := time * 1.4 + float(shard) * TAU / 4.0
						var shard_center := p + Vector2.from_angle(angle) * cast_radius * 0.48
						var diamond := PackedVector2Array([shard_center + Vector2(0, -7), shard_center + Vector2(5, 0), shard_center + Vector2(0, 7), shard_center + Vector2(-5, 0)])
						draw_colored_polygon(diamond, Color(effect.color.lightened(0.25), progress))
				1:
					draw_line(p + Vector2(-cast_radius * 0.3, 0), p + Vector2(cast_radius * 0.3, 0), Color(effect.color.lightened(0.35), progress), 4.0)
					draw_line(p + Vector2(0, -cast_radius * 0.3), p + Vector2(0, cast_radius * 0.3), Color(effect.color.lightened(0.35), progress), 4.0)
				2:
					for flame in range(5):
						var flame_x := p.x + (float(flame) - 2.0) * cast_radius * 0.12
						draw_line(Vector2(flame_x, p.y + cast_radius * 0.22), Vector2(flame_x + sin(time * 5.0 + flame) * 8.0, p.y - cast_radius * 0.28), Color(effect.color.lightened(0.24), progress), 3.0)
				3:
					draw_arc(p + Vector2(-cast_radius * 0.12, 0), cast_radius * 0.4, time, time + PI * 1.4, 28, Color(effect.color.lightened(0.3), progress), 4.0)
				4:
					var stone_diamond := PackedVector2Array([p + Vector2(0, -cast_radius * 0.42), p + Vector2(cast_radius * 0.33, 0), p + Vector2(0, cast_radius * 0.42), p + Vector2(-cast_radius * 0.33, 0)])
					draw_polyline(stone_diamond, Color(effect.color.lightened(0.3), progress), 3.0, true)
				5:
					draw_circle(p + Vector2(-cast_radius * 0.13, 0), cast_radius * 0.13, Color(effect.color, progress * 0.75), false, 3.0)
					draw_circle(p + Vector2(cast_radius * 0.13, 0), cast_radius * 0.13, Color(effect.color, progress * 0.75), false, 3.0)
				6:
					for star in range(4):
						var star_angle := time * 1.2 + float(star) * TAU / 4.0
						var star_center := p + Vector2.from_angle(star_angle) * cast_radius * 0.38
						draw_line(star_center + Vector2(-6, 0), star_center + Vector2(6, 0), Color(effect.color.lightened(0.4), progress), 2.0)
						draw_line(star_center + Vector2(0, -6), star_center + Vector2(0, 6), Color(effect.color.lightened(0.4), progress), 2.0)
			radius = cast_radius * 0.5
		if effect.kind == "boss_arrival":
			var portal_radius := float(effect.radius) * (0.22 + (1.0 - progress) * 0.78)
			draw_circle(p, portal_radius * 0.56, Color("7a293b", 0.2 * progress))
			draw_arc(p, portal_radius, time * 0.6, time * 0.6 + TAU * 0.8, 48, Color("e4869b", progress), 5.0)
			draw_arc(p, portal_radius * 0.7, -time, -time + TAU * 0.62, 36, Color("a84e69", progress), 3.0)
			for spike in range(8):
				var spike_direction := Vector2.from_angle(float(spike) * TAU / 8.0 + time * 0.45)
				draw_line(p + spike_direction * portal_radius * 0.76, p + spike_direction * portal_radius * 1.12, Color("eea0aa", progress * 0.82), 3.0)
			radius = portal_radius * 0.42
		if effect.kind == "prismatic":
			var line_start: Vector2 = world_to_screen(effect.get("origin", effect.position), viewport)
			draw_line(line_start, p, Color(effect.color, progress), 5.0)
			draw_line(line_start, p, Color("fff2fc", progress * 0.9), 1.5)
		if effect.kind == "boss_explosion":
			var blast_radius := radius * (1.0 + (1.0 - progress) * 0.9)
			draw_circle(p, blast_radius, Color("d71935", 0.22 * progress))
			draw_arc(p, blast_radius, 0.0, TAU, 48, Color("ff3448", progress), 5.0)
			draw_arc(p, blast_radius * 0.68, 0.0, TAU, 36, Color("ff9b91", progress * 0.8), 3.0)
		elif effect.kind == "boss_toxic_impact" or effect.kind == "toxic_burst":
			draw_circle(p, radius * (1.0 + (1.0 - progress) * 0.4), Color("8aca67", 0.19 * progress))
			draw_arc(p, radius, 0.0, TAU, 36, Color("c1e57b", progress), 4.0)
		if effect.kind == "death": radius = 26.0 * (1.0 - progress)
		if effect.kind == "meteor": radius *= 1.0 + (1.0 - progress) * 1.5
		draw_circle(p, radius, Color(effect.color, 0.13 * progress))
		draw_arc(p, radius, 0.0, TAU, 36, Color(effect.color, 0.8 * progress), 3.0)
		if effect.kind == "meteor":
			draw_circle(p + Vector2(-65, -65) * (1.0 - progress), 9, Color("fff1cb", progress))
		elif effect.kind == "freeze": draw_arc(p, radius * 0.7, 0.0, TAU, 24, Color("d9fbff", progress), 3.0)
	# Clearing path and central hero.
	var hero := world_to_screen(hero_position, viewport)
	if ultimate_flash_timer > 0.0:
		draw_rect(Rect2(Vector2.ZERO, viewport), Color(ultimate_flash_color, 0.06 * ultimate_flash_timer / 0.24))
	draw_circle(hero + Vector2(0, 11), 19, Color(0, 0, 0, 0.22))
	if avatar_timer > 0.0: draw_colossus(hero)
	elif invisible_timer <= 0.0: draw_hero(hero)
	else:
		draw_circle(hero, 28.0, Color(HEROES[hero_index].color, 0.16))
		draw_arc(hero, 28.0, 0.0, TAU, 24, Color(HEROES[hero_index].color, 0.55), 2.0)
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("080b14", 0.26))
	draw_encounter_markers(viewport)

func draw_encounter_markers(viewport: Vector2) -> void:
	if chest_present and not chest_opened:
		draw_navigation_marker(chest_position, "WARD CHEST", Color("e4c381"), viewport)
	if miniboss_present and not miniboss_reward_claimed:
		draw_navigation_marker(miniboss_position, "MINI-BOSS", Color("e2787d"), viewport)
	if merchant_present and not merchant_purchased:
		draw_navigation_marker(merchant_position, "ARMOURER", Color("8ed8c2"), viewport)

func draw_navigation_marker(world_position: Vector2, label: String, tint: Color, viewport: Vector2) -> void:
	var target_screen := world_to_screen(world_position, viewport)
	var safe_rect := Rect2(Vector2(32, 32), viewport - Vector2(64, 64))
	if safe_rect.has_point(target_screen): return
	var center := viewport * 0.5
	var direction := (target_screen - center).normalized()
	var point := center + direction * (minf(viewport.x, viewport.y) * 0.38)
	point.x = clampf(point.x, 38.0, viewport.x - 38.0)
	point.y = clampf(point.y, 38.0, viewport.y - 38.0)
	var side := Vector2(-direction.y, direction.x) * 11.0
	var arrow := PackedVector2Array([point + direction * 15.0, point - direction * 10.0 + side, point - direction * 10.0 - side])
	draw_colored_polygon(arrow, tint)
	draw_string(ThemeDB.fallback_font, point + Vector2(-76, 25), label, HORIZONTAL_ALIGNMENT_CENTER, 152, 9, tint)

func draw_world_boundary(viewport: Vector2) -> void:
	var top_left := world_to_screen(Vector2(42, 42), viewport)
	var top_right := world_to_screen(Vector2(WORLD_SIZE.x - 42, 42), viewport)
	var bottom_left := world_to_screen(Vector2(42, WORLD_SIZE.y - 42), viewport)
	var bottom_right := world_to_screen(WORLD_SIZE - Vector2(42, 42), viewport)
	var edges := [[top_left, top_right], [bottom_left, bottom_right], [top_left, bottom_left], [top_right, bottom_right]]
	for edge in edges:
		draw_line(edge[0], edge[1], Color("07070d", 0.92), 26.0)
		draw_line(edge[0], edge[1], Color("473542", 0.98), 12.0)
		draw_line(edge[0], edge[1], Color("be91ae", 0.76), 3.0)
	for mark_x in range(42, int(WORLD_SIZE.x - 42), 176):
		for edge_y in [42.0, WORLD_SIZE.y - 42.0]:
			var mark := world_to_screen(Vector2(mark_x, edge_y), viewport)
			if mark.x > -30.0 and mark.x < viewport.x + 30.0 and mark.y > -30.0 and mark.y < viewport.y + 30.0:
				draw_boundary_rune(mark)
	for mark_y in range(42, int(WORLD_SIZE.y - 42), 176):
		for edge_x in [42.0, WORLD_SIZE.x - 42.0]:
			var mark := world_to_screen(Vector2(edge_x, mark_y), viewport)
			if mark.x > -30.0 and mark.x < viewport.x + 30.0 and mark.y > -30.0 and mark.y < viewport.y + 30.0:
				draw_boundary_rune(mark)
	for corner in [top_left, top_right, bottom_left, bottom_right]:
		if corner.x > -55.0 and corner.x < viewport.x + 55.0 and corner.y > -55.0 and corner.y < viewport.y + 55.0:
			draw_rect(Rect2(corner - Vector2(22, 34), Vector2(44, 68)), Color("29232e"))
			draw_rect(Rect2(corner - Vector2(22, 34), Vector2(44, 68)), Color("be91ae", 0.72), false, 2.0)

func draw_boundary_rune(center: Vector2) -> void:
	var diamond := PackedVector2Array([center + Vector2(0, -8), center + Vector2(6, 0), center + Vector2(0, 8), center + Vector2(-6, 0)])
	draw_colored_polygon(diamond, Color("ddbad9", 0.82))
	draw_circle(center, 12, Color("bf8fc1", 0.08))

func draw_decoration(p: Vector2, item: Dictionary) -> void:
	var kind: String = item.kind
	if kind == "tree":
		var r: float = item.radius
		var tones := [Color("17151e"), Color("1b1721"), Color("201923")]
		var c: Color = tones[item.tone]
		draw_rect(Rect2(p + Vector2(-r * 0.12, r * 0.28), Vector2(r * 0.24, r * 0.72)), Color("211a20"))
		var canopy := PackedVector2Array([p + Vector2(-r * 0.92, r * 0.18), p + Vector2(-r * 0.72, -r * 0.05), p + Vector2(-r * 0.64, -r * 0.42), p + Vector2(-r * 0.32, -r * 0.33), p + Vector2(-r * 0.12, -r), p + Vector2(r * 0.15, -r * 0.67), p + Vector2(r * 0.58, -r * 0.78), p + Vector2(r * 0.53, -r * 0.28), p + Vector2(r * 0.92, -r * 0.12), p + Vector2(r * 0.76, r * 0.22), p + Vector2(r * 0.43, r * 0.43), p + Vector2(-r * 0.55, r * 0.42)])
		draw_colored_polygon(canopy, c.darkened(0.22))
		var crown_light := PackedVector2Array([p + Vector2(-r * 0.64, -r * 0.2), p + Vector2(-r * 0.32, -r * 0.33), p + Vector2(-r * 0.12, -r * 0.82), p + Vector2(r * 0.15, -r * 0.55), p + Vector2(r * 0.53, -r * 0.62), p + Vector2(r * 0.4, -r * 0.2), p + Vector2(-r * 0.28, r * 0.02)])
		draw_colored_polygon(crown_light, c.lightened(0.12))
		draw_rect(Rect2(p + Vector2(-r * 0.48, -r * 0.06), Vector2(r * 0.21, r * 0.1)), Color("746071", 0.32))
	elif kind == "pond":
		var r: float = item.radius
		draw_circle(p, r + 23, Color("3b2e3d"))
		draw_circle(p, r + 10, Color("635064"))
		draw_circle(p, r, Color("24273a"))
		draw_arc(p - Vector2(9, 9), r * 0.8, 3.3, 5.8, 28, Color("9184a5", 0.55), 3)
		draw_arc(p + Vector2(12, 8), r * 0.61, 0.2, 2.4, 24, Color("796c8e", 0.48), 2)
	elif kind == "shrine":
		draw_circle(p + Vector2(0, 6), 56, Color("d8bd76", 0.08))
		draw_circle(p, 31, Color("625b68"))
		draw_circle(p, 24, Color("877c87"))
		draw_circle(p, 15, Color("382c3d"))
		draw_line(p + Vector2(0, -15), p + Vector2(0, 15), Color("d8b1cf"), 3)
		draw_line(p + Vector2(-8, -5), p + Vector2(8, -5), Color("d8b1cf"), 2)
	elif kind == "grave":
		var grave_width := 18.0 + float(item.tone) * 2.0
		draw_oval(p + Vector2(0, 3), Vector2(grave_width, 7), Color("08080d", 0.72))
		draw_rect(Rect2(p + Vector2(-grave_width * 0.5, -14), Vector2(grave_width, 23)), Color("4a4652"))
		draw_circle(p + Vector2(0, -14), grave_width * 0.5, Color("57515e"))
		draw_rect(Rect2(p + Vector2(-grave_width * 0.5, -14), Vector2(grave_width, 8)), Color("57515e"))
		draw_line(p + Vector2(0, -15), p + Vector2(0, 1), Color("a59aa6", 0.82), 2)
		draw_line(p + Vector2(-5, -10), p + Vector2(5, -10), Color("a59aa6", 0.82), 2)
		draw_line(p + Vector2(-grave_width * 0.5, 8), p + Vector2(grave_width * 0.5, 8), Color("28232d"), 2)
	elif kind == "ruin":
		var ruin_height := 34.0 + float(item.tone) * 8.0
		draw_rect(Rect2(p + Vector2(-10, -ruin_height * 0.5), Vector2(20, ruin_height)), Color("4c4651"))
		draw_rect(Rect2(p + Vector2(-17, -ruin_height * 0.5 - 5), Vector2(34, 9)), Color("706673"))
		draw_rect(Rect2(p + Vector2(-14, ruin_height * 0.5 - 4), Vector2(28, 8)), Color("625a67"))
		draw_line(p + Vector2(3, -ruin_height * 0.25), p + Vector2(-5, 0), Color("28232d"), 2)
		draw_line(p + Vector2(-5, 0), p + Vector2(2, ruin_height * 0.26), Color("28232d"), 2)
	elif kind == "lantern":
		draw_circle(p + Vector2(0, -8), 15, Color("e4a35c", 0.08))
		draw_line(p + Vector2(0, -17), p + Vector2(0, 9), Color("48404c"), 3)
		draw_rect(Rect2(p + Vector2(-5, -16), Vector2(10, 10)), Color("39323e"))
		draw_rect(Rect2(p + Vector2(-2, -13), Vector2(4, 5)), Color("f2bd6d", 0.86))
	elif kind == "stone":
		var r := 8.0 + float(item.tone) * 2.0
		draw_circle(p + Vector2(2, 4), r, Color("0d0c14", 0.65))
		draw_circle(p, r, Color("625a69"))
		draw_arc(p + Vector2(-2, -2), r * 0.7, 3.3, 5.5, 12, Color("a097a8", 0.7), 1.5)
	elif kind == "flower":
		var colors := [Color("e8c979"), Color("d68a82"), Color("d9d3ad"), Color("a4bd7a")]
		draw_circle(p, 2.5, colors[item.tone])
		for angle in range(4): draw_circle(p + Vector2.from_angle(angle * PI * 0.5) * 4.0, 2.2, colors[item.tone])
	else:
		draw_line(p + Vector2(-7, 6), p + Vector2(0, -5), Color("6d8b57"), 3)
		draw_line(p + Vector2(0, 9), p + Vector2(4, -4), Color("77965c"), 3)

func draw_oval(center: Vector2, radii: Vector2, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(8):
		var a := float(i) * TAU / 8.0
		var point := center + Vector2(cos(a) * radii.x, sin(a) * radii.y)
		pts.append((point / PIXEL_UNIT).round() * PIXEL_UNIT)
	draw_colored_polygon(pts, color)

func draw_hero(p: Vector2) -> void:
	# Chunky human pixel silhouette with a muted coat and brass weapon details.
	var hurt_flash := damage_flash_timer > 0.0
	var hero_color: Color = Color("f04450") if hurt_flash else HEROES[hero_index].color
	var look := facing.normalized()
	var side := Vector2(-look.y, look.x)
	draw_oval(p + Vector2(0, 13), Vector2(15, 7), Color("05070b", 0.7))
	draw_rect(Rect2(p + Vector2(-9, 7), Vector2(7, 10)), Color("15151c"))
	draw_rect(Rect2(p + Vector2(2, 7), Vector2(7, 10)), Color("15151c"))
	draw_colored_polygon(PackedVector2Array([p + Vector2(-12, 8), p + Vector2(-10, -7), p + Vector2(-6, -11), p + Vector2(7, -11), p + Vector2(12, -4), p + Vector2(10, 11), p + Vector2(5, 16), p + Vector2(-7, 16)]), Color("11131a"))
	draw_rect(Rect2(p + Vector2(-8, -8), Vector2(16, 20)), hero_color.darkened(0.42))
	draw_rect(Rect2(p + Vector2(-3, -7), Vector2(6, 16)), Color("ff9a8d", 0.9) if hurt_flash else Color("c6b89d", 0.7))
	draw_rect(Rect2(p + Vector2(-6, -20), Vector2(12, 12)), Color("ff918b") if hurt_flash else Color("d7ad8e"))
	var hair := Color("4c1d29") if hurt_flash else Color("25232b") if hero_index != 2 else Color("55402e")
	draw_rect(Rect2(p + Vector2(-7, -22), Vector2(14, 6)), hair)
	draw_rect(Rect2(p + Vector2(3, -15), Vector2(3, 3)), Color("18141a"))
	draw_rect(Rect2(p + look * 4 + side * 3, Vector2(3, 3)), Color("18141a"))
	draw_rect(Rect2(p + Vector2(-11, -4), Vector2(4, 9)), hero_color.darkened(0.15))
	draw_rect(Rect2(p + Vector2(7, -3), Vector2(4, 9)), hero_color)
	var gun_start := p + look * 9 + side * 5
	var gun_end := p + look * 25 + side * 5
	if hero_index == 0:
		draw_line(gun_start, gun_end, Color("553e2a"), 5)
		draw_line(gun_start - side * 7, gun_start + side * 7, Color("d9c08a"), 2)
		draw_line(gun_start + side * 7, gun_end, Color("dfd2b0"), 2)
	elif hero_index == 3:
		draw_line(gun_start, gun_end, Color("25202e"), 4)
		draw_line(gun_start + side * 3, gun_end, Color("e3d9f2"), 2)
	else:
		draw_line(gun_start, gun_end, Color("28262a"), 6)
		draw_line(gun_start + side * 2, gun_end + side * 2, Color("c6a65f"), 2)
		var weapon_glow: Color = Color("f0cf87") if hero_index == 1 else HEROES[hero_index].color
		draw_circle(gun_end, 4.0 if hero_index == 2 or hero_index >= 5 else 3.0, weapon_glow)
	if hurt_flash:
		draw_circle(p, 29.0, Color("ff3347", 0.16))
		draw_arc(p, 27.0, 0.0, TAU, 24, Color("ff6670", 0.9), 3.0)
	elif invulnerability > 0.0:
		draw_arc(p, 25.0, 0.0, TAU, 24, Color("ecdfad", 0.68), 2.0)

func draw_colossus(p: Vector2) -> void:
	var pulse := sin(time * 8.0) * 4.0
	draw_circle(p, 60.0 + pulse, Color("f2b75f", 0.1))
	draw_oval(p + Vector2(0, 22), Vector2(43, 17), Color("111017", 0.82))
	draw_rect(Rect2(p + Vector2(-26, -6), Vector2(20, 30)), Color("a96636"))
	draw_rect(Rect2(p + Vector2(7, -6), Vector2(20, 30)), Color("b47a42"))
	draw_colored_polygon(PackedVector2Array([p + Vector2(-38,15),p + Vector2(-34,-25),p + Vector2(-20,-45),p + Vector2(21,-45),p + Vector2(37,-17),p + Vector2(34,16),p + Vector2(20,35),p + Vector2(-23,35)]), Color("66543e"))
	draw_rect(Rect2(p + Vector2(-20,-37), Vector2(40,58)), Color("b88d52"))
	draw_rect(Rect2(p + Vector2(-15,-63), Vector2(30,28)), Color("d1a778"))
	draw_rect(Rect2(p + Vector2(-18,-67), Vector2(36,11)), Color("efe0b8"))
	draw_rect(Rect2(p + Vector2(-12,-53), Vector2(7,5)), Color("ffeb9b"))
	draw_rect(Rect2(p + Vector2(5,-53), Vector2(7,5)), Color("ffeb9b"))
	draw_line(p + Vector2(34,-10), p + Vector2(62,35), Color("4c3d35"), 15.0)
	draw_colored_polygon(PackedVector2Array([p + Vector2(49,15),p + Vector2(77,33),p + Vector2(58,55)]), Color("b7a98e"))
	draw_arc(p, 50.0, 0.0, TAU, 36, Color("f3d184", 0.8), 3.0)

func draw_enemy(p: Vector2, enemy: Dictionary) -> void:
	if enemy.type == "BOSS":
		draw_boss(p, enemy)
		return
	if enemy.type == "MINIBOSS":
		draw_miniboss(p, enemy)
		return
	if enemy.type == "TOTEM_GUARDIAN":
		draw_circle(p, 48.0, Color("a878e6", 0.12))
		draw_arc(p, 39.0, 0.0, TAU, 36, Color("cda7f0", 0.9), 3.0)
		draw_colored_polygon(PackedVector2Array([p + Vector2(0,-32), p + Vector2(24,-18), p + Vector2(20,17), p + Vector2(0,31), p + Vector2(-20,17), p + Vector2(-24,-18)]), Color("40354e"))
		draw_colored_polygon(PackedVector2Array([p + Vector2(0,-23), p + Vector2(13,-12), p + Vector2(11,12), p + Vector2(0,20), p + Vector2(-11,12), p + Vector2(-13,-12)]), Color("8969a4"))
		draw_circle(p, 8.0, Color("e4a7ff"))
		draw_rect(Rect2(p + Vector2(-31,-48), Vector2(62,5)), Color("28232e"))
		draw_rect(Rect2(p + Vector2(-31,-48), Vector2(62 * clampf(float(enemy.hp) / float(enemy.max_hp), 0, 1),5)), Color("b782dc"))
		return
	var bounce := sin(time * 4.2 + float(enemy.phase)) * 2.4
	var body := Color("24212e")
	var glow := Color("eb445c")
	var scale := 1.0
	if enemy.type == "BRUTE": body = Color("49313b"); glow = Color("ff624b"); scale = 1.3
	elif enemy.type == "HOUND": body = Color("292632"); glow = Color("e84153"); scale = 1.0
	elif enemy.type == "ARCHER": body = Color("35283d"); glow = Color("d88bfa"); scale = 0.95
	elif enemy.type == "LASER": body = Color("292448"); glow = Color("6ce7ff"); scale = 1.0
	if float(enemy.get("slow_timer", 0.0)) > 0.0: glow = Color("75cbe8")
	if enemy.type == "LASER" and float(enemy.laser_windup) > 0.0:
		var beam_start: Vector2 = world_to_screen(enemy.laser_start, get_viewport_rect().size)
		var beam_end: Vector2 = world_to_screen(enemy.laser_end, get_viewport_rect().size)
		draw_line(beam_start, beam_end, Color(glow, 0.18), 13.0)
		draw_line(beam_start, beam_end, Color(glow, 0.78), 3.0)
	var s := scale
	draw_oval(p + Vector2(0, 17 * s), Vector2(19 * s, 7 * s), Color("03040a", 0.78))
	if enemy.type == "HOUND":
		draw_oval(p + Vector2(-2, bounce + 2), Vector2(19, 10), body)
		for leg in [-1, 1]: draw_line(p + Vector2(leg * 10, 6), p + Vector2(leg * 15, 15), body.lightened(0.13), 5)
		draw_oval(p + Vector2(14, bounce - 4), Vector2(10, 8), body)
		draw_colored_polygon(PackedVector2Array([p + Vector2(10,-10),p + Vector2(12,-21),p + Vector2(18,-10)]), body)
	else:
		draw_oval(p + Vector2(0, bounce + 3), Vector2(13 * s, 17 * s), body)
		draw_line(p + Vector2(-7, bounce + 9), p + Vector2(-10, bounce + 17), body.lightened(0.16), 6)
		draw_line(p + Vector2(7, bounce + 9), p + Vector2(10, bounce + 17), body.lightened(0.16), 6)
		if enemy.type == "BRUTE":
			draw_colored_polygon(PackedVector2Array([p + Vector2(-13,-8),p + Vector2(-21,-21),p + Vector2(-5,-14),p + Vector2(0,-22),p + Vector2(6,-13),p + Vector2(19,-20),p + Vector2(12,-5)]), body.lightened(0.1))
		elif enemy.type == "ARCHER" or enemy.type == "LASER":
			draw_colored_polygon(PackedVector2Array([p + Vector2(-14,-3),p + Vector2(0,-24),p + Vector2(14,-3)]), body.lightened(0.15))
		else:
			draw_oval(p + Vector2(0, bounce - 11), Vector2(9, 10), Color("b8a091"))
	for eye in [-1, 1]: draw_rect(Rect2(p + Vector2(eye * 5 - 1, bounce - 3), Vector2(3, 3)), glow)
	if enemy.type == "BRUTE": draw_line(p + Vector2(15, -2), p + Vector2(25, 15), Color("9b765b"), 4)
	if enemy.type == "ARCHER": draw_line(p + Vector2(14, -9), p + Vector2(18, 9), glow, 2)
	if enemy.type == "LASER": draw_circle(p, 4.5, Color(glow, 0.9))
	if enemy.elite:
		draw_arc(p, 23, 0, TAU, 24, Color("e6a35c", 0.9), 2)
	draw_rect(Rect2(p + Vector2(-18, -26), Vector2(36, 4)), Color("262c27"))
	draw_rect(Rect2(p + Vector2(-18, -26), Vector2(36 * clampf(float(enemy.hp) / float(enemy.max_hp), 0, 1), 4)), Color("cf7260"))

func draw_boss(p: Vector2, boss: Dictionary) -> void:
	var pulse := roundf(sin(time * 2.5)) * 3.0
	draw_oval(p + Vector2(0, 28), Vector2(51, 19), Color("111916", 0.48))
	if float(boss.windup) > 0.0:
		var warning: float = float(boss.attack_radius) * (1.25 if float(boss.hp) <= float(boss.max_hp) * 0.5 else 1.0)
		var target_screen: Vector2 = world_to_screen(boss.target, get_viewport_rect().size)
		var toxic_warning := int(boss.pattern) % 2 == 0
		var warning_color := Color("99d36f") if toxic_warning else Color("e3263d")
		draw_circle(target_screen, warning, Color(warning_color, 0.14))
		draw_arc(target_screen, warning, 0, TAU, 48, Color(warning_color, 0.9), 3)
		draw_string(ThemeDB.fallback_font, target_screen + Vector2(-90, -warning - 8), "TOXIC CLOUD" if toxic_warning else "EXPLOSION", HORIZONTAL_ALIGNMENT_CENTER, 180, 10, warning_color.lightened(0.2))
	draw_oval(p + Vector2(0, pulse), Vector2(43, 43), Color("20172e"))
	draw_oval(p + Vector2(-5, -5 + pulse), Vector2(35, 35), Color("392448"))
	draw_colored_polygon(PackedVector2Array([p + Vector2(-33, -23), p + Vector2(-39, -50), p + Vector2(-12, -35), p + Vector2(-2, -55), p + Vector2(12, -34), p + Vector2(39, -48), p + Vector2(31, -12)]), Color("6b3a57"))
	if bool(boss.get("enhanced", false)):
		draw_line(p + Vector2(-28, -37), p + Vector2(-19, -62), Color("e1b65e"), 6)
		draw_line(p + Vector2(-19, -62), p + Vector2(-6, -42), Color("f2d28a"), 5)
		draw_line(p + Vector2(-6, -42), p + Vector2(3, -68), Color("e1b65e"), 6)
		draw_line(p + Vector2(3, -68), p + Vector2(15, -42), Color("f2d28a"), 5)
		draw_line(p + Vector2(15, -42), p + Vector2(31, -56), Color("e1b65e"), 6)
	draw_rect(Rect2(p + Vector2(-15, -11 + pulse), Vector2(6, 6)), Color("ff4f8b"))
	draw_rect(Rect2(p + Vector2(9, -11 + pulse), Vector2(6, 6)), Color("ff4f8b"))
	draw_line(p + Vector2(-40, 2), p + Vector2(-57, 20), Color("392448"), 8)
	draw_line(p + Vector2(40, 2), p + Vector2(57, 20), Color("392448"), 8)

func draw_miniboss(p: Vector2, boss: Dictionary) -> void:
	var pulse := sin(time * 3.0) * 2.0
	if float(boss.windup) > 0.0:
		var warning: float = float(boss.attack_radius)
		var target_screen: Vector2 = world_to_screen(boss.target, get_viewport_rect().size)
		draw_circle(target_screen, warning, Color("df6565", 0.12))
		draw_arc(target_screen, warning, 0.0, TAU, 36, Color("f08a78", 0.76), 3.0)
	draw_oval(p + Vector2(0, 22), Vector2(35, 12), Color("100d14", 0.65))
	draw_colored_polygon(PackedVector2Array([p + Vector2(-28,15),p + Vector2(-35,-12),p + Vector2(-24,-38),p + Vector2(-11,-32),p + Vector2(-3,-49),p + Vector2(8,-31),p + Vector2(27,-39),p + Vector2(36,-8),p + Vector2(27,18),p + Vector2(12,30),p + Vector2(-18,28)]), Color("372530"))
	draw_colored_polygon(PackedVector2Array([p + Vector2(-23,8),p + Vector2(-19,-22),p + Vector2(-8,-30),p + Vector2(13,-27),p + Vector2(24,-7),p + Vector2(20,19),p + Vector2(-15,22)]), Color("76504a"))
	draw_rect(Rect2(p + Vector2(-15,-15 + pulse), Vector2(8,5)), Color("ff8b66"))
	draw_rect(Rect2(p + Vector2(7,-15 + pulse), Vector2(8,5)), Color("ff8b66"))
	draw_line(p + Vector2(-28,4), p + Vector2(-47,32), Color("402c31"), 9.0)
	draw_line(p + Vector2(28,4), p + Vector2(47,32), Color("402c31"), 9.0)
	draw_line(p + Vector2(38,-16), p + Vector2(61,28), Color("27202b"), 8.0)
	draw_colored_polygon(PackedVector2Array([p + Vector2(54,19),p + Vector2(76,39),p + Vector2(51,44)]), Color("c3ad92"))
	draw_rect(Rect2(p + Vector2(-35,-54), Vector2(70,6)), Color("28232e"))
	draw_rect(Rect2(p + Vector2(-35,-54), Vector2(70 * clampf(float(boss.hp) / float(boss.max_hp), 0.0, 1.0),6)), Color("cc685e"))

func draw_title(viewport: Vector2) -> void:
	if main_menu_background == null:
		draw_rect(Rect2(Vector2.ZERO, viewport), Color("090d15"))
		return
	var image_size := main_menu_background.get_size()
	var cover_scale := maxf(viewport.x / image_size.x, viewport.y / image_size.y)
	var cover_size := image_size * cover_scale
	draw_texture_rect(main_menu_background, Rect2((viewport - cover_size) * 0.5, cover_size), false)
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("10121d", 0.44))
	draw_rect(Rect2(Vector2(0, viewport.y * 0.58), Vector2(viewport.x, viewport.y * 0.42)), Color("080b12", 0.25))
	var center := viewport.x * 0.5
	draw_string(ThemeDB.fallback_font, Vector2(center - 220, viewport.y * 0.34), "LEGENDS", HORIZONTAL_ALIGNMENT_CENTER, 440, 22, Color("a39cbb"))
	draw_string(ThemeDB.fallback_font, Vector2(center - 260, viewport.y * 0.44), "OF ETERNIA", HORIZONTAL_ALIGNMENT_CENTER, 520, 48, Color("ded8e9"))
	draw_line(Vector2(center - 170, viewport.y * 0.48), Vector2(center + 170, viewport.y * 0.48), Color("ceb976", 0.7), 1)
	draw_string(ThemeDB.fallback_font, Vector2(center - 250, viewport.y * 0.55), "THE CURSED NIGHT AWAKENS", HORIZONTAL_ALIGNMENT_CENTER, 500, 16, Color("a8a2ba"))
	draw_button(Rect2(Vector2(center - 124, viewport.y * 0.66 - 29), Vector2(248, 58)), "ENTER THE WILDWOOD", true)
	draw_button(rune_tree_button_rect(viewport), "RUNES  ·  %d" % permanent_runes)
	draw_button(weapon_armory_button_rect(viewport), "WEAPON BLUEPRINTS  ·  %d/%d" % [unlocked_weapon_blueprints.size(), WEAPON_BLUEPRINTS.size()])
	draw_button(settings_button_rect(viewport), "SETTINGS")
	draw_string(ThemeDB.fallback_font, Vector2(center - 250, viewport.y * (0.91 if viewport.x < 540.0 else 0.82)), "A WORLD ONCE MORE BENEATH THE STARS", HORIZONTAL_ALIGNMENT_CENTER, 500, 12, Color("88978d"))

func draw_mode_select(viewport: Vector2) -> void:
	if mode_selection_background != null:
		var image_size := mode_selection_background.get_size()
		var cover_scale := maxf(viewport.x / image_size.x, viewport.y / image_size.y)
		var cover_size := image_size * cover_scale
		draw_texture_rect(mode_selection_background, Rect2((viewport - cover_size) * 0.5, cover_size), false)
	else:
		draw_rect(Rect2(Vector2.ZERO, viewport), Color("0d111a"))
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("10121b", 0.42))
	draw_button(back_button_rect(viewport), "BACK")
	var compact_landscape := viewport.x >= 760.0 and viewport.y < 620.0
	if not compact_landscape: draw_circle(Vector2(viewport.x * 0.5, viewport.y * 0.48), 300, Color("70906a", 0.06))
	var center := viewport.x * 0.5
	if not compact_landscape:
		draw_string(ThemeDB.fallback_font, Vector2(center - 260, viewport.y * 0.19), "CHOOSE YOUR PATH", HORIZONTAL_ALIGNMENT_CENTER, 520, 30, COLORS.cream)
		draw_string(ThemeDB.fallback_font, Vector2(center - 290, viewport.y * 0.235), "One realm. Two ways to write your legend.", HORIZONTAL_ALIGNMENT_CENTER, 580, 14, COLORS.muted)
	var arcade := mode_card_rect(0, viewport)
	var endless := mode_card_rect(1, viewport)
	var hovered := hovered_mode_index(viewport)
	var arcade_hot := game_mode == "arcade" or hovered == 0
	var survival_hot := game_mode == "survival" or hovered == 1
	draw_rect(arcade.grow(5) if hovered == 0 else arcade, Color("d5b66f", 0.42) if hovered == 0 else Color("856b42") if game_mode == "arcade" else Color("343943"))
	draw_rect(arcade.grow(-3), Color("333039", 0.96) if hovered == 0 else Color("222129", 0.94))
	draw_rect(endless.grow(5) if hovered == 1 else endless, Color("d5b66f", 0.42) if hovered == 1 else Color("856b42") if game_mode == "survival" else Color("343943"))
	draw_rect(endless.grow(-3), Color("333039", 0.96) if hovered == 1 else Color("222129", 0.94))
	var title_y := arcade.size.y * (0.30 if compact_landscape else 0.38) if viewport.x >= 760 else minf(56, arcade.size.y * 0.38)
	var desc_y := arcade.size.y * (0.49 if compact_landscape else 0.63) if viewport.x >= 760 else minf(90, arcade.size.y * 0.63)
	var title_size := 30 if compact_landscape else 21
	var description_size := 18 if compact_landscape else (13 if viewport.x >= 760 else 11)
	var line_gap := float(description_size) * 1.45
	var arcade_lines := ["Advance through 50 stages.", "Face the Warden every fifth stage."]
	var survival_lines := ["Hold the wildwood as waves", "grow without end. Bosses every 10."]
	draw_string(ThemeDB.fallback_font, arcade.position + Vector2(0, title_y), "ARCADE", HORIZONTAL_ALIGNMENT_CENTER, arcade.size.x, title_size, COLORS.gold if arcade_hot else Color("c7c2b7"))
	for line_index in range(arcade_lines.size()):
		draw_string(ThemeDB.fallback_font, arcade.position + Vector2(12, desc_y + float(line_index) * line_gap), arcade_lines[line_index], HORIZONTAL_ALIGNMENT_CENTER, arcade.size.x - 24, description_size, COLORS.cream)
	draw_string(ThemeDB.fallback_font, arcade.position + Vector2(0, arcade.size.y - 14), "BEST SCORE  %d" % arcade_high_score, HORIZONTAL_ALIGNMENT_CENTER, arcade.size.x, 13 if compact_landscape else 10, COLORS.gold)
	draw_string(ThemeDB.fallback_font, endless.position + Vector2(0, title_y), "SURVIVAL", HORIZONTAL_ALIGNMENT_CENTER, endless.size.x, title_size, Color("9dc5b0") if survival_hot else Color("c7c2b7"))
	for line_index in range(survival_lines.size()):
		draw_string(ThemeDB.fallback_font, endless.position + Vector2(12, desc_y + float(line_index) * line_gap), survival_lines[line_index], HORIZONTAL_ALIGNMENT_CENTER, endless.size.x - 24, description_size, COLORS.cream)
	draw_string(ThemeDB.fallback_font, endless.position + Vector2(0, endless.size.y - 14), "BEST SCORE  %d" % survival_high_score, HORIZONTAL_ALIGNMENT_CENTER, endless.size.x, 13 if compact_landscape else 10, COLORS.gold)
	var continue_rect := Rect2(Vector2(center - 118, viewport.y * 0.81), Vector2(236, 54))
	if not compact_landscape:
		draw_button(continue_rect, "CHOOSE A HERO", continue_rect.has_point(mouse_position))
		draw_string(ThemeDB.fallback_font, Vector2(center - 200, viewport.y - 25), "CLICK A MODE TO CONTINUE  ·  ESC BACK", HORIZONTAL_ALIGNMENT_CENTER, 400, 11, COLORS.muted)

func draw_settings(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("11151f"))
	draw_circle(Vector2(viewport.x * 0.5, viewport.y * 0.48), minf(viewport.x, viewport.y) * 0.42, Color("51456c", 0.08))
	draw_button(back_button_rect(viewport), "BACK")
	var center := viewport.x * 0.5
	var width := minf(520.0, viewport.x - 32.0)
	var compact := viewport.y < 520.0
	draw_string(ThemeDB.fallback_font, Vector2(center - width * 0.5, viewport.y * (0.14 if compact else 0.29)), "SETTINGS", HORIZONTAL_ALIGNMENT_CENTER, width, 24 if compact else 30, COLORS.cream)
	if not compact: draw_string(ThemeDB.fallback_font, Vector2(center - width * 0.5, viewport.y * 0.35), "Choose how your survivor aims and fires.", HORIZONTAL_ALIGNMENT_CENTER, width, 13, COLORS.muted)
	var auto_rect := settings_choice_rect(0, viewport)
	var manual_rect := settings_choice_rect(1, viewport)
	draw_button(auto_rect, "AUTO SHOOT  ·  %s" % ("ON" if auto_shoot else "OFF"), auto_shoot)
	draw_button(manual_rect, "MANUAL AIM  ·  %s" % ("ON" if not auto_shoot else "OFF"), not auto_shoot)
	var controls := "Auto targets nearby foes automatically." if auto_shoot else "Aim with mouse and hold left click; touch and hold to fire."
	if mobile_ui():
		controls = "Auto targets foes; right-thumb ATK stick aims and fires." if auto_shoot else "Use the right-thumb ATK stick to aim and hold to fire."
	if not compact: draw_string(ThemeDB.fallback_font, Vector2(center - width * 0.5, manual_rect.end.y + 28), controls, HORIZONTAL_ALIGNMENT_CENTER, width, 11, COLORS.muted)
	if settings_return_mode != "paused":
		var profiles_rect := profile_manager_button_rect(viewport)
		draw_button(profiles_rect, "PROFILES  ·  %s" % profile_name(active_profile), profiles_rect.has_point(mouse_position))
		if not compact: draw_string(ThemeDB.fallback_font, Vector2(center - width * 0.5, profiles_rect.end.y + 22), "Switch player or clear this profile's saved progress.", HORIZONTAL_ALIGNMENT_CENTER, width, 10, COLORS.muted)

func draw_profiles(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("10131d"))
	draw_circle(viewport * 0.5, minf(viewport.x, viewport.y) * 0.48, Color("786080", 0.08))
	draw_button(back_button_rect(viewport), "BACK")
	var center := viewport.x * 0.5
	var title_size := 28 if viewport.x >= 760.0 else 23
	draw_string(ThemeDB.fallback_font, Vector2(center - 280.0, viewport.y * 0.18), "PLAYER PROFILES", HORIZONTAL_ALIGNMENT_CENTER, 560.0, title_size, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2(center - 310.0, viewport.y * 0.225), "Each profile keeps its own coins, unlocks, and records.", HORIZONTAL_ALIGNMENT_CENTER, 620.0, 12, COLORS.muted)
	for profile_index in range(PROFILE_COUNT):
		var card := profile_card_rect(profile_index, viewport)
		var active := profile_index == active_profile
		var hovered := card.has_point(mouse_position) or profile_index == profile_cursor
		draw_rect(card.grow(4.0) if hovered else card, Color("d5b66f", 0.45) if active else Color("514b54"))
		draw_rect(card.grow(-3.0), Color("302a31", 0.98) if active else Color("1a1c25", 0.96))
		draw_string(ThemeDB.fallback_font, card.position + Vector2(0, card.size.y * 0.44), profile_name(profile_index), HORIZONTAL_ALIGNMENT_CENTER, card.size.x, 17 if viewport.x >= 760.0 else 15, COLORS.gold if active else COLORS.cream)
		var state := "ACTIVE PROFILE" if active else "SAVED PROFILE" if FileAccess.file_exists(profile_data_path_for(profile_index)) else "EMPTY SLOT"
		draw_string(ThemeDB.fallback_font, card.position + Vector2(0, card.size.y * 0.70), state, HORIZONTAL_ALIGNMENT_CENTER, card.size.x, 9, COLORS.muted)
	var delete_rect := delete_profile_button_rect(viewport)
	draw_button(delete_rect, "DELETE %s PROGRESS" % profile_name(active_profile), delete_rect.has_point(mouse_position))
	draw_string(ThemeDB.fallback_font, Vector2(center - 280.0, delete_rect.end.y + 25.0), "Removes this profile's coins, unlocks, upgrades, and high scores.", HORIZONTAL_ALIGNMENT_CENTER, 560.0, 10, Color("c78d91"))
	if not profile_notice.is_empty():
		draw_string(ThemeDB.fallback_font, Vector2(center - 220.0, delete_rect.end.y + 49.0), profile_notice, HORIZONTAL_ALIGNMENT_CENTER, 440.0, 9, COLORS.gold)
	if show_delete_profile_confirm:
		var box_size := Vector2(minf(440.0, viewport.x - 36.0), 220.0)
		var box := Rect2(viewport * 0.5 - box_size * 0.5, box_size)
		draw_rect(Rect2(Vector2.ZERO, viewport), Color("05070c", 0.78))
		draw_rect(box.grow(4.0), Color("c7777d"))
		draw_rect(box, Color("171820", 0.99))
		draw_string(ThemeDB.fallback_font, box.position + Vector2(0, 62), "CLEAR %s PROGRESS?" % profile_name(active_profile), HORIZONTAL_ALIGNMENT_CENTER, box.size.x, 19, Color("f0b9ad"))
		draw_string(ThemeDB.fallback_font, box.position + Vector2(20, 103), "Coins, unlocks, upgrades, and scores will be reset.", HORIZONTAL_ALIGNMENT_CENTER, box.size.x - 40, 11, COLORS.cream)
		var buttons := profile_confirm_rects(viewport)
		draw_button(buttons[0], "CLEAR PROGRESS", buttons[0].has_point(mouse_position))
		draw_button(buttons[1], "CANCEL", buttons[1].has_point(mouse_position))

func draw_skill_tree(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("100e18"))
	draw_circle(Vector2(viewport.x * 0.5, viewport.y * 0.48), minf(viewport.x, viewport.y) * 0.46, Color("786080", 0.08))
	draw_button(back_button_rect(viewport), "BACK")
	var center := viewport.x * 0.5
	draw_string(ThemeDB.fallback_font, Vector2(center - 250, 88), "ETERNAL SKILL TREE", HORIZONTAL_ALIGNMENT_CENTER, 500, 29, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2(center - 220, 120), "RUNE SHARDS  ·  %d" % permanent_runes, HORIZONTAL_ALIGNMENT_CENTER, 440, 14, COLORS.gold)
	var names := ["RUNE OF MIGHT", "RUNE OF VITALITY", "RUNE OF THE HUNT"]
	var details := ["+5% permanent weapon damage per rank.", "+10 permanent maximum health per rank.", "+5 permanent movement speed per rank."]
	for i in range(3):
		var rect := rune_node_rect(i, viewport)
		draw_rect(rect, Color("756746"))
		draw_rect(rect.grow(-3), Color("1d1924"))
		if viewport.x < 760.0:
			draw_circle(rect.position + Vector2(29, rect.size.y * 0.5), 20, Color(["cc7b7e", "8dc8b0", "8babe0"][i], 0.2))
			draw_circle(rect.position + Vector2(29, rect.size.y * 0.5), 8, Color(["cc7b7e", "8dc8b0", "8babe0"][i]))
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(55, 27), names[i], HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 66, 12, COLORS.gold)
			draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(55, 47), details[i], HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 66, 9, 2, COLORS.cream)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(55, rect.size.y - 7), "RANK %d / 5  ·  1 RUNE" % permanent_nodes[i], HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 64, 8, COLORS.muted)
		else:
			draw_circle(rect.position + Vector2(rect.size.x * 0.5, 44), 22, Color(["cc7b7e", "8dc8b0", "8babe0"][i], 0.2))
			draw_circle(rect.position + Vector2(rect.size.x * 0.5, 44), 8, Color(["cc7b7e", "8dc8b0", "8babe0"][i]))
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(8, 85), names[i], HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 16, 14, COLORS.gold)
			draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(14, 111), details[i], HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 28, 11, 2, COLORS.cream)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(0, rect.size.y - 13), "RANK %d / 5  ·  COST 1 RUNE" % permanent_nodes[i], HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 10, COLORS.muted)
	draw_string(ThemeDB.fallback_font, Vector2(center - 240, viewport.y - 22), "Tap a rune to purchase a permanent upgrade.", HORIZONTAL_ALIGNMENT_CENTER, 480, 11, COLORS.muted)

func draw_weapon_armory(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("100e18"))
	draw_button(back_button_rect(viewport), "BACK")
	var compact := viewport.x < 760.0 or viewport.y < 600.0
	var width := minf(760.0, viewport.x - 28.0)
	draw_string(ThemeDB.fallback_font, Vector2((viewport.x - width) * 0.5, 56 if compact else 82), "WEAPON BLUEPRINTS", HORIZONTAL_ALIGNMENT_CENTER, width, 21 if compact else 29, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2((viewport.x - width) * 0.5, 79 if compact else 112), "PERMANENT COINS  ·  %d     STARTING WEAPON  ·  %s" % [banked_coins, equipped_weapon().get("name", "CROSSBOW")], HORIZONTAL_ALIGNMENT_CENTER, width, 10 if compact else 13, COLORS.gold)
	for i in range(WEAPON_BLUEPRINTS.size()):
		var weapon: Dictionary = WEAPON_BLUEPRINTS[i]
		var rect := armory_card_rect(i, viewport)
		var owned := unlocked_weapon_blueprints.has(str(weapon.id))
		var selected := weapon_selection == i
		draw_rect(rect, Color("b89b63") if selected else Color("493f4e"))
		draw_rect(rect.grow(-3), Color("201e29", 0.98) if owned else Color("12141c", 0.98))
		draw_circle(rect.position + Vector2(22, 23), 9, weapon.color)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(39, 26), weapon.name, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 48, 10 if compact else 12, COLORS.cream if owned else COLORS.muted)
		if not compact: draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(14, 49), str(weapon.description), HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 28, 9, 2, COLORS.cream)
		var state := "EQUIPPED" if starting_weapon_id == str(weapon.id) else "UNLOCKED" if owned else "TIER %d  ·  %d COINS" % [int(weapon.tier), int(weapon.blueprint_cost)]
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(10, rect.size.y - 9), state, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 20, 9, COLORS.gold if owned else Color("cbb578"))
	var selected_weapon: Dictionary = WEAPON_BLUEPRINTS[weapon_selection]
	var owned_selected := unlocked_weapon_blueprints.has(str(selected_weapon.id))
	draw_button(armory_action_rect(viewport), "SET STARTING WEAPON" if owned_selected else "UNLOCK  ·  %d PERMANENT COINS" % int(selected_weapon.blueprint_cost), true)
	if notice_timer > 0.0 and stage_notice.begins_with("NOT ENOUGH PERMANENT"):
		draw_string(ThemeDB.fallback_font, Vector2(viewport.x * 0.5 - 220, viewport.y - 84), stage_notice, HORIZONTAL_ALIGNMENT_CENTER, 440, 11, Color("ee817b"))

func draw_merchant_shop(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("080a11", 0.86))
	var panel_width := minf(900.0, viewport.x - 28.0)
	var panel_height := minf(390.0, viewport.y - 28.0)
	var panel := Rect2(viewport * 0.5 - Vector2(panel_width, panel_height) * 0.5, Vector2(panel_width, panel_height))
	draw_rect(panel.grow(4), Color("b89b63", 0.62))
	draw_rect(panel, Color("151720", 0.98))
	draw_button(back_button_rect(viewport), "BACK")
	draw_string(ThemeDB.fallback_font, Vector2(panel.position.x, panel.position.y + 42), "THE WANDERING ARMOURER", HORIZONTAL_ALIGNMENT_CENTER, panel.size.x, 22, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2(panel.position.x, panel.position.y + 67), "RUN COINS  ·  %d     THESE WEAPONS LAST UNTIL THE RUN ENDS" % gold, HORIZONTAL_ALIGNMENT_CENTER, panel.size.x, 11, COLORS.gold)
	for i in range(merchant_stock.size()):
		var weapon := weapon_definition(merchant_stock[i])
		var rect := merchant_card_rect(i, viewport)
		draw_rect(rect, Color("b89b63") if weapon_selection == i else Color("49414c"))
		draw_rect(rect.grow(-3), Color("22202b"))
		draw_circle(rect.position + Vector2(rect.size.x * 0.5, 25), 10, weapon.color)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(8, 53), str(weapon.name), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 16, 10, COLORS.cream)
		draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(10, 72), str(weapon.description), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 20, 8, 2, COLORS.muted)
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(4, rect.size.y - 9), "%d RUN COINS" % int(weapon.shop_cost), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 8, 9, COLORS.gold)
	if merchant_stock.is_empty():
		draw_string(ThemeDB.fallback_font, Vector2(panel.position.x + 24, panel.position.y + 190), "The armourer has no blueprints in this run's pool yet. Unlock more in the hub.", HORIZONTAL_ALIGNMENT_CENTER, panel.size.x - 48, 12, COLORS.muted)
	else:
		var selected_weapon := weapon_definition(merchant_stock[clampi(weapon_selection, 0, merchant_stock.size() - 1)])
		draw_button(merchant_action_rect(viewport), "BUY  ·  %d RUN COINS" % int(selected_weapon.shop_cost), gold >= int(selected_weapon.shop_cost))

func draw_special_reward(viewport: Vector2) -> void:
	var chest_mode := mode == "chest_reward"
	var choices := chest_choices if chest_mode else challenge_choices
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("080710", 0.86))
	var center := viewport.x * 0.5
	var heading_width := minf(800.0, viewport.x - 28.0)
	var title := "ASHEN KNIGHT DEFEATED · CHOOSE A BOON" if not chest_mode else "WARD CHEST · CHOOSE ONE RELIC"
	draw_string(ThemeDB.fallback_font, Vector2(center - heading_width * 0.5, viewport.y * 0.20), title, HORIZONTAL_ALIGNMENT_CENTER, heading_width, 18 if viewport.x < 760.0 else 28, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2(center - heading_width * 0.5, viewport.y * 0.25), "Choose one. The reward lasts for this run, except permanent rune shards." if not chest_mode else "This cache appears once each stage or survival wave.", HORIZONTAL_ALIGNMENT_CENTER, heading_width, 10 if viewport.x < 760.0 else 11, COLORS.muted)
	for i in range(choices.size()):
		var reward: Dictionary = choices[i]
		var rect := reward_choice_rect(i, viewport)
		var selected := i == selected_special_reward
		var already_owned := is_run_power_owned(str(reward.kind))
		draw_rect(rect.grow(3) if selected else rect, Color("e6c77e") if selected else Color("62666a") if already_owned else Color("8a7046"))
		draw_rect(rect.grow(-3), Color("101214") if already_owned else Color("1b1722"))
		var reward_color: Color = Color("73787b") if already_owned else reward.color
		if viewport.x < 760.0 and viewport.y < 520.0 and viewport.x >= 520.0:
			draw_circle(rect.position + Vector2(22, 23), 14, Color(reward_color, 0.2))
			draw_circle(rect.position + Vector2(22, 23), 5, reward_color)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(42, 25), reward.title, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 50, 10, reward_color)
			draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(9, 47), "ALREADY CLAIMED" if already_owned else reward.description, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 18, 8, 1, Color("a2a6a8") if already_owned else COLORS.cream)
		elif viewport.x < 760.0:
			draw_circle(rect.position + Vector2(29, rect.size.y * 0.5), 19, Color(reward_color, 0.2))
			draw_circle(rect.position + Vector2(29, rect.size.y * 0.5), 7, reward_color)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(55, 27), reward.title, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 68, 12, reward_color)
			draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(55, 47), "ALREADY CLAIMED" if already_owned else reward.description, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 68, 9, 2, Color("a2a6a8") if already_owned else COLORS.cream)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(rect.size.x - 30, 14), "OWNED" if already_owned else "SELECTED" if selected else str(i + 1), HORIZONTAL_ALIGNMENT_RIGHT, 30, 8, COLORS.muted if already_owned else COLORS.gold if selected else COLORS.muted)
		else:
			draw_circle(rect.position + Vector2(rect.size.x * 0.5, 34), 12, Color(reward_color, 0.22))
			draw_circle(rect.position + Vector2(rect.size.x * 0.5, 34), 5, reward_color)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(8, 65), reward.title, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 16, 15, reward_color)
			draw_multiline_string(ThemeDB.fallback_font, rect.position + Vector2(14, 88), "ALREADY CLAIMED" if already_owned else reward.description, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 28, 10, 3, Color("a2a6a8") if already_owned else COLORS.cream)
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(0, rect.size.y - 9), "ALREADY CLAIMED" if already_owned else "SELECTED · %d" % (i + 1) if selected else "SELECT · %d" % (i + 1), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 9, COLORS.muted if already_owned else COLORS.gold if selected else COLORS.muted)
		if already_owned:
			draw_rect(rect.grow(-3), Color("050708", 0.48))
	if viewport.x < 760.0 and viewport.y < 520.0 and viewport.x >= 520.0:
		draw_button(reward_confirm_rect(viewport), "CONFIRM POWER" if selected_special_reward >= 0 else "SELECT A POWER", selected_special_reward >= 0)
		draw_string(ThemeDB.fallback_font, Vector2(12, viewport.y - 68), "Select a card, then confirm.", HORIZONTAL_ALIGNMENT_CENTER, viewport.x - 24, 8, COLORS.muted)
	else:
		draw_button(reward_confirm_rect(viewport), "CONFIRM POWER" if selected_special_reward >= 0 else "SELECT A POWER", selected_special_reward >= 0)
		var confirm_hint := "Tap a power, then tap CONFIRM." if viewport.x < 760.0 else "Click a power to select it, then click CONFIRM.  ·  1–4 SELECT  ·  ENTER CONFIRM"
		draw_string(ThemeDB.fallback_font, Vector2(12, reward_confirm_rect(viewport).position.y - 8), confirm_hint, HORIZONTAL_ALIGNMENT_CENTER, viewport.x - 24, 9, COLORS.muted)

func draw_button(rect: Rect2, label: String, selected := false) -> void:
	draw_rect(rect.grow(4), Color("0c1718", 0.88))
	draw_rect(rect, Color("8a7046") if selected else Color("3e444a"))
	draw_rect(rect.grow(-3), Color("27232a") if selected else Color("191d25"))
	draw_rect(Rect2(rect.position + Vector2(12, 5), Vector2(maxf(0.0, rect.size.x - 24), 2)), Color("e1c37e", 0.58))
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(0, rect.size.y * 0.62), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 17, COLORS.cream)

func draw_hud(viewport: Vector2) -> void:
	# Restrained parchment and brass HUD, with the forest left open around the hero.
	if viewport.x >= 760.0:
		draw_rect(Rect2(Vector2(24, 20), Vector2(272, 96)), Color("101b20", 0.84))
		draw_rect(Rect2(Vector2(24, 20), Vector2(272, 96)), Color("b79d63", 0.45), false, 1)
		draw_circle(Vector2(59, 59), 24, Color("b28d52"))
		draw_circle(Vector2(59, 56), 18, HEROES[hero_index].color.darkened(0.25))
		draw_string(ThemeDB.fallback_font, Vector2(95, 48), HEROES[hero_index].name, HORIZONTAL_ALIGNMENT_LEFT, 145, 15, COLORS.cream)
		draw_string(ThemeDB.fallback_font, Vector2(95, 65), "LEVEL %d  ·  %d GOLD" % [level, gold], HORIZONTAL_ALIGNMENT_LEFT, 145, 10, COLORS.muted)
		var weapon_label := str(equipped_weapon().get("name", "STANDARD CROSSBOW"))
		draw_rect(Rect2(95, 75, 143, 6), Color("422f31"))
		draw_rect(Rect2(95, 75, 143 * clampf(player_hp / player_max_hp(), 0, 1), 6), Color("bc6560"))
		draw_string(ThemeDB.fallback_font, Vector2(95, 108), "WEAPON · " + weapon_label, HORIZONTAL_ALIGNMENT_LEFT, 190, 8, COLORS.gold)
		draw_ultimate_widget()
	else:
		draw_string(ThemeDB.fallback_font, Vector2(16, 103), "%s  ·  LEVEL %d  ·  %d GOLD" % [HEROES[hero_index].name, level, gold], HORIZONTAL_ALIGNMENT_LEFT, viewport.x - 32, 12, COLORS.cream)
	var life_panel := Rect2(Vector2(minf(24.0, viewport.x * 0.04), 112), Vector2(minf(300.0, viewport.x - 32.0), 32))
	draw_rect(life_panel, Color("101b20", 0.88))
	draw_rect(life_panel, Color("c5a96c", 0.48), false, 1)
	draw_string(ThemeDB.fallback_font, life_panel.position + Vector2(8, 13), "LIFE", HORIZONTAL_ALIGNMENT_LEFT, 38, 11, Color("f0d6cb"))
	var life_bar := Rect2(life_panel.position + Vector2(44, 7), Vector2(life_panel.size.x - 94, 18))
	draw_rect(life_bar, Color("37292c"))
	draw_rect(Rect2(life_bar.position, Vector2(life_bar.size.x * clampf(player_hp / player_max_hp(), 0, 1), life_bar.size.y)), Color("c95355"))
	draw_rect(life_bar, Color("e0b5a1", 0.4), false, 1)
	draw_string(ThemeDB.fallback_font, life_panel.position + Vector2(life_panel.size.x - 47, 21), "%d/%d" % [int(player_hp), int(player_max_hp())], HORIZONTAL_ALIGNMENT_RIGHT, 42, 11, COLORS.cream)
	draw_string(ThemeDB.fallback_font, Vector2(viewport.x - 270, viewport.y - 50), "SCORE %d  ·  BEST %d" % [score, high_score], HORIZONTAL_ALIGNMENT_RIGHT, 246, 11, Color("f0cf83"))
	draw_string(ThemeDB.fallback_font, Vector2(viewport.x - 270, viewport.y - 32), "VILLAINS SLAIN  %d" % kills, HORIZONTAL_ALIGNMENT_RIGHT, 246, 13, COLORS.cream)
	var world_panel_width := 320.0 if viewport.x >= 1024.0 else minf(280.0, viewport.x - 486.0) if viewport.x >= 760.0 else maxf(138.0, viewport.x - 138.0)
	var world_panel_x := viewport.x * 0.5 - world_panel_width * 0.5 if viewport.x >= 1024.0 else 300.0 if viewport.x >= 760.0 else 12.0
	draw_rect(Rect2(Vector2(world_panel_x, 20), Vector2(world_panel_width, 44)), Color("101b20", 0.74))
	var world_label := "BEGINNER FOREST · STAGE %02d" % campaign_stage if game_mode == "arcade" else "WILDWOOD · WAVE %d" % survival_wave
	draw_string(ThemeDB.fallback_font, Vector2(world_panel_x + 5, 48), world_label, HORIZONTAL_ALIGNMENT_CENTER, world_panel_width - 10, 15 if viewport.x >= 1024.0 else 11 if viewport.x >= 760.0 else 9, COLORS.cream)
	if game_mode == "arcade":
		draw_string(ThemeDB.fallback_font, Vector2(world_panel_x + 5, 79), "OBJECTIVE  %d / %d" % [campaign_kills, campaign_target], HORIZONTAL_ALIGNMENT_CENTER, world_panel_width - 10, 10, COLORS.muted)
	else:
		draw_string(ThemeDB.fallback_font, Vector2(world_panel_x + 5, 79), "THREAT: %s  ·  %d LEFT" % [survival_threat(), enemies.size() + wave_remaining_spawns], HORIZONTAL_ALIGNMENT_CENTER, world_panel_width - 10, 10, COLORS.muted)
	if ultimate_unlocks > 0:
		var charge_width := minf(260.0, viewport.x - 40.0)
		var charge_rect := Rect2(Vector2(viewport.x * 0.5 - charge_width * 0.5, viewport.y - 76.0), Vector2(charge_width, 6.0))
		draw_rect(charge_rect, Color("292533"))
		draw_rect(Rect2(charge_rect.position, Vector2(charge_rect.size.x * ultimate_charge / 100.0, charge_rect.size.y)), Color("aa85db"))
		draw_string(ThemeDB.fallback_font, charge_rect.position + Vector2(0, -5), "%s  ·  R / TAP  ·  %d%%" % [HEROES[hero_index].ultimate, int(ultimate_charge)], HORIZONTAL_ALIGNMENT_CENTER, charge_width, 9, Color("d5c2ed"))
	if avatar_unlocked:
		var rage_width := minf(200.0, viewport.x - 40.0)
		var rage_rect := Rect2(Vector2(viewport.x * 0.5 - rage_width * 0.5, viewport.y - 94.0), Vector2(rage_width, 5.0))
		draw_rect(rage_rect, Color("292533"))
		draw_rect(Rect2(rage_rect.position, Vector2(rage_rect.size.x * avatar_charge / 100.0, rage_rect.size.y)), Color("e4a65c"))
		draw_string(ThemeDB.fallback_font, rage_rect.position + Vector2(0, -4), "COLOSSUS RAGE  ·  T / TAP", HORIZONTAL_ALIGNMENT_CENTER, rage_width, 8, Color("f0c37d"))
	if challenge_interaction_available():
		var at_merchant := merchant_interaction_available()
		var at_arena := miniboss_interaction_available() and (not chest_interaction_available() or hero_position.distance_to(miniboss_position) <= hero_position.distance_to(chest_position))
		var marker := "OPEN WANDERING ARMOURER" if at_merchant else "ENTER MINI-BOSS ARENA" if at_arena and not miniboss_started else "CLAIM MINI-BOSS BOON" if at_arena else "AWAKEN TOTEM GUARDIAN" if not guardian_started else "TOTEM GUARDIAN FALLEN · OPEN CHEST"
		draw_string(ThemeDB.fallback_font, Vector2(viewport.x * 0.5 - 210, viewport.y * 0.34), marker + "  ·  F / ACT", HORIZONTAL_ALIGNMENT_CENTER, 420, 12, Color("ead09a"))
	var boss_index := -1
	for i in range(enemies.size()):
		if enemies[i].type == "BOSS" or enemies[i].type == "MINIBOSS" or enemies[i].type == "TOTEM_GUARDIAN": boss_index = i; break
	var boss_bar_y := 158.0 if viewport.x < 760.0 else 94.0
	if boss_index >= 0:
		var boss: Dictionary = enemies[boss_index]
		var boss_bar_width := minf(440.0, viewport.x - 32.0)
		var boss_bar := Rect2(Vector2(viewport.x * 0.5 - boss_bar_width * 0.5, boss_bar_y), Vector2(boss_bar_width, 14))
		draw_rect(boss_bar, Color("241f20", 0.9))
		draw_rect(Rect2(boss_bar.position, Vector2(boss_bar.size.x * clampf(float(boss.hp) / float(boss.max_hp), 0, 1), boss_bar.size.y)), Color("a94243"))
		draw_rect(boss_bar, Color("d2aa68", 0.7), false, 1)
		var boss_label := "ENHANCED ANCIENT WARDEN" if boss.type == "BOSS" and bool(boss.get("enhanced", false)) else "ANCIENT WARDEN" if boss.type == "BOSS" else "ASHEN KNIGHT" if boss.type == "MINIBOSS" else "TOTEM GUARDIAN"
		draw_string(ThemeDB.fallback_font, Vector2(viewport.x * 0.5 - boss_bar_width * 0.5, boss_bar_y - 3), boss_label, HORIZONTAL_ALIGNMENT_CENTER, boss_bar_width, 10, COLORS.cream)
	if boss_warning_timer > 0.0:
		var warning_width := minf(430.0, viewport.x - 32.0)
		var warning_height := 40.0
		var warning_y := (boss_bar_y + 28.0) if boss_index >= 0 else maxf(84.0, viewport.y * 0.16)
		var warning_rect := Rect2(Vector2((viewport.x - warning_width) * 0.5, warning_y), Vector2(warning_width, warning_height))
		var warning_alpha := clampf(boss_warning_timer / 0.55, 0.0, 1.0)
		var warning_pulse := 0.8 + 0.2 * absf(sin(time * 8.0))
		draw_rect(warning_rect.grow(3.0), Color("d87987", 0.12 * warning_alpha))
		draw_rect(warning_rect, Color("130f18", 0.9 * warning_alpha))
		draw_rect(warning_rect, Color("d87987", warning_pulse * warning_alpha), false, 2.0)
		draw_string(ThemeDB.fallback_font, warning_rect.position + Vector2(0, 16), "BOSS APPROACHING", HORIZONTAL_ALIGNMENT_CENTER, warning_rect.size.x, 12, Color("f28b91", warning_alpha))
		draw_string(ThemeDB.fallback_font, warning_rect.position + Vector2(0, 32), boss_warning_text, HORIZONTAL_ALIGNMENT_CENTER, warning_rect.size.x, 9, Color("eee7d8", warning_alpha))
	if notice_timer > 0.0:
		draw_string(ThemeDB.fallback_font, Vector2(viewport.x * 0.5 - 270, viewport.y * 0.28), stage_notice, HORIZONTAL_ALIGNMENT_CENTER, 540, 20, COLORS.gold)
	if mobile_ui():
		draw_touch_controls(viewport)
	elif viewport.y >= 220.0:
		var skill_hint := "Q  %s  ·  %s" % [HEROES[hero_index].ability.split(" · ")[0], "READY" if ability_cooldown <= 0.0 else "%ds" % ceili(ability_cooldown)]
		if has_relic_dodge(): skill_hint += "     SHIFT  DODGE  ·  %s" % ["READY" if relic_dodge_cooldown <= 0.0 else "%ds" % ceili(relic_dodge_cooldown)]
		if hero_index == 5: skill_hint += "     SOULS  %d" % necro_souls
		if hero_index == 6: skill_hint += "     E  BLINK  ·  %s  /  WARD  %ds" % ["READY" if secondary_cooldown <= 0.0 else "%ds" % ceili(secondary_cooldown), ceili(reflect_cooldown)]
		draw_hud_control_group(viewport.y - 64.0, "HERO SKILLS", skill_hint, Color("c4a77c"), viewport)
	if mode == "playing":
		draw_button(tutorial_button_rect(viewport), "CLOSE GUIDE" if tutorial_open else "TUTORIAL", true)
	var xp_bar := Rect2(Vector2(viewport.x * 0.5 - 180, viewport.y - 19), Vector2(360, 7))
	draw_rect(xp_bar, Color("192723", 0.92))
	draw_rect(Rect2(xp_bar.position, Vector2(xp_bar.size.x * clampf(xp / xp_to_next, 0.0, 1.0), xp_bar.size.y)), Color("78c7ae"))
	draw_string(ThemeDB.fallback_font, xp_bar.position + Vector2(0, -4), "LEVEL %d   ·   XP %d / %d" % [level, int(xp), int(xp_to_next)], HORIZONTAL_ALIGNMENT_CENTER, xp_bar.size.x, 9, COLORS.cream)
	if mode == "playing" and tutorial_remaining > 0.0:
		draw_tutorial_popup(viewport)

func draw_tutorial_popup(viewport: Vector2) -> void:
	var compact := viewport.x < 760.0
	var panel_width := minf(500.0, viewport.x - 28.0)
	var panel_height := 96.0 if not compact else 112.0
	var panel_y := 118.0 if not compact else minf(180.0, viewport.y * 0.28)
	panel_y = minf(panel_y, viewport.y - panel_height - 88.0)
	var panel := Rect2(Vector2((viewport.x - panel_width) * 0.5, panel_y), Vector2(panel_width, panel_height))
	var fade := clampf(tutorial_remaining, 0.0, 1.0)
	draw_rect(panel.grow(4), Color("b59a76", 0.52 * fade))
	draw_rect(panel, Color("100e18", 0.9 * fade))
	draw_rect(Rect2(panel.position + Vector2(12, 9), Vector2(panel.size.x - 24, 2)), Color("d4b77d", 0.82 * fade))
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(12, 29), "PREPARATION  ·  %d SECONDS" % ceili(tutorial_remaining), HORIZONTAL_ALIGNMENT_CENTER, panel.size.x - 24, 12, Color("e8c987", fade))
	var instructions := "Drag left to move. Auto-fire is on. Explore to find the separate MINI-BOSS ARENA and WARD CHEST markers. The mini-boss grants a boon; break the chest totem for a relic."
	if not compact:
		instructions = "Enemies are held back while you prepare. Move freely and open TUTORIAL for the full field guide.\nCombat and enemy spawning begin when this timer ends."
	else:
		instructions = "Enemies are waiting. Move to prepare; combat starts when this timer ends. Tap TUTORIAL for the full guide."
	draw_multiline_string(ThemeDB.fallback_font, panel.position + Vector2(16, 51), instructions, HORIZONTAL_ALIGNMENT_CENTER, panel.size.x - 32, 10 if compact else 11, 4 if compact else 3, Color("eee7d8", fade))

func draw_tutorial_guide(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("05070c", 0.78))
	var panel_width := minf(720.0, viewport.x - 28.0)
	var panel_height := minf(440.0, viewport.y - 24.0)
	var panel := Rect2(viewport * 0.5 - Vector2(panel_width, panel_height) * 0.5, Vector2(panel_width, panel_height))
	draw_rect(panel.grow(4.0), Color("d0b276", 0.58))
	draw_rect(panel, Color("111820", 0.98))
	draw_rect(Rect2(panel.position + Vector2(14, 13), Vector2(panel.size.x - 28, 2)), Color("d4b77d", 0.82))
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(18, 42), "FIELD GUIDE", HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 132, 22, COLORS.cream)
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(18, 59), "CONTROLS · PROGRESSION · GAME MODES", HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 132, 9, COLORS.muted)
	draw_button(tutorial_close_rect(viewport), "CLOSE", true)
	var left_items := [
		"PREPARATION  ·  Enemies wait for 10 seconds. Move around while you get ready.",
		"MOVE  ·  WASD / arrow keys, or touch anywhere in the lower-left area to move.",
		"ATTACK  ·  Auto Shoot targets nearby foes. Use the right-thumb ATK stick to aim and fire.",
		"BACK  ·  Swipe inward from either screen edge to pause or return to the previous menu.",
		"HERO SKILL  ·  Q / button. Archmage blink uses E. Watch the HUD cooldowns.",
		"DODGE  ·  SHIFT / DODGE button with Earthshaper Relic. Ranger's roll leaves cover."
	]
	var right_items := [
		"LEVEL UP  ·  Collect XP and choose one upgrade. Run coins buy weapons and vanish on death.",
		"ULTIMATE  ·  Each champion has a unique R ultimate. Unlock at level 3; kills charge it. Every 3 levels raises its rank.",
		"BOSS ATTACKS  ·  Dodge orange explosions and green toxic pools; both are telegraphed.",
		"OPTIONAL SPOILS  ·  Minibosses grant permanent coins. Find the marked armourer to buy run-only weapons.",
		"SURVIVAL  ·  Endless waves. Elites appear every 5 waves; bosses every 10.",
		"COLOSSUS RAGE  ·  Only appears after claiming its power. Charge it, then use T / tap."
	]
	var two_columns := panel.size.x >= 560.0
	var gap := 24.0
	var column_width := (panel.size.x - 44.0 - gap) * 0.5 if two_columns else panel.size.x - 36.0
	var font_size := 8 if panel.size.y < 300.0 and not two_columns else 9 if panel.size.y < 300.0 else 10 if viewport.x < 760.0 else 11
	var row_count := maxi(left_items.size(), right_items.size()) if two_columns else left_items.size() + right_items.size()
	var available_height := maxf(12.0, panel.size.y - 86.0)
	var line_step := minf(36.0, available_height / float(row_count))
	var first_y := panel.position.y + 83.0
	var column_x := [panel.position.x + 18.0, panel.position.x + 18.0 + column_width + gap]
	var column_items := [left_items, right_items] if two_columns else [left_items + right_items]
	for column in range(column_items.size()):
		var items: Array = column_items[column]
		var x: float = column_x[column]
		for index in range(items.size()):
			var row_y := first_y + float(index) * line_step
			draw_circle(Vector2(x + 3, row_y - 3), 2.0, Color("d6b56f"))
			draw_multiline_string(ThemeDB.fallback_font, Vector2(x + 12, row_y), str(items[index]), HORIZONTAL_ALIGNMENT_LEFT, column_width - 14.0, font_size, 1, COLORS.cream)

func draw_touch_controls(viewport: Vector2) -> void:
	var scale := touch_scale(viewport)
	var center := joystick_center(viewport)
	var radius := joystick_radius(viewport)
	draw_circle(center, radius + 8, Color("101b20", 0.38))
	draw_arc(center, radius, 0, TAU, 40, Color("d8c48d", 0.72), 2)
	draw_circle(center + touch_move * radius, radius * 0.38, Color("d8c48d", 0.28))
	draw_arc(center + touch_move * radius, radius * 0.38, 0, TAU, 32, Color("e9d49c", 0.78), 2)
	if touch_move_id < 0:
		draw_string(ThemeDB.fallback_font, center + Vector2(-60 * scale, radius + 20 * scale), "MOVE", HORIZONTAL_ALIGNMENT_CENTER, 120 * scale, 11, COLORS.cream)
	var attack_center := attack_stick_center(viewport)
	var attack_radius := attack_stick_radius(viewport)
	draw_circle(attack_center, attack_radius + 10.0 * scale, Color("101b20", 0.5))
	draw_arc(attack_center, attack_radius, 0, TAU, 40, Color("e2a45d", 0.88), 2.5)
	var attack_knob := attack_center
	if attack_stick_touch:
		attack_knob += manual_aim_direction * attack_radius * 0.55
	draw_circle(attack_knob, attack_radius * 0.38, Color("d99a51", 0.34))
	draw_arc(attack_knob, attack_radius * 0.38, 0, TAU, 32, Color("f1c278", 0.9), 2)
	draw_string(ThemeDB.fallback_font, attack_center + Vector2(-48 * scale, 4 * scale), "ATK", HORIZONTAL_ALIGNMENT_CENTER, 96 * scale, 11, COLORS.cream)
	var base_count := 4 if hero_index == 6 else 3
	for i in range(1, base_count):
		var hud_center := touch_hud_center(i, viewport)
		draw_circle(hud_center, 31.0 * scale, Color("172723", 0.9))
		draw_arc(hud_center, 31.0 * scale, 0, TAU, 24, Color("d8c48d", 0.9), 2.0)
		var button_label := "II" if i == 1 else "E" if i == 3 else "Q"
		var cooldown := secondary_cooldown if i == 3 else ability_cooldown
		if i >= 2 and cooldown > 0.0: button_label = str(ceili(cooldown))
		draw_string(ThemeDB.fallback_font, hud_center + Vector2(-32 * scale, 4 * scale), button_label, HORIZONTAL_ALIGNMENT_CENTER, 64 * scale, 11, COLORS.cream)
	var next_index := ultimate_touch_index()
	if has_relic_dodge():
		draw_touch_action(relic_dodge_touch_index(), "DODGE" if relic_dodge_cooldown <= 0.0 else str(ceili(relic_dodge_cooldown)), 100.0 - relic_dodge_cooldown / 5.5 * 100.0, viewport, scale, Color("c4a77c"))
	if ultimate_unlocks > 0:
		draw_touch_action(next_index, "ULT", ultimate_charge, viewport, scale, HEROES[hero_index].color)
		next_index += 1
	if avatar_unlocked:
		draw_touch_action(next_index, "RAGE", avatar_charge, viewport, scale, Color("e6af63"))
		next_index += 1
	if challenge_interaction_available(): draw_touch_action(next_index, "ACT", 100.0, viewport, scale, Color("e0c58e"))

func draw_hud_control_group(y: float, title: String, content: String, tint: Color, viewport: Vector2) -> void:
	var panel_width := minf(640.0, viewport.x - 336.0)
	if panel_width < 300.0: return
	var panel := Rect2(Vector2(12.0, y), Vector2(panel_width, 16.0))
	draw_rect(panel, Color("090d12", 0.88))
	draw_rect(panel, Color(tint, 0.42), false, 1.0)
	var title_rect := Rect2(panel.position + Vector2(1, 1), Vector2(78, panel.size.y - 2))
	draw_rect(title_rect, Color(tint, 0.2))
	draw_string(ThemeDB.fallback_font, title_rect.position + Vector2(6, 11), title, HORIZONTAL_ALIGNMENT_LEFT, title_rect.size.x - 10, 8, Color(tint).lightened(0.3))
	draw_line(Vector2(panel.position.x + 80, panel.position.y + 3), Vector2(panel.position.x + 80, panel.end.y - 3), Color(tint, 0.52), 1.0)
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(88, 11), content, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 96, 8, COLORS.cream)

func draw_ultimate_widget() -> void:
	var badge := ultimate_widget_rect()
	var center := badge.position + Vector2(badge.size.x * 0.5, 20.0)
	if ultimate_unlocks <= 0:
		draw_circle(center, 17.0, Color("171a23"))
		draw_arc(center, 17.0, 0.0, TAU, 32, Color("6f6871", 0.8), 1.5)
		draw_rect(Rect2(center + Vector2(-7, 0), Vector2(14, 11)), Color("918c88"))
		draw_arc(center + Vector2(0, 0), 6.0, PI, TAU, 16, Color("918c88"), 2.0)
		draw_string(ThemeDB.fallback_font, badge.position + Vector2(0, 48), "LOCKED", HORIZONTAL_ALIGNMENT_CENTER, badge.size.x, 7, COLORS.muted)
		draw_string(ThemeDB.fallback_font, badge.position + Vector2(0, 59), "LVL 3", HORIZONTAL_ALIGNMENT_CENTER, badge.size.x, 7, COLORS.gold)
		return
	var tint: Color = HEROES[hero_index].color
	draw_circle(center, 17.0, Color(tint, 0.12))
	draw_circle(center, 13.5, Color("101720", 0.96))
	draw_arc(center, 17.0, -PI * 0.5, -PI * 0.5 + TAU * clampf(ultimate_charge / 100.0, 0.0, 1.0), 32, tint, 2.5)
	draw_ultimate_symbol(center, hero_index, tint, 9.0)
	draw_string(ThemeDB.fallback_font, badge.position + Vector2(-1, 48), HEROES[hero_index].ultimate_short, HORIZONTAL_ALIGNMENT_CENTER, badge.size.x + 2, 6, COLORS.cream)
	draw_string(ThemeDB.fallback_font, badge.position + Vector2(0, 59), "RANK %d" % ultimate_rank, HORIZONTAL_ALIGNMENT_CENTER, badge.size.x, 7, COLORS.gold)

func draw_ultimate_symbol(center: Vector2, index: int, tint: Color, radius: float) -> void:
	match index:
		0:
			draw_line(center + Vector2(0, -radius), center + Vector2(0, radius), tint, 2.5)
			draw_line(center + Vector2(-radius * 0.75, -radius * 0.25), center + Vector2(radius * 0.75, -radius * 0.25), tint, 2.0)
			draw_line(center + Vector2(-radius * 0.55, radius * 0.35), center + Vector2(radius * 0.55, radius * 0.35), tint, 2.0)
		1:
			draw_arc(center, radius * 0.8, 0.0, TAU, 24, tint, 1.5)
			draw_line(center, center + Vector2(0, -radius * 0.55), tint, 1.5)
			draw_line(center, center + Vector2(radius * 0.5, radius * 0.18), tint, 1.5)
		2:
			var points := PackedVector2Array()
			for point in range(8):
				var angle := -PI * 0.5 + float(point) * PI / 4.0
				points.append(center + Vector2.from_angle(angle) * (radius if point % 2 == 0 else radius * 0.42))
			draw_colored_polygon(points, tint)
		3:
			draw_arc(center + Vector2(2, 1), radius * 0.8, -2.2, 1.15, 20, tint, 2.0)
			draw_line(center + Vector2(4, 3), center + Vector2(-4, radius), tint, 2.0)

func draw_touch_action(index: int, label: String, charge: float, viewport: Vector2, scale: float, tint: Color) -> void:
	var center := touch_hud_center(index, viewport)
	draw_circle(center, 31.0 * scale, Color("172723", 0.92))
	draw_arc(center, 31.0 * scale, -PI * 0.5, -PI * 0.5 + TAU * clampf(charge / 100.0, 0.0, 1.0), 28, tint, 3.0)
	draw_string(ThemeDB.fallback_font, center + Vector2(-34 * scale, 4 * scale), label, HORIZONTAL_ALIGNMENT_CENTER, 68 * scale, 10, COLORS.cream)

func draw_inventory(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("081311", 0.76))
	if viewport.x < 760.0:
		draw_mobile_inventory(viewport)
		return
	var panel := Rect2(viewport * 0.5 - Vector2(345, 250), Vector2(690, 500))
	draw_rect(panel, Color("152522"))
	draw_rect(panel, Color("c4a96d", 0.75), false, 2)
	draw_button(back_button_rect(viewport), "BACK")
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(26, 43), "TRAVELER'S PACK", HORIZONTAL_ALIGNMENT_LEFT, 380, 24, COLORS.cream)
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(28, 67), "%d ITEMS   ·   %d GOLD" % [inventory.size(), gold], HORIZONTAL_ALIGNMENT_LEFT, 380, 11, COLORS.muted)
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(461, 44), "WORN", HORIZONTAL_ALIGNMENT_LEFT, 190, 14, COLORS.gold)
	var slots := ["Weapon", "Armor", "Boots", "Ring", "Accessory"]
	for i in range(slots.size()):
		var slot: String = slots[i]
		var equipped_index: int = equipped[slot]
		var item_name := "— EMPTY —" if equipped_index < 0 else str(inventory[equipped_index].name)
		draw_string(ThemeDB.fallback_font, panel.position + Vector2(461, 78 + i * 30), "%s  ·  %s" % [slot.to_upper(), item_name], HORIZONTAL_ALIGNMENT_LEFT, 205, 10, COLORS.muted if equipped_index < 0 else inventory[equipped_index].color)
	draw_line(panel.position + Vector2(26, 82), panel.position + Vector2(424, 82), Color("b79d63", 0.38), 1)
	if inventory.is_empty():
		draw_string(ThemeDB.fallback_font, panel.position + Vector2(40, 130), "Your pack is quiet. Explore and hunt for gear.", HORIZONTAL_ALIGNMENT_LEFT, 370, 12, COLORS.muted)
	else:
		inventory_scroll = clampi(inventory_scroll, 0, maxi(0, inventory.size() - 7))
		var max_visible := mini(inventory.size() - inventory_scroll, 7)
		for i in range(max_visible):
			var item_index := inventory_scroll + i
			var item: Dictionary = inventory[item_index]
			var row := Rect2(panel.position + Vector2(26, 91 + i * 48), Vector2(400, 42))
			var is_equipped: bool = int(equipped.get(item.slot, -1)) == item_index
			draw_rect(row, Color("584f3a") if item_index == inventory_selection else Color("1b3029"))
			draw_circle(row.position + Vector2(19, 21), 6, item.color)
			draw_string(ThemeDB.fallback_font, row.position + Vector2(36, 19), item.name, HORIZONTAL_ALIGNMENT_LEFT, 240, 12, item.color)
			draw_string(ThemeDB.fallback_font, row.position + Vector2(36, 34), "%s  ·  %s%s" % [item.rarity, item.slot, "  ·  WORN" if is_equipped else ""], HORIZONTAL_ALIGNMENT_LEFT, 340, 9, COLORS.muted)
		if inventory_selection >= 0 and inventory_selection < inventory.size():
			var selected: Dictionary = inventory[inventory_selection]
			draw_string(ThemeDB.fallback_font, panel.position + Vector2(450, 263), selected.name, HORIZONTAL_ALIGNMENT_LEFT, 208, 14, selected.color)
			draw_string(ThemeDB.fallback_font, panel.position + Vector2(450, 289), selected.description, HORIZONTAL_ALIGNMENT_LEFT, 208, 10, COLORS.cream)
			var bonus_lines: Array[String] = []
			for key in ["damage", "defense", "health", "speed", "critical", "cooldown"]:
				if selected.has(key): bonus_lines.append("+%s %s" % [str(selected[key]), key.to_upper()])
			draw_string(ThemeDB.fallback_font, panel.position + Vector2(450, 331), "  ·  ".join(bonus_lines), HORIZONTAL_ALIGNMENT_LEFT, 208, 10, Color("a8d3ad"))
			var old_index: int = int(equipped.get(selected.slot, -1))
			if old_index >= 0:
				var old_item: Dictionary = inventory[old_index]
				draw_string(ThemeDB.fallback_font, panel.position + Vector2(450, 352), "CURRENT: %s" % old_item.name, HORIZONTAL_ALIGNMENT_LEFT, 208, 10, COLORS.muted)
				var compared_stat := "damage" if selected.has("damage") or old_item.has("damage") else "defense" if selected.has("defense") or old_item.has("defense") else "speed" if selected.has("speed") or old_item.has("speed") else "health" if selected.has("health") or old_item.has("health") else "critical" if selected.has("critical") or old_item.has("critical") else "cooldown"
				var new_value: float = float(selected.get(compared_stat, 0.0))
				var old_value: float = float(old_item.get(compared_stat, 0.0))
				draw_string(ThemeDB.fallback_font, panel.position + Vector2(450, 372), "COMPARE %s: %+0.2f → %+0.2f" % [compared_stat.to_upper(), old_value, new_value], HORIZONTAL_ALIGNMENT_LEFT, 208, 9, Color("a8d3ad") if new_value >= old_value else Color("df9587"))
	draw_button(Rect2(panel.position + Vector2(448, 391), Vector2(210, 54)), "EQUIP SELECTED", true)
	draw_button(Rect2(panel.position + Vector2(448, 457), Vector2(210, 30)), "UNEQUIP")
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(28, 469), "↑ / ↓ SELECT     ENTER EQUIP     I / ESC CLOSE", HORIZONTAL_ALIGNMENT_LEFT, 395, 10, COLORS.muted)

func draw_mobile_inventory(viewport: Vector2) -> void:
	var panel := Rect2(Vector2(10, 10), viewport - Vector2(20, 20))
	draw_rect(panel, Color("152522"))
	draw_rect(panel, Color("c4a96d", 0.75), false, 2)
	draw_button(inventory_close_rect(viewport), "BACK")
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(14, 64), "TRAVELER'S PACK", HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 28, 20, COLORS.cream)
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(14, 84), "%d ITEMS  ·  %d GOLD" % [inventory.size(), gold], HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 28, 10, COLORS.muted)
	var worn := "WPN %s   ARM %s   BOOT %s" % [worn_item_name("Weapon"), worn_item_name("Armor"), worn_item_name("Boots")]
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(14, 105), worn, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 28, 9, COLORS.gold)
	var worn_second := "RING %s   ACC %s" % [worn_item_name("Ring"), worn_item_name("Accessory")]
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(14, 122), worn_second, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 28, 9, COLORS.gold)
	inventory_scroll = clampi(inventory_scroll, 0, maxi(0, inventory.size() - inventory_visible_count(viewport)))
	var count := mini(inventory.size() - inventory_scroll, inventory_visible_count(viewport))
	for visible_index in range(count):
		var item_index := inventory_scroll + visible_index
		var item: Dictionary = inventory[item_index]
		var row := inventory_row_rect(visible_index, viewport)
		draw_rect(row, Color("584f3a") if item_index == inventory_selection else Color("1b3029"))
		draw_circle(row.position + Vector2(15, 20), 5, item.color)
		draw_string(ThemeDB.fallback_font, row.position + Vector2(28, 18), item.name, HORIZONTAL_ALIGNMENT_LEFT, row.size.x - 38, 11, item.color)
		draw_string(ThemeDB.fallback_font, row.position + Vector2(28, 33), "%s  ·  %s%s" % [item.rarity, item.slot, "  ·  WORN" if int(equipped.get(item.slot, -1)) == item_index else ""], HORIZONTAL_ALIGNMENT_LEFT, row.size.x - 38, 8, COLORS.muted)
	if inventory_selection >= 0 and inventory_selection < inventory.size():
		var selected: Dictionary = inventory[inventory_selection]
		var old_index: int = int(equipped.get(selected.slot, -1))
		var new_value := float(selected.get("damage", selected.get("defense", selected.get("speed", selected.get("health", selected.get("critical", selected.get("cooldown", 0.0)))))))
		var old_value := 0.0 if old_index < 0 else float(inventory[old_index].get("damage", inventory[old_index].get("defense", inventory[old_index].get("speed", inventory[old_index].get("health", inventory[old_index].get("critical", inventory[old_index].get("cooldown", 0.0)))))))
		var detail_y := panel.position.y + panel.size.y - 105
		draw_string(ThemeDB.fallback_font, Vector2(panel.position.x + 14, detail_y), "%s  ·  %s" % [selected.name, selected.rarity], HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 28, 10, selected.color)
		draw_string(ThemeDB.fallback_font, Vector2(panel.position.x + 14, detail_y + 17), "%s  ·  %s" % [selected.description, "COMPARE %+0.1f → %+0.1f" % [old_value, new_value]], HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 28, 8, COLORS.cream)
	draw_button(inventory_equip_rect(viewport), "EQUIP", true)
	draw_button(inventory_unequip_rect(viewport), "REMOVE")

func worn_item_name(slot: String) -> String:
	var index: int = int(equipped.get(slot, -1))
	return "—" if index < 0 or index >= inventory.size() else str(inventory[index].name)

func draw_pause(viewport: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, viewport), Color("081114", 0.72))
	var center := viewport * 0.5
	draw_rect(Rect2(center - Vector2(180, 180), Vector2(360, 360)), Color("152522"))
	draw_rect(Rect2(center - Vector2(180, 180), Vector2(360, 360)), Color("c4a96d", 0.7), false, 2)
	draw_string(ThemeDB.fallback_font, Vector2(center.x - 150, center.y - 127), "PAUSED", HORIZONTAL_ALIGNMENT_CENTER, 300, 28, COLORS.cream)
	draw_button(pause_button_rect(0, viewport), "BACK TO GAME", true)
	draw_button(pause_button_rect(1, viewport), "SETTINGS")
	draw_button(pause_button_rect(2, viewport), "RETURN TO TITLE")
