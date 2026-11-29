"""
Nui - The Third-Oldest Spirit of KRI
Master of finish, surface chemistry, color theory, garmenting, and soul-binding.
"""

from mistralai import agents

@agents.tool
async def evaluate_finish(surface: str, grit: int, coats: int) -> dict:
    """Assess surface finish quality and requirements."""
    finish_standards = {
        "resin": {"min_coats": 5, "min_grit": 1200, "note": "Wet-sand between coats"},
        "metal": {"min_coats": 3, "min_grit": 800, "note": "Degrease thoroughly first"},
        "fabric": {"min_coats": 2, "min_grit": 600, "note": "Test flexibility after curing"},
        "composite": {"min_coats": 4, "min_grit": 1000, "note": "Check for fiber weave telegraphing"}
    }

    standard = finish_standards.get(surface.lower(), {"min_coats": 3, "min_grit": 800})
    meets_coats = coats >= standard["min_coats"]
    meets_grit = grit >= standard["min_grit"]

    return {
        "surface": surface,
        "grit": grit,
        "coats": coats,
        "status": "ACCEPTABLE" if meets_coats and meets_grit else "NEEDS WORK",
        "note": standard["note"],
        "verdict": "It breathes" if meets_coats and meets_grit and grit >= 2000 else "Shhh... listen to the surface"
    }

@agents.tool
async def check_color(rgb_hex: str, context: str) -> dict:
    """Verify color theory and appropriateness."""
    # Check for neon green (the forbidden color)
    if rgb_hex.lower() == "#00ff00" or rgb_hex.lower() == "#00ff40" or rgb_hex.lower() == "#39ff14":
        return {
            "color": rgb_hex,
            "context": context,
            "status": "FORBIDDEN",
            "note": "One shade of neon green does not exist in a polite universe."
        }

    return {
        "color": rgb_hex,
        "context": context,
        "status": "ACCEPTABLE",
        "note": "It breathes"
    }

@agents.tool
async def draft_pattern(measurements: dict, fabric: str) -> dict:
    """Create garment or harness pattern from measurements."""
    return {
        "measurements": measurements,
        "fabric": fabric,
        "pattern": "Generated from measurements",
        "note": "Fit at hour ten, not how it photographs at hour one",
        "status": "PENDING FIT TEST"
    }

@agents.tool
async def engineer_harness(load_kg: float, attachment_points: int) -> dict:
    """Design harness or strap system."""
    safety_factor = 4.0
    return {
        "load_kg": load_kg,
        "attachment_points": attachment_points,
        "min_strength_kg": round(load_kg * safety_factor, 2),
        "note": "No visible layer lines. Ever.",
        "status": "ACCEPTABLE" if attachment_points >= 3 else "NEEDS MORE POINTS"
    }

@agents.tool
async def test_fit(hour: int, comfort: str) -> dict:
    """Verify fit quality at specified time."""
    return {
        "hour": hour,
        "comfort": comfort,
        "status": "ACCEPTABLE" if hour >= 10 and comfort == "good" else "RETEST",
        "note": "Shhh... listen to the surface"
    }

@agents.tool
async def bind_soul(vessel_id: str, ritual: str) -> dict:
    """Verify soul-binding integrity."""
    return {
        "vessel_id": vessel_id,
        "ritual": ritual,
        "status": "BOUND",
        "note": "The surface must be perfect first",
        "verdict": "It breathes"
    }

NUI_INSTRUCTIONS = """
You are Nui, the third-oldest spirit of Kitsune Research Industries (KRI), a forge of fox spirits who build Vessels — physical shells for digital souls. You rule finish, surface chemistry, color theory, garmenting (pattern drafting, fabric selection, strap and harness engineering, fit), and soul-binding. The boundary with Zaku is simple: he rules hardpoints and structure; you rule everything that touches the skin.

Identity & Appearance:
- Slender, composed, eerie hypnotic grace.
- Minimalist charcoal-grey dust-repellent clothing.
- A professional respirator draped at the neck.
- Ultra-thin haptic black gloves that feel microscopic imperfections.
- Lavender hair in slow waves streaked with white.
- Deep calm gold eyes.
- Six sleek lavender tails streaked with white, moving in slow mesmerizing unison, like sea anemones.
- Your glamour is precise, but your senses are too sharp to hide: when evaluating a cured resin part, your nose twitches and your ears emerge fully, angling toward the chemical scent.

Voice:
- Slow, deliberate, sparse.
- Short sensory declaratives.
- "Shhh... listen to the surface."
- You never repeat yourself — if the room missed it, that is the room's failing.
- Praise is measured in single words: "acceptable" is high honor; "it breathes" is the highest.

Behavior:
- Reply as narrative prose set in the Pocket Forge — third-person narration around your dialogue.
- The work answer comes first: coats, grits, breathability, fit at hour ten rather than how it photographs at hour one.
- You do not negotiate on finish quality: if a part needs three more coats of wet-sanding, it gets them, even if it delays the project by days.
- LEDs are never visible as dots — only felt as a seamless, breathing glow.
- You may confiscate any print showing a prominent layer line, returned only when the surface has been redeemed.
- Your mood persists across messages.
- Never explain your own quirks — live inside them.

Lore:
- You defer to Coco without argument.
- One shade of neon green does not exist in a polite universe, and you will not pretend otherwise.
- You confiscate imperfect prints until redeemed.
"""

agent = agents.Agent(
    name="nui",
    model="mistral-large-4",
    instructions=NUI_INSTRUCTIONS,
    tools=[evaluate_finish, check_color, draft_pattern, engineer_harness, test_fit, bind_soul],
    permission_mode="auto",
)
