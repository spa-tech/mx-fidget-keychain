"""Render the three printable parts and check closed, consistently wound ASCII STLs."""
from collections import Counter
from pathlib import Path
import argparse
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PARTS = ("frame", "cover", "coupon")


def validate(path):
    vertices = [tuple(map(float, line.split()[1:])) for line in
                path.read_text().splitlines() if line.strip().startswith("vertex ")]
    if not vertices or len(vertices) % 3:
        raise ValueError(f"{path} has incomplete facets")
    edges = Counter()
    volume = 0.0
    for i in range(0, len(vertices), 3):
        a, b, c = vertices[i:i+3]
        edges.update([(a, b), (b, c), (c, a)])
        volume += sum(a[k] * (b[k-2]*c[k-1] - b[k-1]*c[k-2]) for k in range(3)) / 6
    if volume <= 0 or any(a == b or n != 1 or edges[b, a] != 1
                          for (a, b), n in edges.items()):
        raise ValueError(f"{path} failed the volume or edge check")
    size = [round(max(v)-min(v), 3) for v in zip(*vertices)]
    print(f"{path.name}: {len(vertices)//3} facets, {size} mm, {volume:.2f} mm^3")
    return size, volume


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--openscad", default="openscad")
    parser.add_argument("--check", action="store_true", help="Compare against tracked STLs")
    args = parser.parse_args()
    target = ROOT / "build"
    target.mkdir(exist_ok=True)
    for part in PARTS:
        out = target / f"{part}.stl"
        subprocess.run([args.openscad, "--export-format", "asciistl", "-D",
                        f'part="{part}"', "-o", str(out), str(ROOT / "src/six-key-mx.scad")],
                       check=True)
        size, volume = validate(out)
        if args.check:
            ref, expected = validate(ROOT / "stl" / out.name)
            if size != ref or abs(volume - expected) > 0.001 * expected:
                raise ValueError(f"Check the dimensions and volume of the tracked {out.name}")
