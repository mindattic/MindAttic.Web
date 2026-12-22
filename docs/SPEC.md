---
layer: spec
status: living
---
# MindAttic.Web — Product specification

> The complete product, written down before it is built (owner, 2026-11-30, MAT-T360). Every epic, feature and
> story the finished product will have is listed here, built or not. The ticket tree mirrors this file one to one:
> every ID below is a ticket. Nothing gets built unless it is here, and anything taken out of here is closed wont-do
> in the tree. `docs/RELEASE.md` says which part of this the current milestone delivers. Each site keeps its own
> BIBLE (`<site>/docs/BIBLE.md`) for its laws and detail.

## 1. Product definition
In `docs/ECOSYSTEM.md` this is a **product**: the four hand-authored MindAttic sites (mindattic.com, mindatticcares.com, ryandebraal.com and the playbook), built on the shared web components.

MindAttic.Web is the plan for the family of four hand-authored static MindAttic sites, each in its own repo since 2026-12-22 (MAT-T757): mindattic.com (the front door),
ryandebraal.com (an interactive, themeable resume), mindatticcares.com (MindAttic Cares' public event playbooks) and
Hyperspace (a field guide to five-dimensional objects at mindattic.com/hyperspace). Each is one `index.htm` with no
build step, loading its shared fonts, logos, effects and widgets from MindAttic.Components on jsDelivr at one pinned
tag, deployed together by MindAttic.Deploy. The finished product is all four sites on the shared Components widgets
(MS-80) and every site's documented behaviour proven by an automated check (MS-161).

## 2. Scope boundary
### 2.1 In the product
- The four sites as their bibles define them, each one hand-authored `index.htm`.
- Shared assets and widgets from one pinned MindAttic.Components tag; no other external host beyond each site's
  allow-list.
- One linked deploy through MindAttic.Deploy, and `capture.ps1` recording a site in MindAttic.Browser.
- Automated checks, living in the MindAttic.Components Playwright suite, that prove each site's stories.

### 2.2 Never in the product
- **A framework, bundler, build step, CMS or server code** in any site (MAC-LAW-1, RDC-LAW-2, the cares MAC-LAW-1).
- **Analytics, tracking, telemetry or third-party fonts** (MAC-LAW-6, RDC-LAW-3).
- **A test toolchain inside this repo.** Tests live in MindAttic.Components (RDC RFC 0001 option 1 rejected).
- **A light mode or theme picker on mindattic.com** (MAC-LAW-5), and **per-project pages** there (projects link to
  their GitHub pages).
- **Donation processing** on mindatticcares.com (cares MAC-LAW-2), and **a file-per-event split** of its page (its
  RFC 0001 option 3).
- **New sites, new ryandebraal.com themes or profiles, and more Hyperspace exhibits** as planned product work: the
  family is finished at four sites; new content is authored on the owner's request.
- **Per-site deploy scripts or FTP settings** (deploy is MindAttic.Deploy's), **standing bughunts, cleanup sweeps and
  line-ending conversions** (M.WEB-T9, T12, T23), and **standing "site is live" check tickets** (M.WEB-T33, T34).

## 3. Users and roles
- **Visitors** read the sites: a reader of the resume, a sibling charity forking a playbook, a curious reader of
  Hyperspace.
- **The owner** authors the pages, deploys through MindAttic.Deploy and signs off releases.
- **The maintainer** (owner or agent) keeps the checks green in the MindAttic.Components suite.

## 4. Requirements
Status is **built** (closed ticket, with evidence) or **MS-n**: the milestone in §7 that delivers it.

### E1. Four hand-authored sites — M.WEB-T37 — built
The four static sites, each one hand-authored `index.htm`.

#### F1.1 mindattic.com front door — M.WEB-T38 — built
- **S1.1.1 Front-door lockup** — M.WEB-T39 — built
  As a visitor, I want the wordmark, motto and Resume, GitHub and MindAttic Cares buttons over the Cyberspace
  backdrop, so that I reach Ryan DeBraal's work in one click.
  Acceptance:
  - Given any viewport, when the page loads, then the lockup is centred over the dark backdrop, which plays on tap.
  Evidence: `mindattic.com/index.htm` (fc46d6c).
- **S1.1.2 Project URLs redirect to GitHub** — M.WEB-T40 — built
  As a visitor with an old link, I want `/<slug>.htm` to land on the project's GitHub page, so that old links work.
  Acceptance:
  - Given `https://mindattic.com/<slug>.htm`, when requested, then the server answers 301 to the repo on GitHub.
  Evidence: `.htaccess`, mindattic.com BIBLE §4.4.
- **S1.1.3 IdiotProof legal pages** — M.WEB-T41 — built
  As an IdiotProof user, I want its legal pages and dataset on mindattic.com, so that the app can link to them.
  Acceptance:
  - Given `mindattic.com/idiotproof/`, when opened, then the legal pages load.
  Evidence: `mindattic.com/idiotproof/`.

#### F1.2 ryandebraal.com resume — M.WEB-T42 — built
- **S1.2.1 Sixteen themes** — M.WEB-T43 — built
  As a reader, I want 16 themes that restyle the page and can auto-rotate, so that the resume is its own work sample.
  Acceptance:
  - Given any theme, when chosen, then the page restyles through CSS variables and its canvas effect runs; rotation
    pauses and resumes.
  Evidence: RDC-US-B1, RDC-US-B2; f3c4577, 11e4c53.
- **S1.2.2 Three profiles** — M.WEB-T44 — built
  As a reader, I want classic, pitch and complete profiles, so that I read the depth I need.
  Acceptance:
  - Given a profile, when chosen, then the page renders that projection of the one data object `D`.
  Evidence: RDC-US-C1, RDC-LAW-5.
- **S1.2.3 Skill tags** — M.WEB-T45 — built
  As a reader, I want detail on hover and to mark my familiarity with a skill, so that I explore the stack.
  Acceptance:
  - Given a skill tag, when I hover it, then its detail shows; my familiarity mark is kept.
  Evidence: RDC-US-C2, RDC-US-C3.
- **S1.2.4 Preferences remembered** — M.WEB-T46 — built
  As a returning reader, I want my theme, profile, font and skill marks kept, so that the page is as I left it.
  Acceptance:
  - Given a return visit, when the page loads, then my choices are restored from local storage.
  Evidence: RDC-US-D1.
- **S1.2.5 Export** — M.WEB-T47 — built
  As a reader, I want Markdown, HTML and PDF exports that follow my profile, so that I take the resume away.
  Acceptance:
  - Given a profile, when I export, then the file is non-empty and holds that profile's content.
  Evidence: RDC-US-D2, 11e4c53.

#### F1.3 mindatticcares.com playbooks — M.WEB-T48 — built
- **S1.3.1 Pages and hash router** — M.WEB-T49 — built
  As a visitor, I want Home, Child's Play and Y2K pages opened from the URL hash, so that any link lands right.
  Acceptance:
  - Given a playbook anchor in the URL, when the page loads, then the page holding it opens at that section.
  Evidence: `mindatticcares.com/index.htm`, cares MAC-LAW-4.
- **S1.3.2 Y2K playbook** — M.WEB-T50 — built
  As a sibling charity, I want all 19 sections of the Y2K playbook with a contents list, so that I can run the event.
  Acceptance:
  - Given the Y2K page, when I pick a contents entry, then that section opens.
  Evidence: MAC-US-A2, MAC-US-B2.
- **S1.3.3 Fork and reuse** — M.WEB-T51 — built
  As a sibling charity, I want to copy the one file and edit it anywhere, so that reuse costs nothing.
  Acceptance:
  - Given a saved copy of `index.htm`, when opened in any editor, then it edits with no toolchain.
  Evidence: MAC-US-B1, MAC-US-C2.
- **S1.3.4 Click-to-load video** — M.WEB-T52 — built
  As a visitor, I want the Child's Play video loaded only when I click it, so that the page makes no third-party
  request until I ask.
  Acceptance:
  - Given the poster, when I click it, then the youtube-nocookie player loads.
  Evidence: lite-YT in `mindatticcares.com/index.htm`.

#### F1.4 Hyperspace field guide — M.WEB-T53 — built
- **S1.4.1 Hypercube explorers and gallery** — M.WEB-T54 — built
  As a curious reader, I want hypercube explorers and a 3D gallery of 159 exhibits with a Reader, so that I can
  understand five-dimensional objects.
  Acceptance:
  - Given mindattic.com/hyperspace, when it loads, then the explorers and the gallery run from the shared library.
  Evidence: `Hyperspace/index.htm` (6f65547).

### E2. Shared assets, deploy and capture — M.WEB-T55 — built
#### F2.1 Assets from one pinned tag — M.WEB-T56 — built
- **S2.1.1 Pinned CDN assets** — M.WEB-T57 — built
  As the owner, I want every site loading the same immutable MindAttic.Components tag, so that one change reaches
  every site and nothing drifts.
  Acceptance:
  - Given a deploy, when the pages are pinned, then every site names the same `@V<n>` and no other asset host.
  Evidence: fd8e6a6, fc46d6c, 6f65547, 0984af8; MindAttic.Web.Shared retired in 8987671.

#### F2.2 Linked deploy and capture — M.WEB-T58 — built
- **S2.2.1 One linked deploy** — M.WEB-T59 — built
  As the owner, I want one deploy to tag, pin, stamp, check the CDN and upload all four sites, so that a release is
  one command.
  Acceptance:
  - Given `npm run deploy -- --uiux` in MindAttic.Deploy, when it runs, then all four sites upload only after the CDN
    serves every asset byte for byte.
  Evidence: MindAttic.Deploy group `mindattic-web`; 77e2576.
- **S2.2.2 Record a site** — M.WEB-T60 — built
  As the owner, I want `capture.ps1` to film or screenshot a site served locally in MindAttic.Browser, so that I
  record demos.
  Acceptance:
  - Given `.\capture.ps1 Hyperspace -capture screen 5`, when it runs, then PNGs land in
    `R:\MindAttic\Media\Capture\Hyperspace`.
  Evidence: c9def19, 258fcca (M.WEB-T26).
- **S2.2.3 Hands-free demo tour** — M.WEB-T71 — built. Each site tours itself with `?demo=1` or while Capture films.
  Evidence: 923e4e8.
#### F2.3 Site agent tooling — M.WEB-T72 — built (the sites' own agent files from their import; all debt)
- **Debt (build-up comb, MAT-T484)**: M.WEB-T74 (shared hook and statusline serve the sites), T75 (.prose command
  stubs), T76 (untrack local settings, fix launch), T77 (site skills and commands), T78 (one Codex tooling; requires
  T74; needs an owner script, R35), T79 (retire README.htm); T73 (Hyperspace on the shared demo gate, under F1.4); fix
  T80 (one project code per site, under F1.3).

### E3. ryandebraal.com shared widgets — M.WEB-T27 — MS-80
ryandebraal.com drops its hand-written tooltip code for the shared Components widgets.

#### F3.1 Toolbar tooltips — M.WEB-T28 — MS-80
- **T3.1.1 Toolbar buttons use the Components Tooltip** — M.WEB-T4 — MS-80
  As a reader, I want the toolbar's hover hints drawn by the shared Tooltip, so that they match every MindAttic site.
  Acceptance:
  - Given a toolbar button, when I hover it, then the Components Tooltip shows instead of a native `title`.

#### F3.2 Skill tag tips — M.WEB-T29 — MS-80
- **T3.2.1 Skill tags use the Components Tag tip script** — M.WEB-T13 — MS-80
  As a reader, I want skill tips placed by the shared Tag script, so that one implementation serves every site.
  Acceptance:
  - Given a skill tag near the top edge, when I hover it, then `MindAtticTag` flips and clamps the tip and the
    familiarity bar still animates.
- **Membrane** — M.WEB-T81: both widgets from one Components tag on one page; the deploy M.WEB-T32 requires it.

### E4. Release — M.WEB-T30 — MS-80
The polish-and-release epic for MS-80: all four sites ship from one Components tag.

#### F4.1 Deploy and verify — M.WEB-T31 — MS-80
- **T4.1.1 Deploy four sites** — M.WEB-T32 — MS-80
  As the owner, I want all four sites rebuilt against one Components tag, deployed and checked live, so that the
  migration is finished.
  Acceptance:
  - Given the deploy, when it finishes, then all four sites load with their fonts, backdrop and widgets.

### E5. Every site verified — M.WEB-T61 — MS-161
Each site's documented behaviour is proven by an automated check (RDC RFC 0001, MAC-US-D1/D2, MAC-US-D3).

#### F5.1 Resume regression coverage — M.WEB-T62 — MS-161
- **S5.1.1 Every theme and profile covered** — M.WEB-T63 — MS-161
  As the maintainer, I want the Components Playwright suite to mount all 16 themes and all 3 profiles of
  ryandebraal.com, so that a broken theme or profile fails a test.
  Acceptance:
  - Given the suite, when it runs, then each theme and profile renders with no console error.
- **S5.1.2 Exports covered** — M.WEB-T64 — MS-161
  As the maintainer, I want Markdown, HTML and PDF exports asserted non-empty and profile-correct, so that export
  regressions are caught.
  Acceptance:
  - Given each profile, when the suite exports, then every file is non-empty and holds that profile's sections.
- **S5.1.3 Host allow-list during use** — M.WEB-T65 — MS-161
  As the maintainer, I want the suite to assert no request leaves the RDC-LAW-3 allow-list while themes, profiles and
  exports run, so that the no-tracking promise is proven.
  Acceptance:
  - Given a full exercise of the page, when requests are recorded, then every host is on the allow-list.
- **Membrane** — M.WEB-T83: one suite run covers themes, profiles, exports and the allow-list. The suite lives in
  MindAttic.Components (`web/tests/package`), so these leaves edit another repo (R41; noted on M.WEB-T62).

#### F5.2 Navigation and markup checks — M.WEB-T66 — MS-161
- **S5.2.1 Playbook link and anchor checker** — M.WEB-T67 — MS-161
  As the maintainer, I want every mindatticcares.com contents link and deep anchor checked, so that the navigation
  stories are proven (MAC-US-D1).
  Acceptance:
  - Given the page, when the checker runs, then every TOC link and `sec-*` anchor resolves.
- **S5.2.2 HTML validity and dead links** — M.WEB-T68 — MS-161
  As the maintainer, I want every site's `index.htm` checked for HTML validity, basic accessibility and dead links, so
  that a bad edit is caught before deploy (MAC-US-D2, mindattic.com MAC-US-D3).
  Acceptance:
  - Given the four pages, when the check runs, then it reports zero errors.
- **Membrane** — M.WEB-T84: one page list, one check per site.

#### F5.3 Polish and release — M.WEB-T69 — MS-161
- **S5.3.1 Stories graduate and sites ship** — M.WEB-T70 — MS-161
  As the owner, I want every site's stories marked proven by the new checks, the docs current and all four sites
  redeployed and signed off, so that MindAttic.Web is finished.
  Acceptance:
  - Given green checks, when the sites redeploy from one tag, then the owner signs off all four live.
- **Membrane of E5** — M.WEB-T82: the suite and the checks in one pass over all four sites; the sign-off M.WEB-T70
  requires it (R51).

## 5. Non-functional requirements
- **No build step:** the file you edit is the file you deploy.
- **Privacy:** no request outside each site's allow-list (jsDelivr for MindAttic.Components; html2pdf.js on demand
  for ryandebraal.com; youtube-nocookie after a click on mindatticcares.com).
- **Immutability:** a Components tag never moves; every site pins the same tag; a deploy refuses to ship a page whose
  assets the CDN does not serve byte for byte.
- **Secrets:** FTP credentials live only in `MindAttic.Deploy/secrets/`, never in this repo.

## 6. Interfaces and dependencies
**Platform it relies on (docs/ECOSYSTEM.md):** MindAttic.Components (shared web widgets), MindAttic.Deploy (site shipping), MindAttic.Agency, MindAttic.Tickets.

- **Uses:** MindAttic.Components `web/` (assets, widgets, `build-sites.mjs`, the Playwright suite), MindAttic.Deploy
  (linked deploy), MindAttic.Browser (`capture.ps1`).
- **Used by:** IdiotProof (legal pages under mindattic.com/idiotproof); every MindAttic repo's links to mindattic.com.

## 7. Release sequence
1. **MS-80 — MindAttic.Web: all four sites on shared components** (active). Epics E3 ryandebraal.com shared widgets
   (900) and E4 Release (800, its polish-and-release epic).
2. **MS-161 — MindAttic.Web: every site verified** (planned, the finished product). Epic E5 Every site verified (700),
   ending with F5.3 Polish and release.

## 8. Change log
| Date | Change to scope | Ticket |
|---|---|---|
| 2026-11-30 | Specification written from the overview, the four site bibles and RFCs, the RELEASE charter, the code, commit log and ticket history; built work filed as epics E1–E2; MS-161 added from the sites' planned stories (RDC RFC 0001, MAC-US-D1/D2/D3). mindatticcares.com's multi-event layout (its RFC 0001 option 2) is not scheduled: no second event exists; it joins the spec when the owner commits one | MAT-T398 |
| 2026-11-30 | MAT-T462 single-source pass: 1 renamed, 0 buckets, 5 requires added, 0 platform re-points | MAT-T466 |
| 2026-12-01 | Build-up plan phase: comb 8 of 27 to 27 of 27 by reading; built M.WEB-T71, feature T72; debt T73 to T79; fix T80; membranes T81 to T84 | MAT-T484 |
