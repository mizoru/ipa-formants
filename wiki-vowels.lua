local lunajson = require 'lunajson'

-- data from https://en.wikipedia.org/wiki/Module:IPA_symbol/data
local data = {{
	name = "Close front unrounded vowel",
	symbols = { "i" },
	audio = "Close front unrounded vowel.ogg"
},
{
	name = "Close front rounded vowel",
	symbols = { "y" },
	audio = "Close front rounded vowel.ogg"
},
{
	name = "Close front compressed vowel",
	symbols = { "y͍", "iᵝ" },
	audio = "Close front rounded vowel.ogg"
},
{
	name = "Close front protruded vowel",
	symbols = { "y̫", "yʷ", "iʷ", "y᫇" },
	audio = "Close front protruded vowel.ogg"
},
{
	name = "Close central unrounded vowel",
	symbols = { "ɨ" },
	audio = "Close central unrounded vowel.ogg"
},
{
	name = "Close central rounded vowel",
	symbols = { "ʉ" },
	audio = "Close central rounded vowel.ogg"
},
{
	name = "Close central protruded vowel",
	symbols = { "ʉ̫", "ʉʷ", "ɨʷ" },
	audio = "Close central rounded vowel.ogg"
},
{
	name = "Close central compressed vowel",
	symbols = { "ÿ", "ɨᵝ" },
},
{
	name = "Close back unrounded vowel",
	symbols = { "ɯ" },
	audio = "Close back unrounded vowel.ogg"
},
{
	name = "Close back rounded vowel",
	symbols = { "u" },
	audio = "Close back rounded vowel.ogg"
},
{
	name = "Close back protruded vowel",
	symbols = { "u̫", "uʷ", "ɯʷ" },
	audio = "Close back rounded vowel.ogg"
},
{
	name = "Close back compressed vowel",
	symbols = { "u͍", "ɯᵝ" },
	audio = "Ja-U.oga"
},
-- Near-close vowels
{
	name = "Near-close near-front unrounded vowel",
	symbols = { "ɪ", "ɪ̟", "i̞", "e̝" },
	audio = "Near-close near-front unrounded vowel.ogg"
},
{
	name = "Near-close near-front rounded vowel",
	symbols = { "ʏ", "y̞", "y˕", "ø̝" },
	audio = "Near-close near-front rounded vowel.ogg"
},
{
	name = "Near-close near-front compressed vowel",
	symbols = { "ʏ͍", "ɪᵝ" },
	audio = "Near-close near-front rounded vowel.ogg"
},
{
	name = "Near-close near-front protruded vowel",
	symbols = { "ʏ̫", "ʏʷ", "ɪʷ" },
},
{
	name = "Near-close central unrounded vowel",
	symbols = { "ɪ̈", "ɨ̞", "ɘ̝" },
	audio = "Near-close central unrounded vowel.ogg"
},
{
	name = "Near-close central rounded vowel",
	symbols = { "ʊ̈", "ʊ̟", "ʉ̞", "ɵ̝" },
	audio = "Near-close central rounded vowel2.ogg"
},
{
	name = "Near-close central protruded vowel",
	symbols = { "ʊ̫̈", "ʉ̫˕", "ʊ̈ʷ", "ʉ̞ʷ", "ɪ̈ʷ", "ɨ̞ʷ" },
},
{
	name = "Near-close central compressed vowel",
	symbols = { "ʏ̈", "ɨ̞ᵝ" },
},
{
	name = "Near-close near-back unrounded vowel",
	symbols = { "ɯ̞", "ɯ̽" },
	audio = "Near-close near-back unrounded vowel.ogg"
},
{
	name = "Near-close near-back rounded vowel",
	symbols = { "ʊ", "u̞", "o̝" },
	audio = "Near-close near-back rounded vowel.ogg"
},
{
	name = "Near-close near-back protruded vowel",
	symbols = { "ʊ̫", "ʊʷ", "ɯ̽ʷ", "ɤ̝̈ʷ", "u̫˕", "u̞ʷ", "ɯ̞ʷ", "ɤ̝ʷ" },
	audio = "Near-close near-back rounded vowel.ogg"
},
{
	name = "Near-close near-back compressed vowel",
	symbols = { "ʊ͍", "ɯ̽ᵝ", "ɯ̞̈ᵝ", "ɯ̞ᵝ" },
},
-- Close-mid vowels
{
	name = "Close-mid front unrounded vowel",
	symbols = { "e" },
	audio = "Close-mid front unrounded vowel.ogg"
},
{
	name = "Close-mid front rounded vowel",
	symbols = { "ø" },
	audio = "Close-mid front rounded vowel.ogg"
},
{
	name = "Close-mid front compressed vowel",
	symbols = { "ø͍", "eᵝ" },
	audio = "Close-mid front rounded vowel.ogg"
},
{
	name = "Close-mid front protruded vowel",
	symbols = { "ø̫", "øʷ", "eʷ" },
},
{
	name = "Close-mid central unrounded vowel",
	symbols = { "ɘ", "ɤ̈" },
	audio = "Close-mid central unrounded vowel.ogg"
},
{
	name = "Close-mid central rounded vowel",
	symbols = { "ɵ", "ɵ̫", "ɵʷ", "ɘʷ" },
	audio = "Close-mid central rounded vowel.ogg"
},
{
	name = "Close-mid central compressed vowel",
	symbols = { "ø̈", "ɘᵝ" },
},
{
	name = "Close-mid back unrounded vowel",
	symbols = { "ɤ" },
	audio = "Close-mid back unrounded vowel.ogg"
},
{
	name = "Close-mid back rounded vowel",
	symbols = { "o", "o̫", "oʷ", "ɤʷ" },
	audio = "Close-mid back rounded vowel.ogg"
},
{
	name = "Close-mid back compressed vowel",
	symbols = { "o͍", "ɤᵝ" },
},
-- Mid vowels
{
	name = "Mid front unrounded vowel",
	symbols = { "e̞", "ɛ̝" },
	audio = "Mid front unrounded vowel.ogg"
},
{
	name = "Mid front rounded vowel",
	symbols = { "ø̞", "œ̝" },
	audio = "Mid front rounded vowel.ogg"
},
{
	name = "Mid front compressed vowel",
	symbols = { "ø͍˕", "œ͍˔", "e̞ᵝ", "ɛ̝ᵝ" },
},
{
	name = "Mid front protruded vowel",
	symbols = { "ø̫˕", "œ̫˔", "ø̞ʷ", "œ̝ʷ", "e̞ʷ", "ɛ̝ʷ" },
},
{
	name = "Mid central vowel",
	symbols = { "ə" },
	audio = "Mid-central vowel.ogg"
},
{
	name = "Mid central unrounded vowel",
	symbols = { "ə̜", "ɘ̞", "ɜ̝" },
	audio = "Mid-central vowel.ogg"
},
{
	name = "Mid central rounded vowel",
	symbols = { "ə̹", "ɵ̞", "ɞ̝" },
	audio = "Mid central rounded vowel.ogg"
},
{
	name = "Mid back unrounded vowel",
	symbols = { "ɤ̞", "ʌ̝" },
	audio = "ɤ̞ IPA sound.opus"
},
{
	name = "Mid back rounded vowel",
	symbols = { "o̞", "ɔ̝" },
	audio = "Mid back rounded vowel.ogg"
},
-- Open-mid vowels
{
	name = "Open-mid front unrounded vowel",
	symbols = { "ɛ" },
	audio = "Open-mid front unrounded vowel.ogg"
},
{
	name = "Open-mid front rounded vowel",
	symbols = { "œ" },
	audio = "Open-mid front rounded vowel (2).ogg"
},
{
	name = "Open-mid front compressed vowel",
	symbols = { "œ͍", "ɛᵝ" },
	audio = "Open-mid front rounded vowel (2).ogg"
},
{
	name = "Open-mid front protruded vowel",
	symbols = { "œ̫", "œʷ", "ɛʷ" },
},
{
	name = "Open-mid central unrounded vowel",
	symbols = { "ɜ" },
	audio = "Open-mid central unrounded vowel.ogg"
},
{
	name = "Open-mid central rounded vowel",
	symbols = { "ɞ" },
	audio = "Open-mid central rounded vowel.ogg"
},
{
	name = "Open-mid back unrounded vowel",
	symbols = { "ʌ" },
	audio = "PR-open-mid back unrounded vowel2.ogg"
},
{
	name = "Open-mid back rounded vowel",
	symbols = { "ɔ" },
	audio = "PR-open-mid back rounded vowel.ogg"
},
-- Near-open vowels
{
	name = "Near-open front unrounded vowel",
	symbols = { "æ" },
	audio = "Near-open front unrounded vowel.ogg"
},
{
	name = "Near-open central vowel",
	symbols = { "ɐ" },
	audio = "Near-open central unrounded vowel.ogg"
},
{
	name = "Near-open central unrounded vowel",
	symbols = { "ɐ̜", "ɜ̞" },
	audio = "PR-near-open central unrounded vowel.ogg"
},
{
	name = "Near-open central rounded vowel",
	symbols = { "ɐ̹", "ɞ̞" },
	audio = "Near-open central rounded vowel.ogg"
},
-- Open vowels
{
	name = "Open front unrounded vowel",
	symbols = { "a", "æ̞" },
	audio = "PR-open front unrounded vowel.ogg"
},
{
	name = "Open front rounded vowel",
	symbols = { "ɶ" },
	audio = "Open front rounded vowel.ogg"
},
{
	name = "Open central unrounded vowel",
	symbols = { "ä", "a̠", "ɑ̈", "ɐ̞" },
	audio = "Open central unrounded vowel.ogg"
},
{
	name = "Open central rounded vowel",
	symbols = { "ɒ̈", "ɶ̈" },
	audio = "Open central rounded vowel.ogg"
},
{
	name = "Open back unrounded vowel",
	symbols = { "ɑ" },
	audio = "Open back unrounded vowel.ogg"
},
{
	name = "Nasalized open back unrounded vowel",
	symbols = { "ɑ̃" },
	audio = "Fr-en.ogg",
	article = "Nasal vowel",
},
{
	name = "Open back rounded vowel",
	symbols = { "ɒ" },
	audio = "PR-open back rounded vowel.ogg"
},
{
	name = "R-colored vowel",
	symbols = { "ɚ", "ɝ", "ɹ̩", "ɻ̍" },
	audio = "En-us-er.ogg"
}
}

local file = io.open("wiki-vowels.json", "w")
file:write(lunajson.encode(data))
file:close()
