"""Hand-picked Wrath of the Lich King lists, by spec profile, in curated.py's formats: best-in-slot items and key
upgrades, consumables, gems, notes. A class shows its Wrath list once it has one here (gen.py wotlk writes
G.wotlkReady)."""
from curated import Cheaper, consumable_options  # noqa: F401 (shared formats)

CURATED = {}
PROFESSION_WOTLK = {}
GEMS = {}
CONSUMABLES = {}
PROFESSION_CONSUMABLES = {}
CRAFTED = {}
CURATED_NOTES = {}
BOSS_NOTES = {}
ENCHANT_PROCS = {}
# Bosses a script brings in that simply turn up as the encounter goes (no note needed): the Trials' bosses, Halls
# of Reflection's, Onyxia, Yogg-Saron and Sindragosa
EVENT_BOSSES = {
    "Icehowl", "Lord Jaraxxus", "Eydis Darkbane", "Fjola Lightbane", "Anub'arak", "The Black Knight",
    "Falric", "Marwyn", "Onyxia", "Yogg-Saron", "Sindragosa",
}
