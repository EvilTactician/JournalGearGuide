"""Compares two sim.lua outputs by run and slot: what changed, where, and how often.

usage: python3 rdiff.py old.txt new.txt [--full] [--grep TEXT]

Prints a count of changed runs by class and slot, then each distinct change once (old lines, new lines) with
the runs it happened in. --full lists every run instead of grouping; --grep keeps only runs whose tag contains TEXT."""
import collections
import sys


def load(path):
    """{(run tag, slot): [lines without the tag]} in file order."""
    groups = collections.OrderedDict()
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if not line:
            continue
        tag, _, rest = line.partition(" ")
        slot, _, body = rest.partition(" ")
        # run-wide lines (profile=, dungeons=, glyphs=...) go under their own name
        if "=" in slot:
            slot, body = slot.split("=", 1)[0], rest
        groups.setdefault((tag, slot), []).append(body)
    return groups


def main():
    args = sys.argv[1:]
    full = "--full" in args
    grep = None
    if "--grep" in args:
        grep = args[args.index("--grep") + 1]
    paths = [a for a in args if not a.startswith("--") and a != grep]
    old, new = load(paths[0]), load(paths[1])
    keys = list(old) + [k for k in new if k not in old]
    if grep:
        keys = [k for k in keys if grep in k[0]]
    changed = [k for k in keys if old.get(k) != new.get(k)]
    runs = {k[0] for k in keys}
    print("runs compared: %d, slots: %d, changed slots: %d in %d runs"
          % (len(runs), len(keys), len(changed), len({k[0] for k in changed})))
    if not changed:
        return
    by = collections.Counter((k[0].split(":")[0], k[1]) for k in changed)
    print("\nchanged slots by class and slot:")
    for (cls, slot), n in sorted(by.items()):
        print("  %-8s %-22s %d" % (cls, slot, n))
    print()
    if full:
        for k in changed:
            print("== %s %s" % k)
            for l in old.get(k, []):
                print("  - " + l)
            for l in new.get(k, []):
                print("  + " + l)
        return
    # the same change in many runs is shown once
    same = collections.OrderedDict()
    for k in changed:
        sig = (k[1], tuple(old.get(k, [])), tuple(new.get(k, [])))
        same.setdefault(sig, []).append(k[0])
    for (slot, o, n), tags in same.items():
        print("== %s, %d run(s): %s%s" % (slot, len(tags), ", ".join(tags[:4]), " ..." if len(tags) > 4 else ""))
        for l in o:
            if l not in n:
                print("  - " + l)
        for l in n:
            if l not in o:
                print("  + " + l)


if __name__ == "__main__":
    main()
