#!/usr/bin/env python3
# Copyright (C) 2026 Alexandre Lindsey -- LPPL 1.3c or later (see README.md).
"""Load and compile time of studium, recorded once per version.

Usage (from the repository root):
    python3 perf/perf.py [--reps 5] [--engine pdflatex] [--no-demos] [--record]

Measures, with the .sty/.cls of the repository (TEXINPUTS points at it):
  * load time: an empty article with \\usepackage{studium} (every module),
    with each module alone, and an empty studium-report document; the time
    of a document that only loads article is subtracted ("load" column);
  * compile time of every demo (demo/*.tex), one LaTeX run each after a
    first run that fills the caches (minted, svg).
Each time is the median of --reps runs (wall clock).

--record writes the result to perf/results/<version>.json (the version of
studium.sty), so that the versions can be compared:
    python3 perf/perf.py --compare 0.8.0 0.8.1
"""
import argparse, glob, json, os, re, shutil, statistics, subprocess, sys, tempfile, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RESULTS = os.path.join(ROOT, "perf", "results")
MODULES = ["core", "floatbase", "floats", "figure", "table", "code", "math", "refs",
           "bib", "units", "chem", "columns", "data", "theorem", "glossary",
           "callout", "check", "title", "contrib"]


def version():
    text = open(os.path.join(ROOT, "studium.sty"), encoding="utf8").read()
    m = re.search(r"\\ProvidesPackage\{studium\}\[(\S+) V(\S+)", text)
    return (m.group(2), m.group(1)) if m else ("unknown", "")


def env():
    e = dict(os.environ)
    sep = ";" if os.name == "nt" else ":"
    paths = [ROOT, os.path.join(ROOT, "demo"), os.path.join(ROOT, "support")]
    e["TEXINPUTS"] = sep.join(["."] + paths) + sep
    return e


def run_latex(engine, workdir, name):
    t = time.perf_counter()
    p = subprocess.run([engine, "-interaction=nonstopmode", "-shell-escape", name],
                       cwd=workdir, env=env(), stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT)
    return time.perf_counter() - t, p.returncode


def median_time(engine, workdir, name, reps):
    run_latex(engine, workdir, name)                     # warm the caches
    return statistics.median(run_latex(engine, workdir, name)[0] for _ in range(reps))


def load_times(engine, reps, workdir):
    docs = {"(article only)": r"\documentclass{article}",
            "studium (all)": r"\documentclass{article}\usepackage{studium}",
            "studium-report": r"\documentclass{studium-report}"}
    for m in MODULES:
        docs["studium-" + m] = r"\documentclass{article}\usepackage{studium-%s}" % m
    times = {}
    for i, (label, preamble) in enumerate(docs.items()):
        name = "load%02d.tex" % i
        with open(os.path.join(workdir, name), "w") as f:
            f.write(preamble + "\n\\begin{document}x\\end{document}\n")
        times[label] = median_time(engine, workdir, name, reps)
    base = times.pop("(article only)")
    return {k: round(v - base, 3) for k, v in times.items()}, round(base, 3)


def demo_times(engine, reps, workdir):
    for d in ("images", "code", "sources"):
        src = os.path.join(ROOT, "support", d)
        if os.path.isdir(src):
            shutil.copytree(src, os.path.join(workdir, d), dirs_exist_ok=True)
    times = {}
    for path in sorted(glob.glob(os.path.join(ROOT, "demo", "demo-*.tex"))):
        name = os.path.basename(path)
        shutil.copy(path, workdir)
        times[name[:-4]] = round(median_time(engine, workdir, name, reps), 3)
    return times


def show(result):
    print("studium %s (%s), %s, median of %d runs" %
          (result["version"], result["date"], result["engine"], result["reps"]))
    print(result.get("tex", ""))
    print("\nLoad time (s, minus an empty article: %.3f s)" % result["article_s"])
    for k, v in result["load_s"].items():
        print("  %-22s %7.3f" % (k, v))
    if result.get("demos_s"):
        print("\nDemos, one run (s)")
        for k, v in result["demos_s"].items():
            print("  %-28s %7.3f" % (k, v))
        print("  %-28s %7.3f" % ("total", sum(result["demos_s"].values())))


def compare(a, b):
    ra, rb = (json.load(open(os.path.join(RESULTS, v + ".json"))) for v in (a, b))
    print("%-30s %8s %8s %7s" % ("", a, b, "change"))
    for part in ("load_s", "demos_s"):
        for k in ra.get(part, {}):
            if k in rb.get(part, {}):
                x, y = ra[part][k], rb[part][k]
                pct = (y - x) / x * 100 if x else 0
                print("%-30s %8.3f %8.3f %+6.0f%%" % (k, x, y, pct))


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--engine", default="pdflatex")
    ap.add_argument("--reps", type=int, default=5)
    ap.add_argument("--no-demos", action="store_true")
    ap.add_argument("--record", action="store_true")
    ap.add_argument("--compare", nargs=2, metavar=("OLD", "NEW"))
    a = ap.parse_args()
    if a.compare:
        compare(*a.compare)
        sys.exit(0)
    ver, date = version()
    with tempfile.TemporaryDirectory() as wd:
        load, article = load_times(a.engine, a.reps, wd)
        demos = {} if a.no_demos else demo_times(a.engine, max(1, a.reps // 2), wd)
    tex = subprocess.run([a.engine, "--version"], stdout=subprocess.PIPE,
                         text=True).stdout.split("\n")[0]
    result = {"version": ver, "date": date, "engine": a.engine, "tex": tex,
              "machine": os.uname().nodename if hasattr(os, "uname") else "",
              "reps": a.reps,
              "article_s": article, "load_s": load, "demos_s": demos}
    show(result)
    if a.record:
        os.makedirs(RESULTS, exist_ok=True)
        out = os.path.join(RESULTS, ver + ".json")
        json.dump(result, open(out, "w"), indent=2)
        print("\nRecorded in", os.path.relpath(out, ROOT))
