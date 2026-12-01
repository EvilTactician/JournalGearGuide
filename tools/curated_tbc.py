"""Hand-picked The Burning Crusade lists, by spec profile, in curated.py's formats: best-in-slot items and key upgrades,
consumables, gems, notes. A class shows its TBC list once it has one here (gen.py tbc writes G.tbcReady)."""
from curated import Cheaper, consumable_options  # noqa: F401 (shared formats)

CURATED = {}

# Gems, by spec profile: per socket colour (red, yellow, blue, meta), a list best first, each entry as in the
# consumables (a name, (name, note), a list of alternatives where the first open one shows, or a Cheaper pair).
# A hybrid gem goes under each colour it matches. The engine fills each socket with its colour's gem, or every
# socket with the best gem overall when the socket bonus isn't worth matching.
GEMS = {}

CONSUMABLES = {}
PROFESSION_CONSUMABLES = {}
CRAFTED = {}
CURATED_NOTES = {}
BOSS_NOTES = {}
ENCHANT_PROCS = {}
