"""Catalogue local et installation sélective, sans réseau ni paquet tiers. Python 3.9+."""
import argparse
import json
from pathlib import Path
import re
import shutil
import sys
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
SKILLS = ROOT / "skills"


def fold(s):
    return "".join(c for c in unicodedata.normalize("NFD", s.casefold())
                   if not unicodedata.combining(c))


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def catalog():
    items = {}
    for folder in sorted(SKILLS.iterdir()):
        if folder.name.startswith(".") or not folder.is_dir():
            continue
        name = folder.name
        require(re.fullmatch(r"rbx-[a-z0-9]+(?:-[a-z0-9]+)*", name) and len(name) <= 64,
                f"Nom de fiche incorrect : {name}")
        require(not folder.is_symlink() and not any(p.is_symlink() for p in folder.rglob("*")),
                f"Lien symbolique interdit dans {name}")
        src = (folder / "SKILL.md").read_text(encoding="utf-8")
        header, sep, body = src.partition("\n---\n")
        lines = header.splitlines()
        require(sep and len(lines) == 3 and lines[:2] == ["---", f"name: {name}"]
                and lines[2].startswith("description: "), f"En-tête incorrect : {name}")
        desc = json.loads(lines[2].removeprefix("description: "))
        require(isinstance(desc, str) and 25 <= len(desc) <= 1024, f"Description : {name}")
        title = re.search(r"^# (.+)$", body, re.M)
        require(title and "## Intervention" in body and "## Preuve attendue" in body,
                f"Structure : {name}")
        items[name] = (title[1], body.strip(), desc)
    require(items, "Aucune fiche")
    return items


def check(items):
    def data(name):
        return json.loads((ROOT / "sources" / name).read_text(encoding="utf-8"))
    docs = {a[2] for a in data("docs.json")}
    vids = {v["id"] for v in data("videos.json")}
    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    modules = 0
    for name, (_, body, _) in items.items():
        require(f"(skills/{name}/SKILL.md)" in readme, f"Absent du sommaire : {name}")
        links = re.findall(r"\]\(([^)]+)\)", body)
        require(any(link in docs for link in links), f"Source manquante : {name}")
        for link in links:
            if link.startswith("https://www.youtube.com/watch?v="):
                require(link.split("v=")[-1].split("&")[0] in vids, f"Vidéo hors catalogue : {link}")
            elif link.startswith("https://"):
                require(link in docs, f"Référence hors catalogue : {link}")
            else:
                target = (SKILLS / name / link).resolve()
                require(target.is_relative_to(SKILLS / name) and target.is_file(),
                        f"Lien local incorrect : {name}/{link}")
        for f in (SKILLS / name).rglob("*.luau"):
            require(str(f.relative_to(SKILLS / name).as_posix()) in links, f"Module isolé : {f}")
            modules += 1
    print(f"OK : {len(items)} fiches, {modules} modules et références indexées.")


def install(names, destination, apply):
    target = destination.expanduser().resolve()
    require(not target.is_relative_to(SKILLS), "Destination dans les sources")
    require(not target.exists() or target.is_dir(), "Destination non valide")
    paths = [target / name for name in dict.fromkeys(names)]
    for p in paths:
        require(not p.exists() and not p.is_symlink(), f"Déjà présent, aucun écrasement : {p}")
    for p in paths:
        if apply:
            shutil.copytree(SKILLS / p.name, p)
        print(("Copié : " if apply else "Aperçu : ") + str(p))
    if not apply:
        print("Aucune copie. Ajoute --apply pour confirmer.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    listing = commands.add_parser("list", help="Chercher dans les fiches (accents facultatifs)")
    listing.add_argument("terms", nargs="*")
    commands.add_parser("check", help="Vérifier le catalogue et les références locales")
    commands.add_parser("show", help="Lire une fiche").add_argument("name")
    copy = commands.add_parser("install", help="Prévisualiser ou copier des fiches choisies")
    copy.add_argument("names", nargs="+")
    copy.add_argument("--dest", required=True, type=Path)
    copy.add_argument("--apply", action="store_true")
    args = parser.parse_args()
    items = catalog()
    if args.action == "check":
        check(items)
    elif args.action == "list":
        results = [f"{n:22} {title}" for n, (title, body, desc) in items.items()
                   if all(fold(t) in fold(n + " " + body + " " + desc) for t in args.terms)]
        print("\n".join(results) or "Aucune fiche. Essaie un seul mot.")
    else:
        names = [args.name] if args.action == "show" else args.names
        for n in names:
            require(n in items, f"Fiche inconnue : {n}")
        if args.action == "show":
            print(items[args.name][1])
        else:
            install(args.names, args.dest, args.apply)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError) as error:
        sys.exit(f"Erreur : {error}")
