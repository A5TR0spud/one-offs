extends Control

@onready var InputName: LineEdit = $Name
@onready var Submit: Button = $Submit
@onready var Output: Label = $Output
@onready var Copy: Button = $Copy
@onready var Process: RichTextLabel = $Process

const vowels: Array[String] = ["a", "e", "i", "o", "u"]
const h_modifying_letters: Array[String] = [
	"t", "c", "g", "r", "s", "z", "p", "k", "w", "y", "a", "e", "i", "o", "u"
]

func _push_process_name(workName: String) -> void:
	Process.text += " -> " + workName

func _on_submit_pressed():
	Process.text = InputName.text
	if Process.text.is_empty():
		Output.text = ""
		return
	var beginName: String = InputName.text
	beginName = beginName.to_lower()
	beginName = beginName.replace(" ", "'")
	var workingName: String = beginName
	_push_process_name(workingName)
	var desecrateVowel: String = ""
	var vowelCount: int = 0
	var xbool: bool = false
	var xname: String = workingName
	if workingName.length() == 1:
		workingName += workingName
		xbool = true
	if workingName.length() == 2:
		workingName += workingName.left(1)
		xbool = true
	if xbool:
		_push_process_name(workingName)
		xbool = false
	for i in range(workingName.length() - 1):
		var letter := workingName[i]
		if vowels.has(letter):
			vowelCount += 1
			if vowelCount == 2:
				desecrateVowel = letter
				xbool = true
		if letter == desecrateVowel:
			workingName[i] = "'"
	if xbool:
		_push_process_name(workingName)
		xbool = false
	if beginName.length() % 2 == 0:
		xname = workingName
		workingName = workingName.replace("tt", "??")
		workingName = workingName.replace("th", "?h")
		workingName = workingName.replace("t", "th")
		workingName = workingName.replace("?", "t")
		workingName = workingName.replace("sch", "sc")
		workingName = workingName.replace("sc", "sth")
		if xname != workingName:
			_push_process_name(workingName)
	if beginName.length() % 3 == 0:
		xname = workingName
		workingName = workingName.replace("c", "k")
		if beginName.length() > 2 and workingName[0] == "k" and workingName[1] != "h":
			workingName = "kh" + workingName.substr(1)
		if xname != workingName:
			_push_process_name(workingName)
	if beginName.length() < 8 or beginName.ends_with("r"):
		xname = workingName
		var i: int = 0
		while i < workingName.length() - 1:
			if vowels.has(workingName[i]) and !vowels.has(workingName[i + 1]):
				workingName = workingName.insert(i + 1, "h")
			i += 1
		if xname != workingName:
			_push_process_name(workingName)
	if !vowels.has(beginName[0]):
		xname = workingName
		workingName = workingName.replace("i", "y")
		if xname != workingName:
			_push_process_name(workingName)
	if workingName.length() < 8:
		xname = workingName
		workingName = workingName.left(workingName.length() - 1) + workingName.substr(1)
		if xname != workingName:
			_push_process_name(workingName)
	if workingName.length() < 6:
		xname = workingName
		workingName += workingName.substr(1)
		if xname != workingName:
			_push_process_name(workingName)
	xname = workingName
	workingName = workingName.replace("hch", "ch")
	workingName = workingName.replace("ehl", "uhl")
	workingName = workingName.replace("ykh", "yrk")
	workingName = workingName.replace("ych", "yrk")
	workingName = workingName.replace("heh", "eh")
	workingName = workingName.replace("ehe", "'")
	workingName = workingName.replace("hah", "ah")
	workingName = workingName.replace("aha", "ah")
	workingName = workingName.replace("'ahn", "'on")
	workingName = workingName.replace("bruh", "bryh")
	workingName = workingName.replace("ick", "ik")
	workingName = workingName.replace("tt", "dt")
	workingName = workingName.replace("and", "yn")
	workingName = workingName.replace("ly'", "li'")
	workingName = workingName.replace("x", "?")
	workingName = workingName.replace("ks", "x")
	workingName = workingName.replace("?", "ks")
	workingName = workingName.replace("ard", "rix")
	workingName = workingName.replace("hlh", "lh")
	if xname != workingName:
		_push_process_name(workingName)
	if beginName.length() < 8:
		for i in range(1, workingName.length() - 1):
			var letter:= workingName[i]
			if letter == "h" and not (
				h_modifying_letters.has(workingName[i - 1])
				or 
				h_modifying_letters.has(workingName[i + 1])
				):
				workingName[i] = "'"
				xbool = true
		if xbool:
			_push_process_name(workingName)
			xbool = false
	xname = workingName
	for i in range(workingName.length() - 1):
		if workingName[i] == workingName[i + 1]:
			workingName[i] = "'"
	workingName = workingName.replace("'''", "''")
	workingName = workingName.replace("''", "'y")
	if xname != workingName:
		_push_process_name(workingName)
	if workingName.ends_with("'s"):
		workingName = workingName.trim_suffix("'s") + "'th"
		xbool = true
	if workingName.ends_with("y"):
		workingName = workingName.trim_suffix("y") + "i"
		xbool = true
	if xbool:
		_push_process_name(workingName)
		xbool = false
	for i in range(workingName.length()):
		if i % 2 == 1 and workingName[i] == "s":
			workingName[i] = "z"
			xbool = true
	if xbool:
		_push_process_name(workingName)
		xbool = false
	xname = workingName
	workingName = workingName.left(1).to_upper() + workingName.substr(1)
	if xname != workingName:
		_push_process_name(workingName)
	Output.text = workingName

func _on_copy_pressed():
	DisplayServer.clipboard_set(Output.text)
