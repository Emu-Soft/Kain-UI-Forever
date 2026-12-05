local _, KUI = ...
KUI.HermesLanguages = KUI.HermesLanguages or {}
KUI.HermesLanguages.UNDEAD = {
	LanguageID = 33,
	ALPHABET = {
		{ "A", "2" },
		{ "B", "ࢋ" },
		{ "D", "񀀁" },
		{ "E", "P" },
		{ "F", "ࠈ" },
		{ "G", "ॼ" },
		{ "H", "ჸ" },
		{ "K", "Ӏ" },
		{ "L", "Ç" },
		{ "M", "Í" },
		{ "N", "Ż" },
		{ "O", "1" },
		{ "R", "Ã" },
		{ "S", "Â" },
		{ "T", "À" },
		{ "U", "7" },
		{ "V", "Ğ" },
		{ "W", "Ἆ" },
		{ "Y", "0" }
	},

	SUBSTITUTES = {
		C = "K",
		J = "G",
        I = "AYE",
		P = "B",
		Q = "K",
		X = "KS",
		Z = "S"
	},

	SEPARATOR = {
		INPUT = ".",
		OUTPUT = "."
	}
}
