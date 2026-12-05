local _, KUI = ...
KUI.HermesLanguages = KUI.HermesLanguages or {}
KUI.HermesLanguages.ORCISH = {
	LanguageID = 1,
	ALPHABET =  {
        { "A", "1" },
		{ "D", "𐀈" },
		{ "G", "2" },
		{ "H", "ƅ" },
		{ "I", "Ð" },
		{ "K", "Â" },
		{ "L", "3" },
		{ "M", "Ç" },
		{ "N", "6" },
		{ "O", "0" },
		{ "R", "ऌ" },
		{ "T", "৵" },
		{ "U", "𐀌" },
		{ "Z", "ࣚ" },
	},

	SUBSTITUTES = {
		B = "H",
		C = "K",
		E = "I",
		F = "H",
		J = "G",
		P = "H",
		Q = "K",
		S = "Z",
		X = "K",
		V = "T",
		W = "H",
		Y = "I",
	},

	SEPARATOR = {
		INPUT = ".",
		OUTPUT = "."
	}
}
