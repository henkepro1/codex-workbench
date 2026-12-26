# Attempt: Enemy Route Zigzag Smoothing Regression

Date: 2026-05-30
Status: failed

## Goal

Remove rapid enemy zigzagging around obstacles while preserving existing movement constraints and route legality.

## Context

The previous pass simplified `EnemyRoutePlan.WorldPoints` in `EnemyPathService` while preserving the solver subcell path. The red route indicator and enemy movement both consume the shared world-point chain.

## Attempted Steps

1. Added `EnemyRoutePlan.SubcellLevels` so subcell topology metadata no longer depended on one-to-one world points.
2. Greedily simplified same-level regular-terrain world-point spans using direct-traversal checks.
3. Preserved connector, checkpoint, level-transition, route-start, and route-end anchors.

## Failure Or Error

The rapid zigzagging improved, but the resulting pathing looks stranger and appears not to follow the previous movement constraints. Enemies also appear to avoid all visual pixels associated with some static obstacles even when the physical collider is small.

## Suspected Cause

The shared movement route was changed in a way that violated the intended grid-driven route shape. Regular terrain movement must retain the solver's canonical subcell turns rather than B-line between distant waypoints. The static-obstacle avoidance footprint may also be broader than its collider, but that must be audited independently rather than compensated for inside movement.

## Next Recommended Approach

Audit movement legality and static-obstacle footprint registration separately. Identify the exact fallback producing rapid zigzagging and remove that fallback without changing the canonical grid route. Identify the exact authority producing the avoidance footprint before changing obstacle code.

## Things Not To Retry

- Do not reintroduce route smoothing, waypoint collapsing, diagonal shortcutting, or B-lining.
- Do not compensate by changing body radius, obstacle inflation, or collider semantics.
- Do not infer blocking from sprite pixels, render bounds, or texture coverage.
- Do not hide the issue with preview-only path rendering.
