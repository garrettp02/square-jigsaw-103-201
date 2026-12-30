# Minimum square polyomino puzzles for odd tiling counts from 103 to 201

**Garrett Parr** · Preprint · 30 December 2026

[Read the paper](preprint.pdf) · [See all 50 minimum pairs](minima.csv) · [Download the paper source](hexagon-source.zip)

How small can a square jigsaw be if it must have exactly 103 solutions? An 8 × 8 tray with 13 pieces works. A puzzle with 189 solutions fits on a smaller 6 × 6 tray. This project examines all 50 odd targets from 103 through 201, minimizing the side first and the number of pieces second.

| Smallest side | 6 | 7 | 8 | 9 | 10 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Number of targets | 1 | 9 | 21 | 16 | 3 |

Only 107, 171 and 179 require a 10 × 10 square. Each first occurs at 16 pieces. Across all targets the search yields 68 distinct optimal puzzles. Thirty-eight targets have just one optimal puzzle. Forbidding holes changes 16 minima.

### Counting conventions

Pieces are edge-connected sets of grid cells. They may rotate, reflect and translate. Equal copies are interchangeable. A rotation or reflection of the entire tray contributes a distinct solution exactly when the cell partition changes. The main model allows holes. The variant checks each piece in isolation using four-neighbor paths to the exterior.

The [CSV](minima.csv) gives full internal-edge masks for every unrestricted optimum and one witness mask per hole-free minimum. Redundant internal edges explain differences from some illustrated decimal masks. For example, 35685 and 39781 give the same partition on side eight. See Section 2 for decoding.

### Reproduce the computation

Download the repository as a ZIP and extract it, or clone it. In the repository root, run the following in Bash on Linux with GNU C++, OpenMP and Python 3.10 or newer. Keep assertions enabled. The PDF comparison also uses Poppler and PyMuPDF.

```bash
bash assemble.sh
unzip supplement.zip -d supplement
unzip verification.zip -d verification
(cd supplement && bash review.sh)
(cd verification && THREADS=3 bash run.sh quick ..)
```

- [Computational supplement](parts/) is stored in numbered parts. The first command joins the parts and verifies the resulting ZIP against its SHA-256 digest. The archive includes the search code, candidate tables, witness lists and symmetry calculations. The short check compares stored evidence. In a fresh extraction run `bash review.sh --full` to repeat the original search and counts.
- [Additional computation](verification.zip) builds symmetric groups of pieces and combines them to reconstruct the candidate set. Quick mode uses stored exclusion counts and recounts the winning examples. Run `(cd verification && THREADS=3 bash run.sh full ..)` from the repository root to regenerate all 148,942 counts and compare against the preprint. Each archive has a README with resource estimates, cutoffs and implementation details.
- [TeX source](hexagon-source.zip) includes main.tex and all 53 vector figures. Run `pdflatex main.tex` twice inside a clean extraction.

### Provenance and review status

Garrett Parr initiated and directed the project. OpenAI ChatGPT and its delegated agents developed the arguments, wrote and ran the programs, searched the literature, and prepared the text and figures. The additional computation was written after the initial draft was available. The computational checks are internal to this project. No part has yet been independently checked and understood by a human. This preprint has not been peer reviewed.

To report a discrepancy, please open an issue with the target, side length, piece count, mask or shape list, and reproduction steps.

### Related work and terms

- [Erich Friedman, Math Magic, August 2011, question 2](https://erich-friedman.github.io/mathmagic/0811.html)
- [Jadyn Sopha, Minimum square polyomino puzzles with odd solution counts through 101](https://hexagonmath.org/2612.01476v1), Hexagon, 12 December 2026.

The paper and data use [CC BY 4.0](LICENSE-CC-BY-4.0.txt). The code uses [MIT](LICENSE-MIT.txt). See [credits and license scope](NOTICE.md).
