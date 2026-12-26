# Enemy Movement Preservation Protocol

This rule applies to every Tower Heroes change involving enemy pathfinding, route plans, waypoint generation, route smoothing, collision constraints, static obstacles, crowd movement, ramps, connectors, narrow passages, path indicators, or movement recovery.

## Non-Negotiable Goal

Enemy movement bug fixes must preserve the established gameplay loop and movement laws.

A visual cleanup, optimization, or bug fix must not silently change where enemies are allowed to move, which obstacles they avoid, how much clearance they require, which route they choose, or whether a tower placement blocks a route. If a correct fix requires a mechanic change, stop and ask for explicit approval before editing.

## Canonical Authorities

- The solver's legal subcell path remains the topology authority.
- Regular terrain movement follows the solver's grid-shaped waypoint chain. Preserve its canonical subcell turns, including the expected 90-degree path shape.
- Canonical navigation-blocked and body-clear checks remain the traversal authority.
- Connector lane progress and connector-owned body-clear remain the ramp authority.
- Enemy-enemy pushing remains enabled and constrained by legal movement space.
- Rendering, sprite pixels, preview lines, and debug lines are not movement authorities.
- Recovery logic is not allowed to redefine valid movement space.

## Static Obstacle Rule

Before changing movement around a static obstacle, identify and record:

1. The obstacle's physical collider footprint.
2. Its navigation-blocked subcells.
3. Its build-blocked subcells.
4. Any authored footprint or occupancy registration.
5. Any sprite, texture, or tile pixels that are visual-only.

Do not infer avoidance space from sprite pixels, sprite bounds, texture coverage, or an entire asset rectangle unless the existing authored gameplay contract explicitly defines that area as blocked.

Do not broaden or shrink static-obstacle avoidance as a side effect of fixing pathing. If existing obstacle registration is too broad or too narrow, treat that as a separate obstacle-footprint bug and present the exact current footprint versus intended footprint before changing it.

Static obstacles must restructure the solver route through collider-derived navigation-blocked subcells. Do not add a second proactive repulsion or lateral-steering field around static obstacles; hard body-clear remains the safety gate if route state and occupancy temporarily disagree.

## Confirmed Runtime Contract

The accepted post-fix behavior was manually verified in Play mode on 2026-06-01.

- Solo regular-terrain movement follows the route heading directly. It must not apply proactive blocked-subcell repulsion.
- A rejected primary movement must not spawn synthetic preferred or alternate lateral-slip candidates.
- Hard body-clear clamping and binary-search displacement remain legal constraint-safety behavior. Do not remove or reinterpret them as zigzag recovery.
- Crowd steering and neighbor constraints remain enabled for real enemy interactions and remain subordinate to route legality and hard body-clear.
- Static-obstacle navigation footprint remains authored collider overlap plus physical enemy body radius. Sprite bounds, animation frames, and visible pixels remain visual-only.

## Grid Route Shape Rule

Do not smooth, simplify, or shortcut regular-terrain route waypoints.

- Keep the solver's legal subcell path unchanged.
- Keep the regular-terrain world-point chain aligned with the solver's grid subcells.
- Do not B-line, cut diagonally across grid turns, collapse 90-degree corners, or add line-of-sight shortcutting.
- The red path indicator must reflect the same real grid-driven route used by movement.
- Connector-specific guide points remain allowed only where existing connector traversal logic already owns the route.

## Required Step Gate

Before every enemy movement edit, state:

1. The exact existing gameplay rule being preserved.
2. The exact bug being fixed.
3. The current authority that decides legality: solver topology, navigation blocker, body-clear, connector lane, crowd constraint, or obstacle footprint.
4. The evidence that identifies the root cause.
5. The exact file and function being changed.
6. Why the patch cannot change route legality or the core gameplay loop.
7. The focused before/after verification matrix.

If any answer is unclear, do not edit code.

## Forbidden Fix Shapes

Do not implement or reintroduce:

- Teleporting, snapping, ghosting, rollback relocation, or bypass displacement.
- Visual-only path cleanup that disagrees with actual enemy movement.
- Route smoothing, waypoint collapsing, diagonal shortcutting, or B-lining across the grid route.
- Broad avoidance derived from sprite pixels or render bounds.
- Proactive static-obstacle repulsion or synthetic left/right slip fallback layered on top of a valid collider-derived grid route.
- Changed body radius, blocker footprint, collider semantics, obstacle inflation, or walkability without explicit user approval.
- Route recovery that silently selects a different legality model.
- Stall recovery as the primary answer to a pathing or traversal bug.
- A combined patch that changes pathfinding, obstacle footprint, and movement constraints without isolating which invariant was broken.

## Verification Gate

An enemy movement change is not accepted until:

- `dotnet build D:\GameProjects\TowerHeroes(x)\TowerHeroes\Assembly-CSharp.csproj --no-restore` succeeds.
- The changed movement law is named explicitly and confirmed unchanged.
- Solo enemies are tested around representative static obstacles with small colliders.
- Narrow passages are tested separately.
- Ramp traversal is tested in both directions when the change can affect connectors.
- Enemy-enemy pushing remains enabled.
- The red path indicator agrees with actual legal movement.
- Any changed obstacle footprint is separately documented and explicitly approved.
