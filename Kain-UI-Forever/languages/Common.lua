local _, KUI = ...
KUI.HermesLanguages = KUI.HermesLanguages or {}
KUI.HermesLanguages.COMMON = {
	LanguageID = 7,
	ALPHABET = {
		{ "A", "4" },
		{ "B", "ࢃ" },
		{ "D", "𐀏" },
		{ "E", "0" },
		{ "F", "ࠧ" },
		{ "G", "ऌ" },
		{ "H", "৚" },
		{ "I", "6" },
		{ "K", "Í" },
		{ "L", "Ä" },
		{ "M", "ƅ" },
		{ "N", "΁" },
		{ "O", "𐀀" },
		{ "R", "À" },
		{ "S", "Á" },
		{ "T", "Ç" },
		{ "U", "1" },
		{ "V", "Ł" },
		{ "W", "ୟ" }
	},

	SUBSTITUTES = {
		C = "K",
		J = "G",
		P = "B",
		Q = "K",
		X = "KS",
        Y = "I",
		Z = "S"
	},

	SEPARATOR = {
		INPUT = ".",
		OUTPUT = "."
	}
}
