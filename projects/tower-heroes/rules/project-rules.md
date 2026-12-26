# Tower Heroes Project Rules

These rules apply before changing the linked live project at:

`D:\GameProjects\TowerHeroes(x)\TowerHeroes`

## Required Rule Sources

- Global live-project policy: `rules/live-project-code-rules.md`
- Token-friendly rules index: `.ai/rules/index.json`
- Existing source-side project rules: `D:\GameProjects\TowerHeroes(x)\CodeRules.txt`
- Ramp/enemy movement protocol: `projects/tower-heroes/rules/ramp-traversal-root-fix-protocol.md`
- Enemy movement preservation protocol: `projects/tower-heroes/rules/enemy-movement-preservation-protocol.md`
- Project context: `projects/tower-heroes/.ai/index.json`
- Unity context: `projects/tower-heroes/.ai/engine/unity/index.json`

## Project-Specific Overlay

- Treat `D:\GameProjects\TowerHeroes(x)\CodeRules.txt` as an active project-specific rules file.
- The source-side rules include strict dependency ownership, lifecycle, scene reference, singleton, and editor wiring constraints.
- If the global policy and `CodeRules.txt` differ, use the stricter rule unless the user explicitly overrides it for the current task.
- Do not change Tower Heroes gameplay mechanics unless the user explicitly requests a mechanic change.
- Enemy movement fixes must preserve physical route rules. Do not fix stuck enemies by teleporting, snapping, ghosting, disabling collision, bypassing blockers, or otherwise moving enemies through invalid space. Root-fix the route, level, connector, collision, or constraint bug that produced the bad movement state.
- Before every enemy pathfinding, waypoint, route-smoothing, collision, static-obstacle, crowd, or path-indicator edit, follow `projects/tower-heroes/rules/enemy-movement-preservation-protocol.md`. Do not change route legality, obstacle footprint, body radius, walkability, connector behavior, or the core gameplay loop unless the user explicitly approves that mechanic change.
- Preserve the accepted enemy-movement baseline in the preservation protocol: solo movement follows route heading directly, proactive static-obstacle repulsion and rejected-move synthetic lateral slip stay removed, hard body-clear safety clamps stay enabled, and crowd interaction remains constrained by legal movement space.
- Before every ramp, connector, stuck enemy, or narrow-passage movement edit, follow `projects/tower-heroes/rules/ramp-traversal-root-fix-protocol.md` and explicitly pass its step gate.
- Record every external Tower Heroes edit with `scripts/record-project-change.ps1`. Keep the `-Summary` short and verb-led (one clause, ~60 chars). The full rationale belongs in the JSON body fields (`mechanics_preserved`, `follow_up_fixes`, etc.), not in the filename. The script caps the filename slug at 60 chars to stay under Windows' 260-char path limit.
