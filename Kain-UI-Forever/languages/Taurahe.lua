local _, KUI = ...
KUI.HermesLanguages = KUI.HermesLanguages or {}
KUI.HermesLanguages.TAURAHE = {
    LanguageID = 3,
    ALPHABET = {
        { "A", "2" },
		{ "B", "Ñ" },
		{ "C", "ठ" },
		{ "E", "1" },
		{ "H", "𐀆" },
		{ "I", "0" },
		{ "K", "Å" },
		{ "L", "Ô" },
		{ "M", "𐀃" },
		{ "N", "8" },
		{ "O", "5" },
		{ "P", "Ç" },
		{ "R", "ಫ" },
		{ "S", "𐀁" },
		{ "T", "À" },
		{ "U", "ࡸ" },
		{ "W", "Á" },
		{ "Z", "࣯" },
    },
    SUBSTITUTES = {
        D = "B",
        F = "PH",
        G = "K",
        P = "H",
        Q = "K",
        V = "TH",
        X = "CKS",
        Y = "I"
    },
    SEPARATOR = {
        INPUT = ".",
        OUTPUT = "."
    }
}
