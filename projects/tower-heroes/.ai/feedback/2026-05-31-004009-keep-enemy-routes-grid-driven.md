---
id: 2026-05-31-004009-keep-enemy-routes-grid-driven
created_at: 2026-05-31T00:40:09+02:00
scope: project
applies_to: tower-heroes
---

# Feedback: Keep enemy routes grid driven

## Rule

Tower Heroes enemy movement must retain the solver's grid-shaped regular-terrain waypoint chain, including canonical 90-degree turns. Do not smooth, simplify, collapse, B-line, line-of-sight shortcut, or diagonally cut regular-terrain route waypoints. Remove zigzag-producing fallback steering without changing the legal route shape. Static obstacles must restructure the route using their collider-derived navigation footprint only, with the red line showing that same route.

## Why

The reverted zigzag cleanup removed rapid zigzagging by making enemies B-line between distant points, which broke the established grid movement rule.

## When To Apply

Apply before any Tower Heroes change to enemy pathfinding, movement constraints, obstacle repulsion, fallback displacement, route reuse, path indicators, or static-obstacle blocking.

## Source

user correction on 2026-05-31
