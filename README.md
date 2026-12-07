# Prabhat Kumar Mishra — Developer Portfolio

A responsive personal developer portfolio built with HTML, CSS and vanilla JavaScript. It uses a warm ivory canvas, sage/forest-green accents, accessible typography, mobile navigation and a light/dark theme switch.

## Website
After GitHub Pages deployment, the expected URL is:
https://prabhatkumarmishra8382-cpu.github.io/prabhat-portfolio/

## Project structure
- `site/index.html` — portfolio homepage
- `site/assets/styles.css` — responsive layout and themes
- `site/assets/script.js` — theme and mobile navigation interactions
- `site/assets/prabhat-profile.webp` — optimized profile portrait
- `site/resume.html` — printable resume page (use Print → Save as PDF)
- `.github/workflows/pages.yml` — GitHub Pages deployment workflow
- `PROJECT_BUILD_PLAN.md` — detailed scope and suggested build milestones

## Featured project concepts
These are clearly labelled **Planned Build — not implemented** until the functionality is built, tested and documented:
1. **HireFlow AI** — job application tracking, status pipeline, job-description skill matching and AI interview-preparation suggestions.
2. **API Sentinel** — REST API test cases, response validation, Playwright automation and CI reports.
3. **DataPulse** — Python/Pandas data cleaning, SQL analytics and a job-market trends dashboard.

## Run locally
From the repository root:
```bash
python -m http.server 8000 --directory site
```
Open http://localhost:8000.

## Deployment
The workflow in `.github/workflows/pages.yml` deploys `site/` on each push to `main`. In repository Settings → Pages, select **GitHub Actions** as the source if GitHub has not enabled it automatically. Then check Actions for the deployment result.

## Profile
- B.Sc. Mathematics, Lalit Narayan Mithila University (LNMU), Darbhanga, 2023
- Bengaluru, Karnataka, India
- LinkedIn: https://www.linkedin.com/in/prabhat-kumar-mishra-569b96305/
- GitHub: https://github.com/prabhatkumarmishra8382-cpu

The projects are portfolio plans, not client or employment work. Update each project status only after implementation and verification.
