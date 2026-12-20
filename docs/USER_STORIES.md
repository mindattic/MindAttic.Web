---
codex: 1
project: MindAttic.Web
code: M.WEB
layer: stories
status: living
updated: 2026-10-12
---
<!-- GENERATED from MindAttic.Tickets/data/Tickets.db by `tickets db render`. Do not edit: this file is rewritten from the database; change stories and tickets with the tickets CLI. -->

# MindAttic.Web — User Stories
> ✅ done (shipped & tested) · 🟡 partial · ⬜ planned. Every ✅ cites the test.

## Priority backlog
_Nothing recorded yet._

## Tickets
> Permanent log of every change and fix — this repo's ticket system. Rows are append-only: never
> delete or reword one; only move its Status (open → closed / wont-do) and fill in Ref. Status is
> a word, not a glyph, so tickets don't count toward the story index. Keep this section last.

| ID | Date | Type | Status | Summary | Ref |
|---|---|---|---|---|---|
| M.WEB-T1 | 2026-10-12 | docs | closed | Start the permanent ticket log in USER_STORIES.md | — |
| M.WEB-T2 | 2026-10-13 | feature | closed | ryandebraal.com rebuilt with the slower Sand theme; capture.ps1 launches the Browser's deploy.bat (launch.bat no longer exists) | ryandebraal.com/index.htm, capture.ps1 |
| M.WEB-T3 | 2026-10-13 | chore | closed | Pages rebuilt with the default-tag site build: stamp lines take the page's line endings, Cyberspace banner no longer mentions cdnTag | MindAttic.Components build-sites.mjs |
| M.WEB-T4 | 2026-10-13 | feature | closed | ryandebraal.com: replace the toolbar buttons' native title tooltips with the MindAttic.Components Tooltip component | 8e62a404885add0155a73ba769c693affc5541ca |
| M.WEB-T5 | 2026-10-15 | chore | closed | Remove duplicate command copies (/quickload, /quicksave) from all four sites, now centralized at the user level (~/.claude/commands) | M.FLOW-T14 |
| M.WEB-T6 | 2026-10-16 | chore | closed | install.ps1 adds this repo's 15 .prose/commands stubs for the shared global commands, so any LLM client finds them | mindattic-agent-standard/install.ps1 run 2026-10-16 |
| M.WEB-T7 | 2026-10-16 | chore | closed | Bug hunt: run an exhaustive /bughunt over the whole repo and fix every real bug found (each fix under its own fix ticket), then hunt again; close this only when a full pass finds nothing | 47f4a9c83d718388388b22546534b7ce49a2f3ac |
| M.WEB-T8 | 2026-10-16 | chore | wont-do | Run the full unit test suite and fix every failure (each under its own fix ticket) until it passes; put the passing run in --ref. No test project: close this wont-do saying so | portfolio reset: repo-sweep test loop; tests live in MindAttic.Components |
| M.WEB-T9 | 2026-10-16 | chore | wont-do | Clean up code and docs: remove dead code, stale comments and outdated or duplicated docs, and simplify where behaviour doesn't change (/simplify); tests stay green | portfolio reset: generic cleanup, audit nice-to-have |
| M.WEB-T10 | 2026-10-16 | docs | closed | Bring README.md up to date with the code as it is now (what it is, setup, usage, commands, current state), following codex-standard/README-STYLE.md; README.htm regenerated if the repo has one | already done: README.md current (c9def19, 258fcca) |
| M.WEB-T11 | 2026-10-18 | docs | closed | Update USER_STORIES.md | — |
| M.WEB-T12 | 2026-10-19 | chore | wont-do | Convert tracked source files to LF line endings via .gitattributes, per HOUSE-LAW-13 (low priority) | — |
| M.WEB-T13 | 2026-10-20 | chore | closed | ryandebraal.com: use the Tag component's tip script. After the next MindAttic.Components tag, rebuild (build-sites ryandebraal.com) so the TAG block carries tag.js, then replace the hand-written skill-tooltip placement in init() (lazy inject + flip below + clamp + --tt-arrow-x) with MindAtticTag.init({ selector: '.tag', tip: el => inner HTML of buildTooltip(el.dataset.skill), tipClass: 'tag-tooltip', onShow: the familiarity-bar lerp }); buildTooltip returns only the inner spans. Keep the mouseleave lerp cancel. (from M.COMP-T4) | children done |
| M.WEB-T14 | 2026-10-20 | docs | closed | Publish MindAttic.Web docs to GitHub Pages via the shared Agency DocFX pipeline: run adopt-docs-site.ps1 (README.md as home page, docs/*.md as articles, API reference only where the code builds in CI), enable Pages with build_type=workflow, set the repo homepage URL, retire tools/build-readme.ps1 and README.htm, confirm the docs Actions run is green and https://mindattic.github.io/MindAttic.Web/ returns 200. Depends on MAT-T8. This is a static site: the Pages site is docs only and must not replace or clash with its real hosting (check MindAttic.Deploy first). | — |
| M.WEB-T15 | 2026-10-22 | docs | closed | Update USER_STORIES.md | — |
| M.WEB-T16 | 2026-10-24 | docs | closed | Update USER_STORIES.md | — |
| M.WEB-T17 | 2026-11-02 | docs | closed | Adopt MindAttic.Agency docs-site pipeline, publish README to GitHub Pages (HOUSE-LAW-14) | — |
| M.WEB-T18 | 2026-11-02 | fix | closed | Bughunt sweep, two passes: find and fix real bugs across tracked source (user request 2026-11-02) | — |
| M.WEB-T19 | 2026-11-02 | fix | closed | Fix the open items the 2026-11-02 bughunt left for decision (mindatticcares digest refresh, deploy.md $source pointers) | — |
| M.WEB-T20 | 2026-11-10 | chore | closed | Crash recovery: commit the command-catalog sync (.agent/commands/*.md) and regenerated docs/USER_STORIES.md left uncommitted by the session crash | — |
| M.WEB-T21 | 2026-11-10 | chore | closed | Adopt the shared docs-site pipeline: turn on GitHub Pages | — |
| M.WEB-T22 | 2026-11-17 | docs | closed | Update USER_STORIES.md | — |
| M.WEB-T23 | 2026-11-24 | fix | wont-do | Hunt the whole repo for real bugs with no time limit and fix every confirmed one | portfolio reset: open-ended bughunt with no concrete defect |
| M.WEB-T24 | 2026-11-24 | chore | closed | MindAttic.Web pages name the MindAttic.Media.Capture bridge in their capture-demo comments | children done |
| M.WEB-T25 | 2026-11-24 | chore | closed | MindAttic.Web: the capture-demo comment blocks in Hyperspace/index.htm (~1921), mindattic.com/index.htm (~232), mindatticcares.com/index.htm (~116) and ryandebraal.com/index.htm (~304) say MindAttic.Media.Capture; window.mindattic.capture unchanged | 47f4a9c |
| M.WEB-T26 | 2026-11-24 | docs | closed | capture.ps1 and README say output goes to R:\MindAttic\Media\Capture\<site> | 258fcca |
| M.WEB-T27 | 2026-11-27 | feature | open | ryandebraal.com drops its hand-written tooltip code for the shared Components widgets (portfolio reset, M.EXPT-T48) | — |
| M.WEB-T28 | 2026-11-27 | feature | open | Toolbar buttons use the Components Tooltip | — |
| M.WEB-T29 | 2026-11-27 | feature | closed | Skill tags use the Components Tag tip script | children done |
| M.WEB-T30 | 2026-11-27 | feature | open | All four sites run on the shared widgets and are deployed and verified live | — |
| M.WEB-T31 | 2026-11-27 | feature | open | Every site redeployed and checked live | — |
| M.WEB-T32 | 2026-11-27 | chore | open | After M.WEB-T4 and M.WEB-T13, rebuild all four sites against one MindAttic.Components tag, deploy them, and verify mindattic.com, ryandebraal.com, mindatticcares.com and mindattic.com/hyperspace load with their fonts, backdrop and widgets | — |
| M.WEB-T33 | 2026-11-27 | feature | wont-do | MS-80 check #1 (exists) fails: mindattic.com live | portfolio reset: covered by the milestone's own tasks; the check passes when they are done (steward does not re-propose a declined check ticket) |
| M.WEB-T34 | 2026-11-27 | feature | wont-do | MS-80 check #2 (exists) fails: ryandebraal.com live | portfolio reset: covered by the milestone's own tasks; the check passes when they are done (steward does not re-propose a declined check ticket) |
| M.WEB-T35 | 2026-11-29 | feature | closed | Replace the README-rendered GitHub Page with a marketing brochure (.github/brochure.json, shared Agency generator, MAT-T356) | 1dad4f2 |
| M.WEB-T36 | 2026-11-29 | chore | closed | README.md becomes the standard short pointer to the repo's MindAttic docs wiki page; its full content moves to docs/overview.md, the wiki front page (MAT-T355) | — |
| M.WEB-T37 | 2026-11-30 | feature | closed | The four static MindAttic sites, each one hand-authored index.htm with no build step | built: mindattic.com, ryandebraal.com, mindatticcares.com, Hyperspace index.htm |
| M.WEB-T38 | 2026-11-30 | feature | closed | The wordmark, motto and three link buttons over the Cyberspace backdrop | built: mindattic.com/index.htm, mindattic.com/docs/BIBLE.md |
| M.WEB-T39 | 2026-11-30 | feature | closed | The MindAttic wordmark, motto and Resume, GitHub and MindAttic Cares buttons sit centred over a tap-to-play Cyberspace backdrop, dark palette only | built: mindattic.com/index.htm (fc46d6c) |
| M.WEB-T40 | 2026-11-30 | feature | closed | Old /<slug>.htm project URLs 301-redirect to each repo on GitHub; the site has no per-project pages | built: .htaccess, mindattic.com BIBLE 4.4 |
| M.WEB-T41 | 2026-11-30 | feature | closed | mindattic.com/idiotproof carries the IdiotProof legal pages and dataset | built: mindattic.com/idiotproof/ |
| M.WEB-T42 | 2026-11-30 | feature | closed | An interactive, themeable resume that is its own work sample | built: ryandebraal.com/index.htm, ryandebraal.com/docs/BIBLE.md |
| M.WEB-T43 | 2026-11-30 | feature | closed | A reader switches between 16 themes that restyle the page through CSS variables, with bespoke canvas effects; themes can auto-rotate and pause | built: RDC-US-B1, RDC-US-B2; ryandebraal.com/index.htm (f3c4577, 11e4c53) |
| M.WEB-T44 | 2026-11-30 | feature | closed | Classic, pitch and complete profiles render the same resume data object D | built: RDC-US-C1, RDC-LAW-5 |
| M.WEB-T45 | 2026-11-30 | feature | closed | Hovering a technology shows its detail, and a reader can mark and keep their familiarity with a skill | built: RDC-US-C2, RDC-US-C3 |
| M.WEB-T46 | 2026-11-30 | feature | closed | Theme, profile, font and skill tags are kept for a returning reader | built: RDC-US-D1 |
| M.WEB-T47 | 2026-11-30 | feature | closed | The resume exports as Markdown, HTML and PDF from the same data, honouring the chosen profile | built: RDC-US-D2, 11e4c53 (PDF holds rotation) |
| M.WEB-T48 | 2026-11-30 | feature | closed | MindAttic Cares publishes its charity event playbooks in full for any charity to reuse | built: mindatticcares.com/index.htm, docs/BIBLE.md |
| M.WEB-T49 | 2026-11-30 | feature | closed | Home, Child's Play and Y2K pages open from the URL hash, including any playbook anchor | built: mindatticcares.com/index.htm, MAC-LAW-4 |
| M.WEB-T50 | 2026-11-30 | feature | closed | The Y2K: End of the World Party playbook publishes all 19 sections (timeline to post-event) with a contents list and deep links | built: MAC-US-A2, MAC-US-B2 |
| M.WEB-T51 | 2026-11-30 | feature | closed | A sibling charity can copy the single index.htm and edit it in any text editor | built: MAC-US-B1, MAC-US-C2 |
| M.WEB-T52 | 2026-11-30 | feature | closed | The Child's Play video loads from youtube-nocookie only after the visitor clicks its poster | built: mindatticcares.com/index.htm (lite-YT), MAC-LAW-1 |
| M.WEB-T53 | 2026-11-30 | feature | closed | A field guide to five-dimensional objects at mindattic.com/hyperspace | built: Hyperspace/index.htm (6f65547) |
| M.WEB-T54 | 2026-11-30 | feature | closed | A reader explores hypercubes and a 3D gallery of 159 exhibits with the Hyperspace Reader | built: Hyperspace/index.htm, MindAttic.Components web/components/Hyperspace |
| M.WEB-T55 | 2026-11-30 | feature | closed | The sites load shared assets from one pinned Components tag, deploy together and can be recorded | built: fd8e6a6, fc46d6c, 6f65547, 8987671, c9def19 |
| M.WEB-T56 | 2026-11-30 | feature | closed | Fonts, logos, effects and widgets come from MindAttic.Components on jsDelivr at one immutable tag | built: fd8e6a6, fc46d6c, 6f65547, 8987671 (Web.Shared retired) |
| M.WEB-T57 | 2026-11-30 | feature | closed | Every site loads its heavy assets from cdn.jsdelivr.net at the same MindAttic.Components tag and splices small components between marker comments; no other host is used | built: fd8e6a6, fc46d6c, 6f65547, 0984af8 |
| M.WEB-T58 | 2026-11-30 | feature | closed | MindAttic.Deploy deploys all four sites with the package tag; capture.ps1 records a site in MindAttic.Browser | built: MindAttic.Deploy mindattic-web group, capture.ps1 (c9def19, 258fcca) |
| M.WEB-T59 | 2026-11-30 | feature | closed | Deploying any site tags MindAttic.Components, pins and stamps every page, checks the CDN byte for byte and uploads all four sites by FTPS | built: MindAttic.Deploy linked group mindattic-web, 77e2576 |
| M.WEB-T60 | 2026-11-30 | feature | closed | capture.ps1 opens a site in MindAttic.Browser at https://<site>.local/ and films or screenshots it into R:\MindAttic\Media\Capture\<site> | built: c9def19, 258fcca (M.WEB-T26) |
| M.WEB-T61 | 2026-11-30 | feature | open | Each site's documented behaviour is proven by an automated check, so its stories stop being verified-by-hand (RDC RFC 0001, MAC-US-D1/D2, MAC-US-D3) | — |
| M.WEB-T62 | 2026-11-30 | feature | open | The MindAttic.Components Playwright suite covers ryandebraal.com's themes, profiles, exports and host allow-list (RFC 0001 option 3) | — |
| M.WEB-T63 | 2026-11-30 | feature | open | As the maintainer, I want the Components Playwright suite to mount all 16 themes and all 3 profiles of ryandebraal.com, so that a broken theme or profile fails a test | — |
| M.WEB-T64 | 2026-11-30 | feature | open | As the maintainer, I want the suite to assert that Markdown, HTML and PDF exports are non-empty and follow the chosen profile, so that export regressions are caught | — |
| M.WEB-T65 | 2026-11-30 | feature | open | As the maintainer, I want the suite to assert that no request leaves the RDC-LAW-3 allow-list while themes, profiles and exports are exercised, so that the no-tracking promise is proven | — |
| M.WEB-T66 | 2026-11-30 | feature | open | Every site's links and anchors resolve and its HTML validates | — |
| M.WEB-T67 | 2026-11-30 | feature | open | As the maintainer, I want an automated check that every mindatticcares.com contents link and deep anchor resolves, so that the navigation stories are proven (MAC-US-D1) | — |
| M.WEB-T68 | 2026-11-30 | feature | open | As the maintainer, I want every site's index.htm checked for HTML validity, basic accessibility and dead links, so that a bad edit is caught before deploy (MAC-US-D2, mindattic.com MAC-US-D3) | — |
| M.WEB-T69 | 2026-11-30 | feature | open | Docs and user stories current, all four sites redeployed from one tag, owner sign-off | — |
| M.WEB-T70 | 2026-11-30 | feature | open | As the owner, I want every site's user stories marked proven by the new checks, the docs current and all four sites redeployed and signed off, so that MindAttic.Web is finished | — |
| M.WEB-T71 | 2026-12-01 | feature | closed | Each site runs a hands-free demo tour when opened with ?demo=1 or while MindAttic.Media.Capture is filming, so a recording shows the site in use | 923e4e8 |
| M.WEB-T72 | 2026-12-01 | chore | closed | The agent tooling the four sites brought with them when imported with full history: per-site .claude hooks, statusline, skills, commands and settings, .prose command stubs, and Codex doctor and digest scripts | 0d624a9 c14f5fc 36b87be |
| M.WEB-T73 | 2026-12-01 | chore | open | Abstract and rebuild the Hyperspace capture-demo gate: Hyperspace/index.htm:2077-2094 hand-copies Components' CaptureDemo forced()/armed(); use the spliced CAPTUREDEMO block the other three sites already use | — |
| M.WEB-T74 | 2026-12-01 | chore | open | Delete the four byte-identical site copies of .claude/hooks/quickload-on-do.ps1 and .claude/statusline.ps1 and their registrations in the four .claude/settings.json, plus mindattic.com's Last-Updated stamp hook, which stamps mindattic.com/index.htm on an edit to any site's index.htm and repeats the deploy's own stamp (M.WEB-T59) | — |
| M.WEB-T75 | 2026-12-01 | chore | open | Delete the 27 site .prose/commands/*.md stubs: each invokes mindattic-agent-standard\prose-agent.ps1, which does not exist; MAT-T39's .prose to .agent rename missed the site folders | — |
| M.WEB-T76 | 2026-12-01 | chore | open | Untrack mindattic.com and ryandebraal.com .claude/settings.local.json (personal permissions), ignore .claude/settings.local.json, and fix or delete both .claude/launch.json, which serve D:/Projects/Resume, a pre-import leftover, instead of the site | — |
| M.WEB-T77 | 2026-12-01 | chore | open | Remove the site .claude/skills (commit, discard, revert, run, ryandebraal.com deploy) and .claude/commands/deploy.md: they shadow the shared commands, the commit skills hard-code stale Co-Authored-By models, and mindatticcares' run skill is a placeholder | — |
| M.WEB-T78 | 2026-12-01 | chore | open | Abstract and rebuild the Codex doctor and digest: three drifted copies of tools/codex.ps1 and of .claude/hooks/inject-digest.ps1 (mindattic.com, mindatticcares.com, ryandebraal.com, 491 and 575 lines of diff) become one at the repo root, or are retired with codex-standard's own build-readme (MAT-T11) | — |
| M.WEB-T79 | 2026-12-01 | chore | open | Remove the three generated site README.htm and their tools/build-readme.ps1 wrappers (which call codex-standard/build-readme.ps1, retired by MAT-T11); READMEs are generated wiki pointers (HOUSE-LAW-14) | — |
| M.WEB-T80 | 2026-12-01 | fix | open | mindattic.com and mindatticcares.com both use project code MAC (docs/BIBLE.md:4 in each, mindattic.com tools/codex.ps1:3), so MAC-US-D1 names two different stories and M.WEB-T67, T68 cite them ambiguously | — |
| M.WEB-T81 | 2026-12-01 | feature | open | Membrane of E3: the toolbar tooltips (F3.1, Components Tooltip) and the skill tag tips (F3.2, Components Tag tip script) meet on one ryandebraal.com build: both spliced from the same MindAttic.Components tag, both open, flip and clamp on one page without fighting over the tooltip layer | — |
| M.WEB-T82 | 2026-12-01 | feature | open | Membrane of E5: the resume regression suite (F5.1) and the navigation and markup checks (F5.2) run as one verification pass over all four sites, so the polish step (F5.3) graduates stories on one green run; the sign-off M.WEB-T70 requires this membrane (R51) | — |
| M.WEB-T83 | 2026-12-01 | feature | open | Membrane of F5.1: themes and profiles (M.WEB-T63), exports (T64) and the host allow-list (T65) meet in one suite run: every theme and profile is mounted, each exports Markdown, HTML and PDF, and the allow-list watches the whole run | — |
| M.WEB-T84 | 2026-12-01 | feature | open | Membrane of F5.2: the playbook link and anchor checker (M.WEB-T67) and the HTML validity and dead-link check (T68) share one page list and run as one check over every site's index.htm | — |
| M.WEB-T85 | 2026-12-01 | feature | closed | MindAttic.Components web/sites.json: add a TOOLTIP block (type style, css Tooltip/tooltip.css, js Tooltip/tooltip.js, ids mindattic-components-tooltip-css/-js) to ryandebraal.com so build-sites.mjs regenerates the TOOLTIP marker block M.WEB-T4 inlined by hand | c707aa7 |
| M.WEB-T86 | 2026-12-01 | chore | closed | ryandebraal.com index.htm: replace the hand-written skill-tooltip placement in init() (lazy inject + flip below + clamp + --tt-arrow-x, lines ~7032-7137) with MindAtticTag.init({ selector: '.tag', tip: el => buildTooltip(el.dataset.skill) inner HTML, tipClass: 'tag-tooltip', onShow: the familiarity-bar lerp code currently inline in the mouseenter handler }); change buildTooltip(key) (line ~2158) to return only the inner <span> content (drop its own outer <span class="ma-tag__tip tag-tooltip">...</span> wrapper, since tag.js's build() now creates that wrapper itself); keep the existing mouseleave handler that cancels the familiarity-bar rAF lerp. The rebuilt TAG block (tag.js via MindAtticTag) already landed in M.WEB-T13; this is the remaining JS refactor in index.htm's own <script>. | 2a4b973 |
| M.WEB-T87 | 2026-12-03 | chore | closed | Commit the regenerated docs/USER_STORIES.md before the workspace reset (MAT-T541) | f22f6d2 |
| M.WEB-T88 | 2026-12-03 | chore | open | Where a non-epic ticket filed without a parent is seated and flagged, so none enters the plan unseated; move its children to where they really belong | — |
| M.WEB-T89 | 2026-12-03 | chore | closed | Where a non-epic ticket filed without a parent is seated and flagged, so none enters the plan unseated; move its children to where they really belong | children done |
| M.WEB-T90 | 2026-12-03 | fix | closed | Use the Release folder: one flat Release deploy, no C:\Apps or Debug/Release paths (MAT-T550) | febcd08 |
| M.WEB-T91 | 2026-12-03 | chore | closed | Where a non-epic ticket filed without a parent is seated and flagged, so none enters the plan unseated; move its children to where they really belong | children done |
| M.WEB-T92 | 2026-12-11 | feature | closed | mindattic.com: add privacy-policy.htm, terms-of-service.htm, data-deletion.htm and legal.css at the site root for the Meta (Facebook Login) app registration's Privacy Policy, Terms of Service and data deletion URLs, and publish live | bb0bd70, MindAttic.Deploy 4a7b5ac |
| M.WEB-T93 | 2026-12-11 | docs | closed | universe-wiki-subdomains-plan.md: GLMZ wiki moved off mindattic.com/glmz to mindattic.com/wiki/glmz, not a subdomain yet; refresh the stale 'what is there today' state | manual verify |
| M.WEB-T94 | 2026-12-11 | chore | open | Where a non-epic ticket filed without a parent is seated and flagged, so none enters the plan unseated; move its children to where they really belong | — |
| M.WEB-T95 | 2026-12-16 | feature | closed | Game privacy pages under mindattic.com/privacy/<package>.html (generated by PlayPublish), starting with the Hello World Demo | 26c4427; live 200 at https://mindattic.com/privacy/com.mindattic.playpublish.demo.html, identical to source |
| M.WEB-T96 | 2026-12-16 | feature | open | Intake works as one: wire its stories together and prove the feature's acceptance end to end | — |
| M.WEB-T97 | 2026-12-19 | feature | closed | mindattic.com/projects lists every project with a generated description, YouTube embed or placeholder and screenshot gallery, generated from the showcase root (part of MAT-T721) | children done |
| M.WEB-T98 | 2026-12-19 | feature | closed | mindattic.com/tools/build-projects.ps1: generate projects/index.htm (filterable grid by kind) and projects/{slug}/index.htm (description, YouTube nocookie embed or 'Tour video coming soon', lightbox gallery with shots/ 1920 max + 480 thumbs, GitHub link when projects.json github is set) from projects.json, R:\MindAttic\Capture sidecars/galleries (ffmpeg fallback when only the mp4 exists) and youtube.json; match mindattic.com/index.htm styling and pinned Components tag; idempotent; gitignore generated output like /mindattic.com/idiotproof/replays/; add a Projects button on the home page (index.htm has another agent's uncommitted homeBg fix - commit only your hunk). Contract: MAT-T721 SHOWCASE-CONTRACT. | 0a3cd53 |
| M.WEB-T99 | 2026-12-19 | feature | closed | Wire the projects showcase into MindAttic.Deploy projects.json: append a build-projects.ps1 powershell hook to mindattic.com's preDeploy (after build-sites.ps1, so it reads the new pin) and add an uploadDir site 'mindattic-projects' (sourceDir ../MindAttic.Web/mindattic.com/projects, ftpRemotePath /mindattic.com/projects, same preDeploy hook) - the linked mindattic.com upload is a flat files list and cannot ship subfolders. Dry-run only (npm run deploy -- --site mindattic-projects --dry-run and --site mindattic.com --dry-run); write MindAttic.Web docs/SHOWCASE.md documenting the pipeline. | 64e25a9 |
| M.WEB-T100 | 2026-12-20 | fix | closed | mindattic.com home background: an image still loading from an earlier homeBg.apply() can finish after a newer call and overwrite it (or restart the flicker and scan lines on the wrong image); a generation counter drops stale loads | 5013a0a |
