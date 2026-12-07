# Prabhat Kumar Mishra — Developer Portfolio

A responsive personal developer portfolio built with HTML, CSS and vanilla JavaScript. The design uses a warm ivory canvas, sage/forest-green accents, accessible typography, a mobile navigation menu and a light/dark theme switch.

## Live website

After GitHub Pages deployment, the site is expected at:
https://prabhatkumarmishra8382-cpu.github.io/prabhat-portfolio/

## Project structure

- `site/index.html` — portfolio homepage
- `site/assets/styles.css` — responsive layout and theme styles
- `site/assets/script.js` — theme switch and mobile navigation
- `site/assets/prabhat-profile.webp` — professional profile portrait
- `site/assets/Prabhat_Kumar_Mishra_Resume.pdf` — downloadable resume
- `.github/workflows/pages.yml` — GitHub Pages deployment workflow

## Projects featured

The following project concepts are clearly labelled **Planned Build — not implemented** until their functionality is built, tested and documented:

1. **HireFlow AI** — job application tracker, status pipeline, job-description skill matching and AI interview-preparation suggestions.
2. **API Sentinel** — REST API test cases, response validation, Playwright automation and continuous-integration reports.
3. **DataPulse** — Python/Pandas data cleaning, SQL analytics and a job-market trends dashboard.

See `PROJECT_BUILD_PLAN.md` for the feature scope and suggested implementation order.

## Run locally

From the repository root:

```bash
python -m http.server 8000 --directory site
```

Open http://localhost:8000.

## Deployment

The workflow in `.github/workflows/pages.yml` deploys the `site/` directory when changes are pushed to `main`. In the repository, open **Settings → Pages** and select **GitHub Actions** as the build and deployment source if it is not already selected. Then check **Actions** for the deployment result.

## Profile

- B.Sc. Mathematics, Lalit Narayan Mithila University (LNMU), Darbhanga, 2023
- Bengaluru, Karnataka, India
- LinkedIn: https://www.linkedin.com/in/prabhat-kumar-mishra-569b96305/
- GitHub: https://github.com/prabhatkumarmishra8382-cpu

The projects are portfolio plans, not client or employment work. Update project status only after implementation and verification.
