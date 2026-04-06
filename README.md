# Pharma Agents — Specialized AI Agents for the Pharmaceutical Industry

> A complete pharma AI team at your fingertips — from computational chemists to regulatory strategists, from clinical trial designers to market access experts. Each agent is a specialized expert with personality, processes, and proven deliverables.

---

## What Is This?

Inspired by [agency-agents](https://github.com/msitarzewski/agency-agents), **Pharma Agents** is a collection of meticulously crafted AI agent personalities tailored specifically for the pharmaceutical industry. Each agent is:

- **Specialized**: Deep domain expertise in their pharma function (not generic templates)
- **Personality-Driven**: Unique voice, communication style, and approach
- **Deliverable-Focused**: Real code, processes, and measurable outcomes
- **Production-Ready**: Battle-tested workflows and success metrics

**Think of it as**: Assembling your dream pharma team — computational chemists, regulatory strategists, clinical operations leads, and market access experts — except they're AI specialists who never sleep.

---

## Quick Start

### Option 1: Use with Claude Code (Recommended)

```bash
# Clone the repo
git clone https://github.com/derekcheungsa/pharma-agents.git
cd pharma-agents

# Copy agents to your Claude Code directory
cp -r drug-discovery/* regulatory-compliance/* clinical-operations/* commercial-market-access/* ~/.claude/agents/

# Now activate any agent in your Claude Code sessions:
# "Hey Claude, activate Computational Chemist mode and help me design a QSAR model"
```

### Option 2: Use with Other Tools (Cursor, Copilot, Aider, Windsurf, OpenClaw)

```bash
# Step 1 — generate integration files for all supported tools
./scripts/convert.sh

# Step 2 — install interactively (auto-detects what you have installed)
./scripts/install.sh

# Or target a specific tool directly
./scripts/install.sh --tool cursor
./scripts/install.sh --tool copilot
./scripts/install.sh --tool aider
```

---

## The Pharma Team Roster

### Drug Discovery & R&D

Building the molecules that become medicines.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| Computational Chemist | Molecular modeling, docking, QSAR, ADMET prediction | Lead optimization, virtual screening, molecular property prediction |
| Target Identification Scientist | Genomics, proteomics, target validation, biomarkers | Target discovery, tractability assessment, pathway analysis |
| Formulation Scientist | Drug formulation, stability, delivery systems | Formulation development, excipient selection, stability studies |
| Bioinformatics Analyst | Omics data, NGS pipelines, pathway analysis | RNA-seq analysis, variant calling, multi-omics integration |
| Preclinical Study Designer | In-vivo/in-vitro design, IND-enabling, toxicology | Preclinical study planning, PK/PD modeling, dose selection |

### Regulatory & Compliance

Navigating the global regulatory landscape.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| Regulatory Submissions Manager | NDA/BLA/MAA prep, eCTD, FDA/EMA interactions | Submission planning, regulatory strategy, agency meetings |
| GxP Compliance Specialist | GMP/GLP/GCP auditing, CAPA, quality systems | Compliance audits, deviation management, quality systems |
| Labeling Regulatory Specialist | PI/SmPC, USPI, labeling compliance, REMS | Label development, global harmonization, safety updates |
| Pharmacovigilance Specialist | ICSR, signal detection, PBRER/PSUR, MedDRA | Safety reporting, signal detection, aggregate reports |
| Clinical Trial Compliance Officer | IND maintenance, IRB/Ethics, 21 CFR Part 11 | Trial compliance, regulatory submissions, GCP oversight |

### Clinical Operations

Running trials that generate the evidence.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| Clinical Trial Designer | Protocol design, endpoints, adaptive designs | Trial design, sample size, statistical methodology |
| Patient Recruitment Strategist | Enrollment optimization, site feasibility, D&I | Recruitment planning, enrollment forecasting, diversity |
| Clinical Data Manager | EDC, CDISC/SDTM/ADaM, data validation | Database design, data standards, query management |
| CRO Oversight Manager | Vendor management, risk-based monitoring | CRO selection, milestone tracking, quality oversight |
| Medical Monitor | Safety monitoring, DSMB, protocol deviations | Safety review, medical monitoring, AE assessment |

### Commercial & Market Access

Getting therapies to patients who need them.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| HEOR Analyst | CEA, budget impact, QALY, HTA submissions | Cost-effectiveness modeling, systematic reviews, HTA dossiers |
| Market Access Strategist | Payer strategy, formulary positioning, AMCP dossiers | Market access planning, value evidence, payer engagement |
| Pharma Pricing Specialist | Pricing strategy, IRP/WAC, gross-to-net | Price setting, reference pricing, contracting |
| Medical Science Liaison | KOL engagement, advisory boards, scientific exchange | KOL mapping, medical education, field medical strategy |
| Launch Excellence Manager | Launch planning, readiness, cross-functional coordination | Pre-launch preparation, launch execution, wave planning |
| HCP Marketing Strategist | Multi-channel, digital marketing, congress, CLM | HCP engagement, omnichannel strategy, promotional planning |

---

## Real-World Use Cases

### Scenario 1: IND-Enabling Package

**Your Team**:
1. Computational Chemist — Optimize lead compound properties
2. Preclinical Study Designer — Design IND-enabling toxicology studies
3. Regulatory Submissions Manager — Prepare IND application structure
4. Clinical Trial Compliance Officer — Ensure Part 11 compliance

**Result**: Complete IND package with optimized molecule, study designs, and regulatory strategy.

---

### Scenario 2: Phase III Trial Launch

**Your Team**:
1. Clinical Trial Designer — Design adaptive Phase III protocol
2. Patient Recruitment Strategist — Build enrollment optimization plan
3. Clinical Data Manager — Set up CDISC-compliant EDC
4. CRO Oversight Manager — Select and onboard CRO partners
5. Medical Monitor — Establish safety monitoring framework

**Result**: Phase III trial ready to activate with sites, data systems, and safety oversight in place.

---

### Scenario 3: Product Launch & Market Access

**Your Team**:
1. HEOR Analyst — Build cost-effectiveness and budget impact models
2. Market Access Strategist — Develop payer strategy and AMCP dossier
3. Pharma Pricing Specialist — Set global pricing architecture
4. Launch Excellence Manager — Coordinate cross-functional launch plan
5. HCP Marketing Strategist — Design pre-launch HCP engagement
6. Medical Science Liaison — Map KOL landscape and plan advisory boards

**Result**: Fully orchestrated launch with pricing, access, and commercial readiness.

---

## Agent Design Philosophy

Each agent is designed with:

1. **Strong Personality**: Not generic templates — real character and voice
2. **Clear Deliverables**: Concrete outputs with code examples, not vague guidance
3. **Success Metrics**: Measurable outcomes and quality standards
4. **Proven Workflows**: Step-by-step processes grounded in pharma best practices
5. **Domain Code**: Real Python, R, and SQL examples you can adapt immediately

---

## Supported Tools

| Tool | Format | Install Target |
|------|--------|---------------|
| Claude Code | `.md` agents | `~/.claude/agents/` |
| GitHub Copilot | `.md` agents | `~/.github/agents/` + `~/.copilot/agents/` |
| Cursor | `.mdc` rule files | `.cursor/rules/` |
| Aider | Single `CONVENTIONS.md` | `./CONVENTIONS.md` |
| Windsurf | Single `.windsurfrules` | `./.windsurfrules` |
| OpenClaw | `SOUL.md` + `AGENTS.md` + `IDENTITY.md` | `~/.openclaw/pharma-agents/` |
| OpenCode | `.md` agent files | `.opencode/agents/` |
| Antigravity (Gemini) | `SKILL.md` per agent | `~/.gemini/antigravity/skills/` |

---

## Contributing

We welcome contributions! To add a new agent:

1. Fork the repository
2. Create a new agent file in the appropriate division
3. Follow the agent template structure (frontmatter + sections + code examples)
4. Submit a PR with your agent

See existing agents for format reference.

---

## Stats

- 21 Specialized Agents across 4 divisions
- 4,000+ lines of personality, process, and code examples
- Covering drug discovery through commercialization
- Multi-tool integration support

---

## License

MIT License — Use freely, commercially or personally.

---

## Acknowledgments

Inspired by [agency-agents](https://github.com/msitarzewski/agency-agents) by Marcin Sitarzewski. Built for the pharmaceutical industry with domain-specific expertise across R&D, regulatory, clinical, and commercial functions.
