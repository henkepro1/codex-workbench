---
id: 2026-05-30-105450-preserve-enemy-movement-laws-and-core-loop
created_at: 2026-05-30T10:54:50+02:00
scope: project
applies_to: tower-heroes
---

# Feedback: Preserve enemy movement laws and core loop

## Rule

Before any Tower Heroes enemy movement, pathfinding, waypoint, route-smoothing, collision, static-obstacle, crowd, or path-indicator edit, follow projects/tower-heroes/rules/enemy-movement-preservation-protocol.md. Preserve solver topology, canonical body-clear and blocker authority, static-obstacle footprint semantics, connector authority, crowd pushing, and the core gameplay loop. Do not infer blocking from visual pixels or render bounds. Do not change route legality, body radius, walkability, obstacle inflation, blocker footprint, or collider semantics unless the user explicitly approves that mechanic change.

## Why

A zigzag cleanup appeared to change path shape and obstacle behavior. Future fixes must isolate the broken invariant without silently redefining valid movement space.

## When To Apply

Apply before inspecting, planning, or editing any Tower Heroes enemy navigation or obstacle-avoidance behavior, including visual route cleanup that shares route data with movement.

## Source

user correction on 2026-05-30
