# GitHub Publishing Checklist

This folder is now organized as a GitHub-ready project. Before publishing, review these points.

## Recommended Repository Name

`short-term-traffic-forecasting-gwn`

## Files To Publish

Publish:

- `README.md`
- `requirements.txt`
- `data/`
- `notebooks/`
- `results/`
- `docs/`
- `demos/`
- `media/`

Do not publish:

- `private/`

The `.gitignore` already excludes `private/`.

## Large File Note

Several files are large but below GitHub's hard 100 MB file limit:

- Notebook: about 64 MB
- Interactive HTML demo files: about 61 MB each
- Presentation files: about 56 MB each
- Demo video: about 49 MB

For a cleaner professional repo, consider using Git LFS for `.ipynb`, `.html`, `.mp4`, `.ppt`, and `.pptx` files, or publish only one copy of duplicate demo/presentation files.

## Basic Git Commands

Run these after Git is installed and available on PATH:

```bash
git init
git add README.md REPO_PUBLISHING.md requirements.txt .gitignore data notebooks results docs demos media
git commit -m "Prepare traffic forecasting project for GitHub"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/short-term-traffic-forecasting-gwn.git
git push -u origin main
```

## Recruiter-Facing Repo Description

Spatiotemporal traffic forecasting on the METR-LA dataset using LSTM, GRU, TCN, and Graph WaveNet variants with road-network, weather, and road-metadata context.
