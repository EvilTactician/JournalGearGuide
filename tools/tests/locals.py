"""Finds a local used above the line that declares it: Lua then reads a global of that name (nil), and the call
fails only when that line runs in game. The harness doesn't load Gear.lua, so this catches it there too.

usage: python3 locals.py <addon folder>"""
import os
import re
import sys

DECL = re.compile(r"^local\s+function\s+([A-Za-z_]\w*)|^local\s+([A-Za-z_][\w,\s]*?)\s*(?:=|$)")


def code(line):
    """A line without its comment and string contents (roughly: enough for names)."""
    line = re.sub(r'"(?:[^"\\]|\\.)*"', '""', line)
    line = re.sub(r"'(?:[^'\\]|\\.)*'", "''", line)
    return line.split("--", 1)[0]


def check(path):
    lines = [code(l) for l in open(path, encoding="utf-8", errors="replace")]
    first = {}
    for n, l in enumerate(lines):
        m = DECL.match(l)
        if not m:
            continue
        names = [m.group(1)] if m.group(1) else [x.strip() for x in m.group(2).split(",")]
        for name in names:
            if name and name not in first:
                first[name] = n
    problems = []
    for name, at in first.items():
        use = re.compile(r"(?<![\w.:])" + re.escape(name) + r"\b")
        own = re.compile(r"\blocal\s+(?:function\s+)?" + re.escape(name) + r"\b")
        nested = None
        for n in range(at):
            # (a nested local of the same name, declared above the use, is its own)
            if own.search(lines[n]):
                nested = n
                continue
            if use.search(lines[n]) and nested is None:
                problems.append("%s:%d: %s used before its local on line %d" % (os.path.basename(path), n + 1, name, at + 1))
                break
    return problems


def main():
    folder = sys.argv[1]
    problems = []
    for f in sorted(os.listdir(folder)):
        if f.endswith(".lua") and not f.startswith("Data"):
            problems += check(os.path.join(folder, f))
    for p in problems:
        print(p)
    print("locals checked: %d problem(s)" % len(problems))
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    main()
