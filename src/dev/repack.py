# Rebuilds the single-file Yen.luau from src/Yen.luau after a change to the logic only.
#
# It does what src/dev/Pack.luau does to the logic in Studio (drops indentation, blank lines and
# comment-only lines) and keeps the design and icon lines of the Yen.luau that is already there.
# A change to the design itself still has to go through Pack in Studio.
#
#   python src/dev/repack.py check    says whether Yen.luau matches src/Yen.luau
#   python src/dev/repack.py write    rebuilds Yen.luau
import io, os, sys

mode = sys.argv[1] if len(sys.argv) > 1 else "check"
root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
NL = chr(10)

src = io.open(os.path.join(root, "src", "Yen.luau"), encoding="utf-8", newline="").read()
old = io.open(os.path.join(root, "Yen.luau"), encoding="utf-8", newline="").read()
old_lines = old.split(NL)
embed_at = next(i for i, line in enumerate(old_lines) if line.startswith("local EMBED = "))
icons_at = next(i for i, line in enumerate(old_lines) if line.startswith("local ICONS = "))
assert icons_at > embed_at, "the design lines are not where they are expected"

out = []
for line in src.split(NL):
    s = line.strip()
    if "--@EMBED" in s:
        out.extend(old_lines[embed_at:icons_at])
    elif "--@ICONS" in s:
        out.append(old_lines[icons_at])
    elif s != "" and not s.startswith("--"):
        out.append(s)
built = old_lines[0] + NL + NL.join(out) + NL

if mode == "write":
    io.open(os.path.join(root, "Yen.luau"), "w", encoding="utf-8", newline="").write(built)
    print("Yen.luau written:", len(built), "characters")
else:
    print("Yen.luau matches src/Yen.luau:", built == old)
