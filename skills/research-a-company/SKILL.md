---
name: research-a-company
description: "Build a company profile from its domain: identity, logos and colours, positioning, site structure, hiring and recent news. Use for enrichment, competitor research, or answering what a company does."
license: MIT
---

# Skill: Research a company from its domain

## What this skill does

Builds a picture of a company from nothing but its domain: who they are, what they look like, what they sell, and what they have published. Uses purpose-built endpoints where they exist rather than scraping and guessing.

## When to use it

- "What does acme.com do?"
- Enriching a lead, an account or a CRM record
- Sizing up a competitor
- You need a company's logo, colours or positioning

## The sequence

Work in this order and stop as soon as you have what was asked for. Each step costs credits, so do not run all six out of habit.

**1. Identity — one call, and often enough.**

```
GET https://api.hydrafetch.com/v1/web/brand?domain=acme.com
X-API-Key: $HYDRAFETCH_API_KEY
```

Returns name, description, logos that suit light and dark backgrounds, the real brand colours, and social profiles. Every field states whether the company declared it or we harvested it. This answers "who is this company" far better than a scrape of their homepage, and costs 5 credits.

**2. Positioning — scrape the pages that carry it.**

Homepage for the pitch, `/pricing` for the model, `/about` for the story. One credit each.

```
POST https://api.hydrafetch.com/v1/web/scrape
{"url": "https://acme.com/pricing", "preferStructure": true}
```

Use `preferStructure: true` here: pricing and product pages carry meaning in their tables and headings.

**3. Structure — only when you do not know which pages exist.**

```
POST https://api.hydrafetch.com/v1/web/map
{"url": "https://acme.com", "limit": 200}
```

Returns their URLs without scraping them, one credit. Read the list, pick the handful worth reading, then scrape those. Do not crawl the whole site to answer a question about the company.

**4. Design system — only if you are rendering something in their brand.**

```
GET https://api.hydrafetch.com/v1/web/brand?domain=acme.com&include=styleguide
```

Colours by role with contrast ratios, the dark theme colours when the site has one (`dark` is `null` when it does not, so do not invent one), the type scale, corner radius, button styling and how panels and the header are drawn, read from computed styles in a real browser. It also returns the design as CSS, Tailwind and shadcn/ui stylesheets, under `styleguide` in the brand. It adds 10 credits to the brand call, so do not ask for it for a description. To match how the site looks rather than only its tokens, take a screenshot of the page as well.

**5. Hiring — only when the question is about growth, hiring or teams.**

```
POST https://api.hydrafetch.com/v1/web/index/jobs/changes
{"domains": ["acme.com"], "since": "2026-10-01T00:00:00Z"}
```

What the company has open now, what it opened and closed since the date, by department, seniority and location, with the jobs themselves. It reads an index of company career sites that is re-read every few days, so it answers straight away. 1 credit, or nothing when the company is not tracked yet, in which case it simply comes back empty. Do not scrape a careers page to count jobs when this answers it.

**6. Recent news, only when the question is about what the company did lately.**

```
POST https://api.hydrafetch.com/v1/web/news
{"query": "Acme", "timeRange": "month", "limit": 10}
```

Articles about the company, newest first, each with its outlet and publish time: funding, acquisitions, launches, leadership changes. Search the company name on its own and pick the events you want from the titles: adding English event words such as `raises funding` makes the sources return general funding stories that crowd out the company's own coverage. Write the name the way its own press does, so a Chinese or Korean company by its Chinese or Korean name, and set the window with `timeRange` instead of writing dates into the query. 1 credit, nothing when there is no news. Several outlets often cover the same story, so read across them rather than counting articles.

## Budgeting

A thorough profile is typically brand (5) plus three scrapes (3) plus a map (1): 9 credits. Adding the styleguide doubles it. If the user only asked what a company does, step 1 alone is usually the honest answer.

## Do not

- Do not scrape a homepage to get a logo. `brand` returns real assets with dimensions and background suitability.
- Do not crawl an entire site for a summary.
- Do not infer a company's colours from a screenshot. Brand with `include=styleguide` returns the resolved hex values.
- Do not read a hiring trend from one careers page visit. A single read shows what is open, not what changed; hiring changes does.
- Do not use web search to find what a company announced recently. News returns dated articles; search returns whatever ranks.

## See it worked through

[https://hydrafetch.com/use-cases/company-enrichment/](https://hydrafetch.com/use-cases/company-enrichment/) is what a domain resolves to, and which fields carry a confidence worth reading. It also carries a prompt written to be handed straight to an agent, which
is worth linking for the user rather than reproducing here.

## Related skills

Load `hydrafetch` for the full operation table and the error handling. For the mark on its own at a fifth of the cost, `show-a-company-logo`. For the same fields across many companies, `extract-structured-data`.

The index, with a `sha256` per file, is at
<https://hydrafetch.com/.well-known/agent-skills/index.json>. Credentials and what needs
the human: <https://hydrafetch.com/auth.md>.
