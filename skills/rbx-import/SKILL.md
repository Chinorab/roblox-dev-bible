---
name: rbx-import
description: "Diagnose scale, pivot, textures and moving parts before final 3D import."
---

# Inspect Blender models in Studio

> "A hinge rotates around the center of the building after import."

## Workflow

1. Define target dimensions in studs and a measurable reference. In a copy of the Blender file, separate fixed and articulated parts, name objects and check normals and transforms.
2. Place origins on relevant axes. Export a supported format and inspect hierarchy and scale in Studio preview without publishing. Confirm automatic merging did not erase moving parts.
3. In a test place, measure dimensions and compare materials under two lighting setups. Verify UVs, color, normals and roughness. Correct scale at one stage only.
4. Check the imported pivot and rotation attachments. Use simplified collision; retain previous model until animation and usage rights are verified.

**Pitfall:** A Blender origin does not itself create a physical joint in Studio.

## Acceptance criteria

Deliver expected versus actual dimensions, front and side views, and halfway rotation. The open door should clear the passage without shifting the frame.

## Resources

- [Roblox · export-requirements](https://create.roblox.com/docs/art/modeling/export-requirements)
- [Roblox · importer](https://create.roblox.com/docs/studio/importer)
- [Roblox · surface-appearance](https://create.roblox.com/docs/art/modeling/surface-appearance)
