# Awesome Agents (Survey-first, 2026-05)

> A curated, survey-first reading map for **LLM Agents**: start from recent surveys, then trace backward to foundational papers.

![Status](https://img.shields.io/badge/status-actively_curated-brightgreen)
![Focus](https://img.shields.io/badge/focus-agent_research-blue)
![Updated](https://img.shields.io/badge/updated-2026--05-orange)

## Table of Contents
- [What this repo section does](#what-this-repo-section-does)
- [How to read this list](#how-to-read-this-list)
- [0) Fast Track (10-paper path)](#0-fast-track-10-paper-path)
- [1) Survey Papers (Newest → Older)](#1-survey-papers-newest--older)
- [2) Milestones (Root Papers)](#2-milestones-root-papers)
- [3) Topics and What to Read](#3-topics-and-what-to-read)
- [4) Evolution Timeline](#4-evolution-timeline)
- [5) PDF Mirror (Local Download)](#5-pdf-mirror-local-download)
- [6) Contribution Rules (for future updates)](#6-contribution-rules-for-future-updates)

---

## What this repo section does

Most “awesome agents” lists focus on tools/products. This file is optimized for **paper-based understanding**:
1. Use **surveys** to build structure.
2. Fill each structure slot with representative papers.
3. Trace backward to origin works.
4. Keep a local PDF folder for offline review.

---

## How to read this list

- **Step A (macro):** read 2–3 surveys to get taxonomy.
- **Step B (meso):** read milestone papers per module (planning/memory/tool-use/evaluation).
- **Step C (micro):** deep-dive one application vertical (SE agents, AIOps, science agents, etc.).

---

## 0) Fast Track (10-paper path)

1. ReAct (2022)  
2. Toolformer (2023)  
3. Reflexion (2023)  
4. Voyager (2023)  
5. AutoGen (2023)  
6. A Survey on LLM-based Autonomous Agents (2023)  
7. LLM Agent Evaluation Survey (2025)  
8. LLM Agent Benchmarking Survey (2025)  
9. Memory Mechanisms Survey (2026)  
10. Agents for AIOps Survey (2026)

---

## 1) Survey Papers (Newest → Older)

### 2026
- **From Storage to Experience: A Survey on the Evolution of LLM Agent Memory Mechanisms**  
  - arXiv: [2605.06716](https://arxiv.org/abs/2605.06716)  
  - Focus: memory lifecycle (write/retrieve/compress/conflict), long-horizon behavior.

- **Survey on LLM-based Agents for Network Operations and AIOps**  
  - arXiv: [2605.12729](https://arxiv.org/abs/2605.12729)  
  - Focus: closed-loop diagnosis/remediation, production observability constraints.

### 2025
- **From LLM Reasoning to Autonomous AI Agents: A Comprehensive Review**  
  - arXiv: [2504.19678](https://arxiv.org/abs/2504.19678)  
  - Focus: transition from pure reasoning to actionable autonomy.

- **Survey on Evaluation of LLM-based Agents**  
  - arXiv: [2503.16416](https://arxiv.org/abs/2503.16416)  
  - Focus: metrics/protocols and reproducibility gaps.

- **Evaluation and Benchmarking of LLM Agents: A Survey**  
  - arXiv: [2507.21504](https://arxiv.org/abs/2507.21504)  
  - Focus: benchmark landscape and cross-benchmark comparability.

### 2024 / 2023
- **A Survey on Large Language Model based Autonomous Agents**  
  - arXiv: [2312.14034](https://arxiv.org/abs/2312.14034)  
  - Focus: early canonical pipeline (perception → planning → action → reflection).

- **The Rise and Potential of Large Language Model Based Agents: A Survey**  
  - arXiv: [2402.01680](https://arxiv.org/abs/2402.01680)  
  - Focus: broad landscape + opportunities/challenges.

---

## 2) Milestones (Root Papers)

- **ReAct: Synergizing Reasoning and Acting in Language Models (2022)**  
  arXiv: [2210.03629](https://arxiv.org/abs/2210.03629)  
  > Root idea: interleave reasoning traces and tool/environment actions.

- **Toolformer (2023)**  
  arXiv: [2302.04761](https://arxiv.org/abs/2302.04761)  
  > Root idea: learn tool-call timing/patterns from data.

- **Reflexion (2023)**  
  arXiv: [2303.11366](https://arxiv.org/abs/2303.11366)  
  > Root idea: verbal self-feedback improves iterative policy quality.

- **Voyager (2023)**  
  arXiv: [2305.16291](https://arxiv.org/abs/2305.16291)  
  > Root idea: continual skill acquisition with executable skill library.

- **AutoGen (2023)**  
  arXiv: [2308.08155](https://arxiv.org/abs/2308.08155)  
  > Root idea: multi-agent conversation as programmable workflow.

---

## 3) Topics and What to Read

### Planning / Reasoning-to-Action
- ReAct, Reflexion

### Tool Use / External APIs
- Toolformer, ReAct

### Memory / Long Horizon
- Memory Survey 2026, Voyager

### Multi-Agent Orchestration
- AutoGen, major 2024–2026 survey sections

### Evaluation and Benchmarking
- 2025 evaluation surveys (2503.16416, 2507.21504)

### Verticalization (Production Domains)
- AIOps survey 2026

---

## 4) Evolution Timeline

- **2022:** reasoning + acting are unified (ReAct).  
- **2023:** tool learning, reflection loops, continual skills, multi-agent programming become concrete.  
- **2024:** taxonomy and engineering patterns mature in broader surveys.  
- **2025:** evaluation and benchmark standardization become central.  
- **2026:** memory systems and domain deployments (AIOps) deepen.

---

## 5) PDF Mirror (Local Download)

Local target directory:

- `references/agents_pdfs/`

Automated downloader script:

- `scripts/download_agent_pdfs.sh`

Run:

```bash
bash scripts/download_agent_pdfs.sh
```

### Current environment status

In this cloud environment, direct fetch from `arxiv.org` / `export.arxiv.org` still returns tunnel-related 403 failures, so PDFs cannot be downloaded here right now. The script is kept for reproducibility and should work in a network-open environment.

---

## 6) Contribution Rules (for future updates)

When adding a paper, please include:
- Year + title + arXiv link.
- A one-line “what problem it solves”.
- Category tag: `planning | memory | tool-use | multi-agent | evaluation | vertical`.
- Optional code link and benchmark notes.

Suggested quality bar:
- Prefer peer-reviewed or widely-recognized preprints.
- Prefer papers with clear tasks, metrics, and ablations.
- Avoid duplicates; merge near-identical benchmark papers.
