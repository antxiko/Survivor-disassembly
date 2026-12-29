# Survivor - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Survivor** (Topo Soft, 1987) for the MSX, a tape.

- **100 %** of the binary explained: 11,206 bytes of code and 38,795 of named data; not one byte unassigned.
- **75.8 %** of the instructions commented, 719 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The whole ship, room by room: [THE SHIP](docs/THE-SHIP.md).
- The encrypted ending and the misleading numbers: [SECRETS](docs/SECRETS-AND-CURIOSITIES.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Survivor-disassembly/>
(in Spanish: <https://antxiko.github.io/Survivor-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `survivor.tsx` (sha1 `2125fa25...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
