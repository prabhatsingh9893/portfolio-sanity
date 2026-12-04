# Academic portfolio with Sanity

The original eight page URLs and styling are included. The site uses Sanity for editable content and Vercel for public hosting. It displays the included original content when Sanity is unavailable or has not yet been configured.

## Connect your accounts and publish

1. Use Node.js 22.12 or newer. Sign in at [Sanity Manage](https://www.sanity.io/manage), create or select a project, and create a **public** dataset named `production`. Only put public portfolio content in this dataset. Copy the project ID from Sanity Manage.
2. Open PowerShell in this folder and run the command below. The script installs dependencies, verifies the portfolio, signs into Sanity through its official CLI, and imports the existing content. The import adds missing documents and preserves previous edits. It then deploys Studio and the Vercel project. Sign in to Vercel if prompted and select the appropriate account and project.
3. Open the Vercel URL. Under **Settings → Domains**, add your custom domain and follow the DNS instructions shown in Vercel.

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1 -ProjectId YOUR_PROJECT_ID -DeployStudio -DeployVercel
```

Omit `-DeployVercel` to set up Sanity first. If you deploy through the Vercel dashboard instead, import this folder and set the Production environment variables `SANITY_PROJECT_ID` and `SANITY_DATASET`. The project and dataset identifiers are public. No Sanity write token is required in Vercel.

## Edit the portfolio

Open the Studio URL printed during deployment and sign in. Pick a page, then pick a section to edit its existing text, links, and images. Use **Additional entries** to add new publications, awards, scholars, or other entries. These appear below the original sections on the selected page. Use **Shared scholar photos** to replace an existing photo used on both About and Scholars.

Select **Publish** when ready. The portfolio requests published content and caches it briefly. You can refresh after about a minute to see recent changes. Existing layout and any CSS background graphics are controlled by the site's HTML and CSS.

## Verify

Run `npm run check` from this folder. It checks the bindings for every page, the shared photo references, and the public content endpoint with a simulated Sanity response. To verify a live deployment, publish a small change from Studio and open the corresponding public page.
