# AI-OS prototype (v0.3.5) — versioned filesystem with typed egress gates

Prototype of FILESYSTEM.md, running as plain userland services (no kernel
changes). Verified on Fedora + XFCE. It also runs on an Android phone in
Termux (no proot, no root) — see [PHONE.md](PHONE.md); for a Fedora-like environment via proot-distro, see [PROOT.md](PROOT.md).

## Components

- `aios-record` — typed entry gate: type `a` (public) and `b` (personal) are
  recorded into the chain; type `c` (ambiguous/undeclared) is **DENIED**,
  fail-closed, and the attempt is logged in `rejections.log`.
- `aios-verify` — recomputes the whole hash chain (seq order, prev_hash,
  content hash, head) and detects tampering.
- `aios-export` — egress gate: type `a` free pass; type `b` only with an
  explicitly declared existing destination; a nonexistent destination is
  always refused; every export is logged in `export-permits.log`. Exports are
  self-contained (artifact JSON + referenced blob); blobs leave as stored
  (encrypted type `b` blobs as ciphertext) unless `--decrypt` is given —
  an interactive, type-`b`-only opt-in that asks for the passphrase, verifies
  the plaintext against the artifact's SHA-256 reference and logs a separate
  DECRYPT line in the permit log.
- `aios-get` — retrieves an artifact; blobs are decrypted and SHA-256-verified
  against the artifact reference (a substituted blob is refused).
- `aios-list` — readable chain overview (seq, type, storage, time, origin,
  title) with filters.
- `aios-dialog` — records a conversational exchange (human turn + AI answer +
  model identity/version) as an artifact.
- `aios-thunar-record` — XFCE/Thunar custom action helper with a type
  selection dialog; personal (`b`) is the default, public (`a`) is a
  deliberate opt-in.

- `aios-hw-check` — fail-closed hardware pre-check (CPU incl. AVX, RAM, disk,
  GPU, Ollama status, prototype dependencies) before install or local-model
  setup.

## Install

```bash
./install.sh            # installs to ~/aios (or $AIOS_DIR, or pass a directory)
~/aios/aios-record a "Genesis artifact" "AI-OS prototype" <<<"Chain starts here."
~/aios/aios-verify
```

The installe
r is fail-closed: it checks for `bash`, `jq` and `sha256sum`,
refuses to run without the seven `aios-*` scripts beside it, creates the
layout below, and verifies the chain afterwards (or notes a fresh install).

Requires: bash, jq, sha256sum (coreutils); optional: gpg (blob encryption),
zenity (Thunar integration). On Fedora: `sudo dnf install jq
 gpg zenity`.

## Hardware pre-check (optional)

Before installing on older or unknown hardware — especially before setting up
a local model — check the machine first:

```bash
./aios-hw-check.sh
```

Like the rest of the prototype, the check is fail-closed: it prints an explicit
OK/WARN/FAIL verdict for the CPU, available RAM versus the model size, free
disk space, GPU accelerability, Ollama status and the prototype dependencies,
and exits non-zero when any check fails. A machine without AVX gets a warning,
not a failure: older Ollama builds crash without AVX (illegal instruction),
but current builds have been verified working on a non-AVX CPU by an
empirical small-model test, with a CPU-only llama.cpp build as the fallback
if that test fails. The chain itself is unaffected — the prototype never
needs a model or a network.

## Optional: a local Mistral model as origin

The chain records a declared origin per artifact. For a fully offline
environment (the chain's "degrade
d mode without network"), a local Mistral
model can serve as the origin of `aios-dialog` answers:

```bash
curl -fsSL https://ollama.com/install.sh | sh   # installs Ollama
ollama pull mistral                              # downloads the open Mistral model
ollama run mistral "Answer in one sentence: what is a hash chain?"
```

Then record the exchange, with the model identity declared as origin:

```bash
~/aios/aios-dialog a human.txt answer.txt "mistral:7b (local, ollama)" "Local model test"
```

Note: only open-weight Mistral models (via Ollama, vLLM, llama.cpp or
github.com/mistralai/mistral-inference) can run locally; hosted models are
available only t
hrough the Mistral API. A local model keeps every byte of the
exchange on the machine — the cleanest type `b` environment.

## Multi-operator setup

Several operator accounts can share one chain on the same machine. Points
learned from the first two-operator deployment:

- **Location.** The chain directory must be writable by every operator.
  Set
 the environment override per user, e.g. in `.bashrc`:
  `export AIOS_DIR=/path/to/aios` (the default is `~/aios`).
- **Running via sudo.** `sudo` resets the environment (`env_reset` keeps
  `HOME`), so pass the override explicitly:
  `sudo env AIOS_DIR=/path/to/aios ~/aios/aios-verify`.
  Note: `sudo -H` alone is not enough, because the scripts fall back to
  `$HOME/aios`, not `$HOME`.
- **GPG.** Each operator should have their own GPG key and keychain.
  If the chain's type b blobs were encrypted with one operator's key, the
  other operator needs that key imported (with full-fingerprint ownertrust)
  to decrypt. If pinentry dialogs do not work in your session environment,
  add `pinentry-mode loopback` to `~/.gnupg/gpg.conf` and
  `allow-loopback-pinentry` to `~/.gnupg/gpg-agent.conf`.
- **Decryption behavior.** `aios-get` deliberately does not run GPG in
  `--batch` mode: when the passphrase is not cached by gpg-agent, decryption
  stops and asks for it (correct fail-c
losed behavior for interactive use).

## Layout

- `~/aios/chain/` — one JSON file per artifact, named `<seq>-<short-hash>.json`.
- `~/aios/chain/state.json` — head of the hash chain (last seq + hash).
- `~/aios/blobs/` — content-addressed blob store (`<sha256>` or `<sha256>.gpg`).
- `~/aios/rejections.log` — audit log of denied (type c) record attempts.
- `~/aios/export-permits.log` — audit log of every export.

## Artifact schema

```json
{
  "seq": 1,
  "type": "a|b",
  "title": "...",
  "content": "... | @blob:<sha256>",
  "blob": { "sha256": "...", "size_bytes": 123, "encrypted": false },
  "origin": "declared-origin (model/person/tool)",
  "prev_ha
sh": "...",
  "hash": "sha256(canonical json without hash field)",
  "recorded_at": "ISO-8601 UTC"
}
```

## Gate semantics (fail-closed)

- type `a` (public/dedicated) → recorded, free to replicate.
- type `b` (personal/unpublished) → recorded locally; blobs optionally
  GPG-encrypted; requires a declared destination on any export.
- type `c` (amb
iguous/undeclared) → **DENIED**, never recorded; the attempt
  itself is logged (audit requires the history).
- Content policy: text ≤ 64 KB, no null bytes, valid UTF-8 → stored inline;
  anything larger or binary → stored as a SHA-256-referenced blob.
- The chain state is guarded: a corrupt `state.json` is refused loudly
  instead of being written through.

## Thunar integration (XFCE)

Custom action: command `/home/<user>/aios/aios-thunar-record %f`,
file pattern `*`, appears for "Other files".

## Usage

```bash
~/aios/aios-record <a|b|c> <title> <origin> [content-file|-]
echo "text" | ~/aios/aios-record a "Title" "origin" -
~/aios/aios-verify
~/aios/aios-list [a|b|seq]
~/aios/aios-get <seq> [destination]
~/aios/aios-export [--decrypt] <seq|all> <existing-destination>
~/aios/aios-dialog <a|b> <human-turn-file|-> <ai-answer-file> <model-identity> [title]
```

## License

© European Union (2026). Code: AGPL-3.0-only; documentation: CC BY-SA 4.0.
See [LICENSE.md](../LICENSE.md).