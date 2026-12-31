# Assets

| File | Use |
| --- | --- |
| `banner.jpg` | README header, 1920×768 (5:2) |
| `social-preview.jpg` | GitHub social preview, 1280×640 (2:1). Upload under Settings → General → Social preview. |
| `logo.png` | VDClip mark, 512×512. Logo of the Cursor and Codex plugins. |

The banner and the social preview are crops of one 2560×1024 render, so they never disagree with each other.

## How the banner is made

The photographic background is generated with `gpt-image-2`; every letterform and brand mark
is composited afterwards with Pillow. The model is never asked to draw text — that is what
makes AI-generated banners look cheap, and it is avoidable. The prompt reserves a dark,
out-of-focus band across the left 45% of the canvas precisely so the type has somewhere
clean to sit.

Source lives in the `ImageGenerator` repo:

- brief — `prompts/2026-08_vdclip-skills_github-banner_gpt-image-2_5x2_v01.json`
- script — `scripts/generate_vdclip_skills_banner.py`

```bash
python3 scripts/generate_vdclip_skills_banner.py            # draft: 1280x512, quality=low
python3 scripts/generate_vdclip_skills_banner.py --final     # 2560x1024, quality=high
python3 scripts/generate_vdclip_skills_banner.py --skip-generation  # retune the overlay only
```

The raw render is kept alongside the composited output, so the overlay can be retuned
without paying for another generation.
