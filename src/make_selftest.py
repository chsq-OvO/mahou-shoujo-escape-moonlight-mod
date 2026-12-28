# -*- coding: utf-8 -*-
import os
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
host = open(os.path.join(root, "new_mod", "factory", "cosmetic_restraints.gd"), encoding="utf-8").read()
tests = open(os.path.join(root, "selftest", "tests.gd"), encoding="utf-8").read()
out = host.rstrip() + "\n" + tests
os.makedirs(os.path.join(root, "selftest", "compiled"), exist_ok=True)
path = os.path.join(root, "selftest", "cosmetic_restraints_selftest.gd")
open(path, "w", encoding="utf-8", newline="\n").write(out)
print(path, "lines", out.count("\n") + 1)
