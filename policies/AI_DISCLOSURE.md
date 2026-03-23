# AI disclosure policy

Project-wide policy for disclosing AI tool use across all aitells artifacts: publications, site content, repositories, datasets, and derived outputs.

Version: 0.1 (draft)
Date: march 2026

## Purpose

The aitells project uses frontier language models at every level: as research tools (screening, extraction, grading), as content authors (site copy, documentation, blog posts), and as code contributors (rule development, infrastructure). This document specifies what gets disclosed, where, how, and under which framework.

The guiding principle is that disclosure should be **useful to the audience at each surface**, not performative. A researcher reading the annual report needs to know which model screened which records and what the correction rates were. A developer installing the aitells Vale package needs to know the rules work. That Claude wrote the README is context, not a methodological concern. A site visitor browsing the catalog needs to know the data is empirically grounded and that AI wrote the prose they're reading. Different surfaces, different audiences, different disclosure depth.

## Frameworks

Three external frameworks inform this policy, each covering a different slice of the project's output:

**PRISMA-trAIce** (Holst et al., 2025, JMIR AI 4:e80247). Extends PRISMA 2020 with 14 items for AI-transparent systematic reviews. Adopted in the research protocol (v0.4). Living guideline (cqh4046/PRISMA-trAIce, MIT). Covers:

- Tool identification, input/output data, and prompts
- Human oversight and performance metrics
- Flow diagram distinguishing AI from human screening

**GAMER** (Generative AI tools in Medical Research, Cacciamani et al., 2025, BMJ Evidence-Based Medicine). A reporting guideline for generative AI use across all research phases, developed with EQUATOR methods by 51 experts in 26 countries. Covers study design, data collection, analysis, and manuscript writing. Plans annual updates. Applies to the project's original research outputs (PNAS replication, corpus frequency analysis, cross-model vocabulary comparison) where AI generates or processes research data rather than synthesizing literature.

**AID Framework** (Artificial Intelligence Disclosure, Weaver, 2024, College & Research Libraries News). Modeled on CRediT, provides a structured vocabulary for describing AI contributions across categories: tool identification, conceptualization, data collection, data analysis, privacy/security, writing, and project administration. Fills the gap between task-level logging (which model did what) and project-level attribution (what role AI played). Used here for the project-wide contribution statement and adapted for per-surface disclosures.

A fourth standard, the **ISC Global Reporting Standard for AI Disclosure in Research**, is under development (International Science Council, COPE, STM, and the Global Young Academy, with consultations through May 2026). If adopted before the annual report ships, we update this policy to incorporate it. The ISC standard aims to harmonize what PRISMA-trAIce, GAMER, and AID each cover partially.

## Disclosure surfaces

### Research outputs

#### Annual report (systematic review)

**Framework:** PRISMA-trAIce (all 14 items).
**Location:** integrated throughout the report per the compliance mapping in the research protocol (v0.4, Reporting Framework section).
**Detail level:** full. Model names and versions, prompt versions, input/output schemas, human oversight procedures, inter-rater agreement metrics, correction rates, PRISMA-trAIce flow diagram with separate human/AI screening counts.
**Owner:** research protocol Phase 7 spec.

#### Original research papers

**Framework:** GAMER.
**Location:** Methods section of each paper, plus acknowledgments.
**Detail level:** full. For each research phase that used AI, report tool name and version, tasks performed, verification methods, and human oversight procedures. The PNAS replication, corpus frequency analysis, and cross-model vocabulary comparison each have different AI involvement profiles:

- **PNAS replication:** The text samples (the research data itself) come from AI generation. GAMER disclosure must cover model identity, prompt design, generation parameters, sample selection, and how the team validated the 67-feature analysis.
- **Corpus frequency analysis:** AI may assist with corpus processing and statistical computation. GAMER disclosure covers which steps used AI, what human verification looked like, and reproducibility of the pipeline.
- **Cross-model vocabulary comparison:** The model is both the subject and (if used for analysis) a tool. GAMER disclosure must carefully separate the two roles.

**Owner:** each paper's methods section. Templates derived from GAMER checklist during the research phase.

#### Hugging Face datasets

**Framework:** Hugging Face dataset card template, supplemented with AID categories.
**Location:** dataset card for each published dataset (`aitells/research-corpus`, `aitells/evaluation-corpus`).
**Detail level:** medium. The dataset card describes the AI models in the data pipeline (screening, extraction, generation), the human review process, known limitations of AI-assisted data production, and the license status of AI-generated content. The evaluation corpus card must also disclose which models generated the text samples and the prompt strategies used.
**Owner:** dataset publication scripts (`make publish-hf`). Dataset card templates in the research repo.

---

### Site content

#### aitells.org colophon and /about page

**Framework:** AID-adapted.
**Location:** `/about/` page, plus a footer colophon on every page.
**Detail level:** medium. The `/about/` page carries a project-level AID contribution statement (see below), identifies which models write the content (Claude primarily, with ChatGPT and Gemini for model-specific samples), notes that the aitells Vale package lints all content before publication, explains the `aitellsbot` commit convention for AI-authored content, and states that human editorial review covers data accuracy, completeness, and anything the linter can't catch.

The footer colophon is short: "Written by Claude. Linted with aitells Vale." with a link to `/about/` for the full disclosure.

**Owner:** content strategy doc. `/about/` page template.

#### Blog posts

**Framework:** per-post attribution.
**Location:** post metadata (author field) and git history.
**Detail level:** light. Blog posts authored by AI carry `aitellsbot` as the author in frontmatter. Posts with human authorship carry the human's name. Collaboratively written posts (human outline, AI draft, human revision) carry the human author with an inline note: "Drafted with [model]. Linted with aitells Vale."
**Owner:** content strategy doc. Blog post schema.

#### Pattern catalog entries

**Framework:** built into the content schema.
**Location:** pattern entry frontmatter (`models` field for which models exhibit the pattern, plus generation metadata for the example text).
**Detail level:** embedded. Each pattern entry tracks which models produced the example text via the `models` schema field. The catalog schema should also note that entry descriptions and rewrite suggestions were AI-drafted and human-reviewed. This is part of the content model, not a separate disclosure layer.
**Owner:** catalog schema doc. Pattern entry template.

#### /research/ pages

**Location:** methods section of each research summary page.
**Detail level:** medium. Each `/research/` page describes the AI role in its analysis. For bibliography entries (summarizing external sources), this is minimal: "Summary drafted by Claude, reviewed by [human]." For original research entries, this follows the GAMER framework adapted for web presentation.
**Owner:** content strategy doc. Research entry template.

---

### Repositories

#### Boilerplate

Every repository in the `aitells` organization opens its `## AI disclosure` section with the same boilerplate:

> This repository is part of the [AITells](https://aitells.org) project, which uses AI tools extensively across research, content, and code. The project-wide [AI disclosure policy](https://github.com/aitells/.github/blob/main/policies/AI_DISCLOSURE.md) describes the disclosure policy for each output category.

Repo-specific details follow the boilerplate. New repositories must copy this pattern.

#### aitells/vale

Structured disclosure section in the README covering: AI wrote most rule definitions, documentation, and test cases. A human designed the rule categories, severity assignments, and quality criteria. The team validated AI-generated rules against test documents with known patterns. Rule development used Claude primarily, with ChatGPT and Gemini for cross-model validation. The CITATION.cff lists the human author, and AI does not appear as an author (per COPE guidance).

**Framework:** AID-adapted (tool-level disclosure).

#### aitells.org (site repo)

README disclosure covering: site content is AI-written and linted by the aitells Vale package. The `aitellsbot` commit author convention tracks AI authorship. Build-time generation produces derived artifacts (snippet pages, rule pages). The Astro/Cloudflare build pipeline has no AI components (AI is in content authoring, not the SSG).

**Framework:** AID-adapted (repo-level disclosure).

#### aitells/aitells (research repo)

README disclosure: AI is a research instrument in this project, not just a writing aid. The README covers the controlled/uncontrolled execution distinction. PRISMA-trAIce applies to the annual report and GAMER to original research.

**Framework:** PRISMA-trAIce and GAMER (referenced, not duplicated).

#### GitHub organization profile

A `profile/README.md` in this `.github` repo with a brief project description and a link to this policy.

---

### Derived artifacts

#### System prompt snippet

**Location:** `/snippet/` page on the site. Raw file available for download.
**Detail level:** light. The build step generates the snippet from the pattern catalog. A header comment in the generated file should note: "Generated from the aitells.org pattern catalog. Pattern descriptions are AI-drafted, human-reviewed, and backed by the sources listed at aitells.org/research/."
**Owner:** build-time generation script. Snippet template.

#### Agent skill

**Location:** skill documentation at `/skills/fix-ai-prose/`.
**Detail level:** light. The skill page should note that the skill's instructions reference AI-drafted pattern descriptions from the catalog. The skill itself is a prompt template. Its behavior depends on whichever model executes it.
**Owner:** skill documentation template.

---

## Project-level AID contribution statement

The following statement adapts the AID Framework categories to describe AI's role across the aitells project. It belongs on the `/about/` page, and repository READMEs can link to it.

- **Tool identification.** Claude (Anthropic) is the primary AI tool, used for content authoring, research screening and extraction, code development, and documentation. ChatGPT (OpenAI) and Gemini (Google) handle cross-model validation and model-specific text sample generation. All models run through their respective APIs or chat interfaces. Model versions go into the research execution log per-task and git history per-commit.
- **Conceptualization.** Humans designed the project's research questions, evidence grading system, source taxonomy, pattern categorization scheme, and site architecture. AI contributed to refining definitions, identifying edge cases, and stress-testing criteria through extended collaborative sessions. Humans made all conceptual decisions.
- **Data collection.** AI screens candidate sources for the research corpus (title/abstract and full-text stages) with human review of all final inclusion decisions. Calibration measures human-AI agreement, and reflexivity analysis checks for model-specific bias. Search execution mixes programmatic methods (Semantic Scholar API) with manual database and platform searches, plus AI-assisted structured capture for Tier 3-4 sources.
- **Data analysis.** AI drafts pattern extractions, quality assessments, evidence grades, and pattern consolidation decisions. Humans review all outputs. Correction rates track divergence between AI drafts and human-reviewed finals at the field level.
- **Writing.** AI writes the site content (catalog entries, research summaries, blog drafts, documentation), the aitells Vale package documentation, and assists with research protocol drafting. All published content passes through aitells Vale linting and human editorial review. Git history separates AI-authored commits (`aitellsbot`) from human editorial commits.
- **Privacy and security.** AI models process no personally identifiable information beyond publicly available author names. The project stores source PDFs locally and does not upload them to AI providers. The research corpus contains metadata and structured extractions, not full-text reproductions of copyrighted sources.
- **Project administration.** Humans manage the project direction, release schedule, publication strategy, and community engagement. AI assists with administrative tasks (changelog drafting, CI configuration, dependency management) but does not make project-level decisions.

---

## Framework selection guide

| Output type | Framework | Key rule |
|---|---|---|
| Systematic review / annual report | PRISMA-trAIce | Full 14-item checklist |
| Original research paper | GAMER | Per-phase AI use reporting |
| Dataset publication | HF dataset card + AID | Pipeline and provenance |
| Site content | AID-adapted colophon | Author attribution, linting disclosure |
| Repository | AID-adapted README | Contribution description |
| Project-level | AID contribution statement | Full role taxonomy |
| Blog post | Per-post attribution | Author field, inline note |
| Generated artifact | Provenance header | Source and review process |

---

## Open questions

### Granularity of per-page disclosure on the site

The content strategy says "a colophon, not a disclaimer." The current plan is a site-wide footer plus a detailed `/about/` page. An alternative is per-page metadata (visible in frontmatter, rendered as a small note) showing which model drafted the page and whether it passed linting. More detailed but risks cluttering the reading experience. Worth testing both during the pilot content sprint.

### CITATION.cff and AI attribution

The aitells Vale repo has a CITATION.cff listing the human author. The CFF format has no AI attribution field. A `references` entry pointing to the AID statement could work, or a note in the `abstract` field. May be worth waiting for the ISC Global Reporting Standard to see if it addresses citation metadata.

### ISC Global Reporting Standard timeline

Consultations run through May 2026. If the standard ships before the annual report, we should update this policy to map ISC requirements to the current PRISMA-trAIce + GAMER + AID structure. The ISC standard may subsume or conflict with the multi-framework approach here.

### Disclosure for AI-generated Vale rules

The aitells Vale rules themselves are AI-generated artifacts. The README acknowledges this, but individual rule YAML files could carry a comment noting AI authorship. Low priority but worth considering for full transparency.

---

## Revision history

| Version | Date | Changes |
|---|---|---|
| 0.1 | March 2026 | Initial draft. Mapped all disclosure surfaces, adopted GAMER for original research, AID for project-level contribution statements, established framework selection guide, repository boilerplate convention. Canonical location: `aitells/.github/policies/ai-disclosure.md`. |
