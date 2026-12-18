# Changelog

Notable changes to slim. Every change to SPEC.md gets a heading
`### DATE · N.M@VERSION` naming each clause version it records, then
the reason; `ris check spec` asks for one per version.

## v0.5.0 · 2026-12-18

Follows ris 0.2.0: the new def signature (ris SPEC 7.7) and the .ri
rename. Code written for v0.4.0 and older ris does not build here.

### 2026-11-13 · 1.8@887a2e04

ris renamed `--emit-iyimod`/`--use-iyimod` to `--emit-rimod`/`--use-rimod`
with the .ri rename; the clause names the new flags.

### 2026-11-13 · 1.1@7c00ff30, 1.2@110945f4, 1.3@698d98bc, 1.4@b12a8f79

### 2026-11-13 · 1.5@51c6fd0d, 1.6@b9077fee, 1.7@8b751ef1, 1.8@b7fc01c2

### 2026-11-13 · 1.9@64059034, 1.10@5179ba4b, 2.1@75c0f7a1, 2.2@b83e6678

### 2026-11-13 · 2.3@8f05d8d6, 2.4@9e4e098d, 2.5@1a53c9e8, 2.6@eaad276e

### 2026-11-13 · 2.7@7846ebf3, 2.8@ca0d4390, 2.9@32ccb720, 2.10@c7137fc9

### 2026-11-13 · 3.1@e7f208e3, 3.2@4b05c695, 3.3@6ece4cbb, 3.4@be7c4fb6

### 2026-11-13 · 3.5@b8b7d07a, 3.6@f7cbc522, 3.7@96ec6970, 3.8@75357434

### 2026-11-13 · 3.9@ee770345, 3.10@78258567, 3.11@614f69f4, 4.1@6743b5c0

### 2026-11-13 · 4.2@df619e15, 4.3@3ac1c3d6, 4.4@693d566c, 4.5@d2f5d120

### 2026-11-13 · 4.6@4a571cc7

* 1.1-4.6: the first spec, written from the code, README.md and
  TEMPLATES.md. Every check of slim_test.ri, streaming_test.ri and
  test/refused/ is now a spec block at the end of slim.ri; the
  fixtures render through both `render` and `render_string`.
* splat-once.slim's class and splat calls record their order in an
  Atomic, as spec blocks run as tasks (ris SPEC 5.1).
