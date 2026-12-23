"""Display equations and code blocks print between paragraphs, unnumbered.

A display equation or code block standing alone in the body prints where it was
written and takes no number or letter, so the paragraphs around it count as if
it were not there. One inside a list item hangs under that item's text. One
inside a paragraph's own text leaves the paragraph whole.
"""
from pathlib import Path
import sys
import tempfile

try:
    import pymupdf
    import typst
except ImportError as exc:
    raise SystemExit(
        "This regression check requires the Python packages 'typst' and 'pymupdf'."
    ) from exc


REPO_ROOT = Path(__file__).resolve().parent.parent
FIXTURE = REPO_ROOT / "dev_assets" / "test_body_blocks.typ"
# Reading order. Typst sets an equation in math letters, so `𝑥` is not `x`.
EXPECTED = [
    "1. Alpha", "𝑥", "topcode", "2. Bravo", "a. Charlie", "𝑦", "nestedcode",
    "Delta", "b. Echo", "3. Foxtrot", "𝑧", "and runs on", "4. Golf",
]


def lines():
    with tempfile.TemporaryDirectory() as directory:
        output = Path(directory) / "body.pdf"
        typst.compile(
            str(FIXTURE),
            output=str(output),
            root=str(REPO_ROOT),
            font_paths=[str(REPO_ROOT), str(REPO_ROOT / "fonts")],
        )
        with pymupdf.open(output) as document:
            words = [word for page in document for word in page.get_text("words")]
    rows = []
    for x, y0, _, y1, text, *_ in sorted(words, key=lambda w: (w[1] + w[3]) / 2):
        middle = (y0 + y1) / 2
        if rows and middle - rows[-1][0] < 4:
            rows[-1][1].append((x, text))
        else:
            rows.append((middle, [(x, text)]))
    return [sorted(row) for _, row in rows]


def main() -> int:
    printed = [(" ".join(text for _, text in row), row) for row in lines()]
    position = -1
    found = {}
    for expected in EXPECTED:
        matches = [i for i, (text, _) in enumerate(printed) if text.startswith(expected)]
        if len(matches) != 1 or matches[0] <= position:
            raise AssertionError(
                f"{expected!r} is not printed once, in order: {[text for text, _ in printed]}"
            )
        position = matches[0]
        found[expected] = printed[position][1]

    item_text = found["a. Charlie"][1][0]
    code = found["nestedcode"][0][0]
    if abs(code - item_text) > 1:
        raise AssertionError(f"Nested code sits at x={code:.1f}pt, its item's text at {item_text:.1f}pt")

    print(f"Body-block check passed: {len(EXPECTED)} lines in order.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
