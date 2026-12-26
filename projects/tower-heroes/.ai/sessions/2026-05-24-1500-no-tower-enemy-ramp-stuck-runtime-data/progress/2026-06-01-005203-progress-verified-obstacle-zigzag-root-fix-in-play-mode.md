# Verified obstacle zigzag root fix in Play mode

Date: 2026-06-01T00:52:03+02:00
Kind: progress
Project: tower-heroes
Session: 2026-05-24-1500-no-tower-enemy-ramp-stuck-runtime-data

## Note

Removed proactive blocked-subcell obstacle repulsion and rejected-move synthetic preferred/alternate lateral-slip fallback from enemy movement while preserving the solver grid route, hard body-clear safety clamping, connector traversal, stall repath, and crowd constraints. Static-obstacle audit confirmed navigation blocking remains collider-overlap derived with physical enemy body radius; sprite pixels and render bounds are not blocker inputs. Static validation passed: Assembly-CSharp.csproj built with 0 errors and git diff --check passed. User manually verified the runtime result in Play mode on 2026-06-01 and confirmed the rapid zigzag issue is fixed.
