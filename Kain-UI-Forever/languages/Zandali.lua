local _, KUI = ...
KUI.HermesLanguages = KUI.HermesLanguages or {}
KUI.HermesLanguages.ZANDALI = {
	LanguageID = 14,
	ALPHABET = {
		{ "A", "A" },
		{ "C", "𐀆" },
		{ "D", "ࡸ" },
		{ "E", "B" },
		{ "F", "Â" },
		{ "H", "6" },
		{ "I", "𐀀" },
		{ "J", "5" },
		{ "M", "L" },
		{ "N", "4" },
		{ "O", "3" },
		{ "R", "𐀃" },
		{ "S", "8" },
		{ "T", "𐀅" },
		{ "U", "0" },
		{ "W", "ࠈ" },
		{ "Y", "À" }
	},

	SUBSTITUTES = {
		B = "F",
		G = "J",
		K = "C",
		L = "S",
		P = "R",
		Q = "C",
		V = "W",
		X = "W",
		Z = "W"
	},

	SEPARATOR = {
		INPUT = ".",
		OUTPUT = "."
	}
}
