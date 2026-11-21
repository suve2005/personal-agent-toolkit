# Personal Agent Toolkit

A reusable collection of specialized AI agents, engineering skills, project templates, and technical references for software development, AI research, and cross-domain engineering.

This repository is designed to work with **Claude Code**, with a compatibility layer for its agents and skills.

---

## 1. Overview

The Personal Agent Toolkit provides four main components:

| Component | Purpose |
|---|---|
| **Agents** | Specialized AI assistants with defined responsibilities and permissions |
| **Skills** | Reusable technical knowledge, methodologies, and workflows |
| **Templates** | Standardized starting points for project documentation |
| **References** | Supporting documentation and technical resources |

The toolkit supports different engineering domains, including:

- Software engineering
- Backend and frontend development
- AI and machine learning
- Neuromorphic computing
- Robotics and autonomous systems
- Embedded systems and IoT
- Digital hardware and computer architecture
- Systems programming
- Cybersecurity
- DevOps and infrastructure
- Academic and technical research

**The toolkit does not impose a universal project workflow.** Each project should have its own integration plan, agent assignments, skill selection, and execution workflow.

---

## 2. Repository Structure

```text
personal-agent-toolkit/
│
├── .claude/
│   ├── agents/
│   │   ├── orchestrator.md
│   │   ├── architect.md
│   │   ├── researcher.md
│   │   ├── coder.md
│   │   ├── software-engineer.md
│   │   ├── test-engineer.md
│   │   ├── debugger.md
│   │   └── security-reviewer.md
│   │
│   ├── skills/
│   │   ├── orchestrator/
│   │   ├── architect/
│   │   ├── researcher/
│   │   ├── coder/
│   │   ├── software-engineer/
│   │   ├── test-engineer/
│   │   ├── debugger/
│   │   ├── security-reviewer/
│   │   └── [links to canonical skills]
│   │
│   └── settings.json
│
├── agents/
│   └── [canonical agent specifications]
│
├── skills/
│   ├── 01-requirements-planning/
│   ├── 02-architecture-design/
│   ├── 03-software-engineering/
│   ├── ...
│   └── 18-engineering-tools/
│
├── templates/
│   ├── AGENTS.md
│   ├── CLAUDE.md
│   ├── architecture-decision.md
│   ├── issue_tracker.md
│   ├── project_brief.md
│   ├── testing_strategy.md
│   └── report.md
│
├── references/
├── scripts/
│
├── .gitignore
├── README.md
└── LICENSE
```

### Understanding the structure

| Directory | Description |
|---|---|
| `agents/` | Canonical specifications defining each agent's identity, responsibilities, workflow, and boundaries |
| `.claude/agents/` | Claude Code adapters that expose the canonical agents as project-level subagents |
| `skills/` | Canonical reusable skill implementations |
| `.claude/skills/` | Claude Code skill integrations, including slash-command launchers and links to canonical skills |
| `templates/` | Reusable project documentation templates |
| `references/` | Supporting technical references |
| `scripts/` | Utility scripts and automation |

The `.claude/` directory is the Claude Code compatibility layer. It references the canonical resources rather than maintaining independent copies of agent specifications and existing skills.

---

## 3. Getting Started with Claude Code

### 3.1 Requirements

You need:

- Claude Code installed.
- An authenticated Claude account with access to Claude Code.
- Git installed.
- The Personal Agent Toolkit repository cloned locally.

### 3.2 Start Claude Code

Open a terminal and navigate to the repository root:

```bash
cd path/to/personal-agent-toolkit
```

Start Claude Code:

```bash
claude
```

Start Claude Code from the repository root so that it can discover the project's `.claude/agents/` and `.claude/skills/` directories.

### 3.3 Verify the integration

Ask Claude:

```text
List the project-level subagents available in this repository.

Inspect .claude/agents/ and report:
- Agent names and descriptions
- Adapter files
- Canonical specifications
- Configured tool permissions

Do not modify any files.
```

You should see the eight project-level subagents.

**Note:** The `/agents` management wizard has been removed in newer Claude Code versions. Subagents can still be defined and managed through their files in `.claude/agents/`.

---

## 4. Using Agents

Agents are specialized assistants with individual responsibilities, instructions, and tool permissions.

The toolkit currently provides eight agents.

| Agent | Main responsibility |
|---|---|
| Orchestrator | Coordinates tasks and specialist agents |
| Architect | Requirements analysis and system architecture |
| Researcher | Technical and academic research |
| Coder | Cross-domain implementation |
| Software Engineer | Software development and integration |
| Test Engineer | Testing and verification |
| Debugger | Root-cause investigation |
| Security Reviewer | Defensive security assessment |

There are two main ways to invoke these agents:

1. Direct invocation through slash commands.
2. Natural-language delegation through Claude Code.

### 4.1 Direct invocation using slash commands

The toolkit provides eight optional slash-command launchers.

| Slash command | Agent launched |
|---|---|
| `/orchestrator` | Orchestrator |
| `/architect` | Architect |
| `/researcher` | Researcher |
| `/coder` | Coder |
| `/software-engineer` | Software Engineer |
| `/test-engineer` | Test Engineer |
| `/debugger` | Debugger |
| `/security-reviewer` | Security Reviewer |

Enter the command followed by your task.

For example:

```text
/architect Design the system architecture for my autonomous ground robot.
```

The launcher invokes the corresponding subagent in a separate context.

### 4.2 Natural-language invocation

You do not always need to use slash commands.

You can ask Claude Code to use a specific subagent through an ordinary prompt.

For example:

```text
Use the architect subagent to design the architecture
for this project.

First inspect the existing requirements and repository.
Identify constraints, propose an architecture, and explain
the trade-offs.

Do not implement anything.
Present the design for my approval.
```

Claude Code can recognize the requested subagent and delegate the task to it.

The following examples provide ready-to-use prompts for all eight agents.

### 4.3 Agent invocation examples

#### 1. Architect

**Purpose:** Requirements analysis, architecture design, technical decisions, and system decomposition.

```text
Use the architect subagent to design the architecture
for this project.

First inspect the existing requirements and repository.
Identify constraints, propose an architecture, and explain
the trade-offs.

Consider relevant hardware, software, performance,
security, scalability, and integration constraints.

Do not implement anything.
Present the design for my approval.
```

#### 2. Researcher

**Purpose:** Technical investigations, academic research, literature reviews, algorithm analysis, and research reports.

```text
Use the researcher subagent to investigate the following
technical topic:

[Describe the research topic]

Prioritize academic papers, primary sources, technical
documentation, and credible research publications.

Compare relevant approaches, identify research gaps,
and explain the limitations of existing solutions.

Distinguish established findings, reported results,
interpretations, and hypotheses.

Do not fabricate sources or experimental evidence.

Prepare a structured research report with traceable
references and recommendations.
```

#### 3. Coder

**Purpose:** Cross-domain implementation, including software, AI/ML, embedded systems, digital hardware, and robotics.

```text
Use the coder subagent to implement the following
approved task:

[Describe the implementation task]

First inspect the existing repository, requirements,
and approved architecture.

Identify the relevant files and implementation scope.

Follow the existing design and project conventions.
Do not introduce unapproved design changes.

If you encounter a design decision or multiple
reasonable implementation alternatives, explain the
options, trade-offs, and recommendation, then wait
for my approval.

Implement only the approved scope and report the
files changed and verification performed.
```

#### 4. Software Engineer

**Purpose:** Software development, backend and frontend implementation, APIs, databases, integration, and software quality.

```text
Use the software-engineer subagent to work on the
following software engineering task:

[Describe the task]

Inspect the existing codebase, architecture, interfaces,
and project instructions before making changes.

Evaluate the impact on existing modules, APIs,
database structures, and integrations.

Follow the approved requirements and design.

Do not make unapproved architectural changes,
interface changes, dependency additions, or refactors.

If an important design decision is required, explain
the alternatives and wait for my approval.

Implement the approved scope and report the results.
```

#### 5. Test Engineer

**Purpose:** Test planning, test development, verification, benchmarking, and quality assurance.

```text
Use the test-engineer subagent to verify the following
component or feature:

[Describe the component or feature]

Inspect the requirements, acceptance criteria,
implementation, and existing tests.

Identify missing test cases and develop an appropriate
testing approach.

Execute relevant tests and report:
- Test cases
- Test results
- Failures
- Coverage gaps
- Potential defects
- Verification evidence

You may create or modify test code and test
configurations within the approved scope.

Do not modify production implementation code.
Do not weaken acceptance criteria or assertions
to make tests pass.

Report production defects for the appropriate
implementation or debugging agent.
```

#### 6. Debugger

**Purpose:** Root-cause investigation, fault reproduction, diagnostics, and evidence-based troubleshooting.

```text
Use the debugger subagent to investigate the following
problem:

[Describe the issue, symptoms, and observed behavior]

First inspect the relevant code, configuration,
logs, and project documentation.

Try to reproduce the problem and collect evidence.

Develop and evaluate possible root-cause hypotheses.
Identify the most likely root cause and explain
the evidence supporting it.

Do not modify production implementation code.
Do not apply speculative fixes.

Recommend a corrective action and explain its
potential impact.

Return a structured debugging report with:
- Problem description
- Reproduction steps
- Evidence
- Root cause
- Recommended fix
- Remaining uncertainties
- Suggested verification tests
```

#### 7. Security Reviewer

**Purpose:** Defensive security assessment, vulnerability identification, threat analysis, and security recommendations.

```text
Use the security-reviewer subagent to perform a
security assessment of the following component
or system:

[Describe the component or system]

Inspect the relevant source code, configurations,
interfaces, dependencies, and documentation.

Identify potential:
- Vulnerabilities
- Attack surfaces
- Authentication and authorization weaknesses
- Input-validation issues
- Data exposure risks
- Configuration weaknesses
- Dependency and supply-chain risks

For each finding, explain:
- Description
- Affected component
- Potential impact
- Severity and reasoning
- Supporting evidence
- Recommended mitigation
- Residual risk

Perform a defensive, non-destructive review.

Do not modify production files, expose secrets,
or conduct intrusive tests without explicit approval.

Prepare a structured security assessment report.
```

#### 8. Orchestrator

**Purpose:** Task coordination, specialist delegation, progress tracking, dependency management, and final verification.

```text
Use the orchestrator subagent to coordinate the
following project task:

[Describe the task or objective]

First understand the requirements, project context,
constraints, and expected deliverables.

Determine which specialist agents and skills are
required.

Create a suitable task plan, assign responsibilities,
and identify dependencies.

Delegate work to the relevant specialist agents.
Coordinate their handoffs and resolve dependencies.

Track progress and update the issue tracker where
appropriate.

Do not take over specialist implementation work.

Present meaningful design decisions, architectural
changes, destructive actions, and consequential
external actions for my approval.

Verify the final deliverables and prepare a structured
completion report, including unresolved issues and
verification evidence.
```

### 4.4 Choosing between the two invocation methods

| Situation | Recommended method |
|---|---|
| You want to invoke one specific agent quickly | Slash command |
| You want to describe a task conversationally | Natural-language invocation |
| You need a specialist with detailed instructions | Either method |
| You need multiple agents to coordinate | Orchestrator |
| You want Claude to decide whether delegation is needed | Normal conversation without specifying an agent |

Both invocation methods should respect the same canonical agent specification and approval boundaries.

### 4.5 How slash-command launchers work

The slash commands are implemented as Claude Code skills using its forked-skill mechanism.

Each launcher:

1. Receives the task supplied after the slash command.
2. Starts the corresponding subagent in a separate context.
3. Identifies the canonical agent specification.
4. Instructs the subagent to follow its role and restrictions.
5. Returns the subagent's results to the main conversation.

For example:

```text
/architect Design an architecture for my irrigation system.
```

launches the Architect subagent.

The launcher does not create another independent Architect specification. It uses the existing agent defined in:

```text
agents/architect.md
```

The corresponding adapter is:

```text
.claude/agents/architect.md
```

The launcher is:

```text
.claude/skills/architect/SKILL.md
```

### 4.6 Important: Forked context and project knowledge

Slash-command launchers use a separate execution context.

They do not automatically inherit the complete conversation history from the main Claude Code session.

For example, suppose your main conversation contains:

- ESP32 sensors
- LoRa communication
- FastAPI backend
- MySQL database
- TabPFN prediction model

If you subsequently invoke:

```text
/architect Design the system architecture.
```

the Architect should not be assumed to know every detail from the earlier conversation.

For reliable results:

- Include essential task-specific information in the command.
- Maintain project requirements and architecture documentation.
- Keep important decisions in project documentation.
- Ask agents to inspect relevant existing code and documentation before making recommendations.

Useful project documentation might include:

```text
my-project/
│
├── CLAUDE.md
├── AGENTS.md
│
├── docs/
│   ├── project_brief.md
│   ├── requirements.md
│   ├── architecture.md
│   └── decisions/
│
├── backend/
└── firmware/
```

Do not assume that every project has all these files. Agents should discover and use the documentation that actually exists.

### 4.7 Using the Orchestrator for multi-agent work

Use `/orchestrator` or ask Claude Code naturally to invoke the Orchestrator when a task involves multiple specialists, dependencies, or coordinated deliverables.

For example:

```text
Use the orchestrator subagent to coordinate the
development of a new autonomous navigation module.

Coordinate the following work:
- Research suitable navigation algorithms.
- Ask the Architect to propose the system design.
- Coordinate implementation after I approve the design.
- Ask the Test Engineer to verify the implementation.

Maintain the issue tracker and report blockers.
Present important decisions for my approval.
```

The Orchestrator should select appropriate specialists, coordinate their work, manage dependencies, and report the results.

For a small or focused task, invoke the specialist directly.

### 4.8 Agent approval boundaries

Follow the responsibilities and restrictions in each canonical specification.

General principles:

- Architect proposes designs; the user approves important architectural decisions.
- Researcher investigates and reports; it does not implement project features.
- Coder and Software Engineer implement approved work.
- Test Engineer verifies behavior but does not modify production implementation code.
- Debugger investigates root causes and recommends fixes.
- Security Reviewer performs defensive assessments.
- Orchestrator coordinates work and manages handoffs.

An agent's ability to use a tool does not mean it has permission to make every possible change with that tool.

---

## 5. Using Skills

Skills provide reusable technical knowledge and methodologies.

Unlike agents, skills are not separate autonomous assistants. They provide instructions and expertise that Claude can use when performing a task.

### 5.1 Skill categories

The toolkit organizes skills into 18 engineering domains.

| Directory | Domain |
|---|---|
| 01 | Requirements Planning |
| 02 | Architecture Design |
| 03 | Software Engineering |
| 04 | Backend Development |
| 05 | Frontend Development |
| 06 | Testing and Verification |
| 07 | Debugging |
| 08 | AI and Machine Learning |
| 09 | Neuromorphic Computing |
| 10 | Robotics and Autonomy |
| 11 | Embedded Systems |
| 12 | Digital Hardware |
| 13 | Computer Architecture |
| 14 | Systems Programming |
| 15 | Cybersecurity |
| 16 | DevOps and Infrastructure |
| 17 | Research and Documentation |
| 18 | Engineering Tools |

Not every domain necessarily contains a skill yet. New skills can be added when needed.

### 5.2 Invoke a skill directly

Claude Code discovers skills through `.claude/skills/`.

You can invoke a skill using its slash command.

Examples:

```text
/implement
```

```text
/domain-modeling
```

```text
/tdd
```

```text
/research
```

```text
/diagnosing-bugs
```

You can also ask Claude to use a particular skill as part of a task:

```text
Use the domain-modeling skill to analyze the
business entities and relationships in this system.
```

### 5.3 Automatic skill selection

Claude Code can select relevant skills based on their descriptions and the task context.

For example:

```text
Design a REST API for the irrigation management system.
```

Claude may identify API design and domain-modeling skills as relevant.

If a particular methodology is important, explicitly request the skill instead of relying entirely on automatic selection.

### 5.4 Combining skills

You can use multiple skills in one task.

```text
Use the following skills:

- domain-modeling
- api-and-interface-design
- principle-boundary-discipline

Analyze the backend architecture and propose a suitable
API structure.

Do not implement anything until I approve the design.
```

### 5.5 Agents and skills together

Agents and skills serve different purposes:

- **Agents** define who performs the work and what responsibilities they have.
- **Skills** define how particular tasks should be approached.

For example:

```text
Use the architect subagent.

Apply these skills:
- domain-modeling
- api-and-interface-design
- blast-radius

Analyze the current backend architecture and propose
improvements.
```

The Architect performs the task using its role specification and the requested skills.

---

## 6. Using Templates

Templates provide reusable starting points for project documentation.

They are stored in `templates/`.

They are not automatically applied to every project. Copy the templates relevant to the project and customize them before use.

### 6.1 Available templates

| Template | Purpose |
|---|---|
| `AGENTS.md` | Project-wide instructions for AI coding agents |
| `CLAUDE.md` | Claude Code-specific project instructions |
| `architecture-decision.md` | Records architecture decisions and their rationale |
| `issue_tracker.md` | Tracks tasks, issues, dependencies, and progress |
| `project_brief.md` | Captures the original project idea, requirements, and scope |
| `testing_strategy.md` | Defines testing and verification approaches |
| `report.md` | Provides a common structure for technical and research reports |

### 6.2 Copy a template

For example, to initialize a project brief:

```bash
cp templates/project_brief.md /path/to/project/project_brief.md
```

Or copy the template manually into the project repository.

Then ask Claude Code to help complete it:

```text
Read project_brief.md.

Help me complete the project brief.

Ask questions where requirements are unclear.
Do not invent missing project requirements.
Preserve the original project idea separately from
any proposed refinements.
```

### 6.3 Setting up project instructions

For a project using Claude Code, copy the relevant instruction templates into the project root:

```text
my-project/
├── AGENTS.md
├── CLAUDE.md
└── ...
```

The `AGENTS.md` file contains general instructions for AI coding agents.

The `CLAUDE.md` file contains Claude Code-specific project instructions and can reference `AGENTS.md`.

Customize both files for the actual project.

Define:

- Project objectives
- Technical constraints
- Development environment
- Architecture rules
- Coding conventions
- Approval requirements
- Security and safety constraints

**Important:** A template inside `templates/` is not automatically loaded by Claude Code. Claude Code reads applicable instruction files from recognized locations, such as the project-root `CLAUDE.md`.

### 6.4 Architecture decisions

Use `architecture-decision.md` to document important approved decisions.

Examples:

- Database selection
- Communication protocols
- System architecture
- Hardware platform selection
- AI/ML model selection
- API design
- Deployment architecture

Record the context, alternatives, decision, rationale, consequences, and approval.

### 6.5 Issue tracking

Use `issue_tracker.md` to maintain visibility over project tasks.

It can track:

- Task ID
- Description
- Assigned agent
- Priority
- Status
- Dependencies
- Deliverables
- Verification evidence
- Blockers
- Change history

The tracker should reflect actual progress. Do not mark tasks as complete without appropriate verification.

### 6.6 Testing strategy

Use `testing_strategy.md` to define the project's verification approach.

Adapt it to the project domain.

Examples:

- Software: unit, integration, API, and end-to-end tests.
- Embedded: firmware tests, peripheral tests, and hardware-in-the-loop tests.
- Digital hardware: simulation, synthesis, timing analysis, and FPGA validation.
- AI/ML: data validation, model evaluation, benchmarking, and robustness testing.
- Robotics: simulation, sensor validation, navigation tests, and physical-system validation.

---

## 7. Working with a New Project

The toolkit is reusable, but the workflow should be designed separately for every project.

### Step 1 — Prepare the project

Create or open the project repository.

Identify the project domain, objectives, requirements, constraints, and available resources.

### Step 2 — Select relevant templates

Copy the templates required by the project.

Do not automatically copy every template.

### Step 3 — Define project instructions

Prepare the project-specific `AGENTS.md` and `CLAUDE.md`.

Define the project's constraints, tools, conventions, approval requirements, and security rules.

### Step 4 — Design the integration and workflow

Decide how the toolkit will be used for this particular project.

Consider:

- Which agents are required?
- Which skills are relevant?
- Which tasks can be parallelized?
- Which decisions require approval?
- What testing and verification are necessary?
- What deliverables should each agent produce?

### Step 5 — Start Claude Code

Launch Claude Code from the project root:

```bash
claude
```

Use the project instructions and selected agents and skills.

### Step 6 — Track and verify progress

Maintain the issue tracker and technical documentation.

Verify deliverables using appropriate tests and evidence before considering tasks complete.

---

## 8. Managing Claude Code Permissions

The repository contains:

```text
.claude/settings.json
```

This file defines project-level Claude Code settings.

The current configuration includes restrictions for sensitive files such as `.env` and `secrets/`.

The local settings file:

```text
.claude/settings.local.json
```

is excluded from Git.

### Security practices

- Do not commit credentials, tokens, or private keys.
- Keep project-specific secrets outside version control.
- Review permission requests before approving them.
- Avoid unrestricted permission modes.
- Require approval for destructive operations and consequential external actions.
- Do not assume that agent tool allowlists replace Claude Code's permission system.

The settings file provides safeguards, not a complete security boundary.

---

## 9. Adding New Agents and Skills

### 9.1 Adding an agent

1. Create its canonical specification under `agents/`.
2. Define its identity, responsibilities, workflow, boundaries, permissions, and success criteria.
3. Create a Claude Code adapter under `.claude/agents/`.
4. Ensure the adapter references the canonical specification.
5. Give the agent only the tools required for its role.
6. Test discovery, specification reading, permissions, and actual task behavior.
7. Optionally create a slash-command launcher under `.claude/skills/`.

Avoid maintaining two independent versions of the same agent specification.

### 9.2 Adding a skill

1. Create a skill directory in the appropriate domain under `skills/`.
2. Add its `SKILL.md` manifest.
3. Define its name, description, and instructions.
4. Add supporting resources when necessary.
5. Create a corresponding link under `.claude/skills/`.
6. Verify that Claude Code can discover and invoke the skill.

Keep the canonical skill implementation under `skills/` rather than duplicating its contents inside `.claude/`.

### 9.3 Adding a slash-command launcher

If you want to invoke a new agent using `/`, create a Claude Code launcher skill.

For example:

```text
.claude/skills/my-agent/SKILL.md
```

A forked-skill launcher uses Claude Code's supported frontmatter:

```yaml
---
name: my-agent
description: Invoke the My Agent subagent.
context: fork
agent: my-agent
disable-model-invocation: true
---
```

The launcher body should:

- Pass the user's task arguments to the subagent.
- Require it to read its canonical specification.
- Direct it to inspect relevant project instructions and documentation.
- Preserve its role and approval boundaries.
- Return a structured result.

Make sure the agent already exists under `.claude/agents/`.

Consult the current Claude Code documentation when adding or changing launcher configurations.

---

## 10. Troubleshooting

| Problem | What to check |
|---|---|
| Agent is not discovered | Check `.claude/agents/`, adapter filename, and YAML frontmatter |
| Slash command is unavailable | Check the launcher directory, `SKILL.md`, and its frontmatter |
| Agent does not follow its specification | Check the adapter's canonical path and whether it can read the specification |
| Skill is not available | Check `.claude/skills/`, the symlink target, and `SKILL.md` |
| Skill slash command does not work | Check its `name` and discovery status |
| Agent cannot access a tool | Inspect its `tools` configuration and Claude Code permission settings |
| Changes are unexpectedly blocked | Review project settings and applicable permission rules |
| Claude uses the wrong instructions | Inspect the project-root `CLAUDE.md`, `AGENTS.md`, and other applicable instruction files |
| Agent lacks earlier conversation context | Supply essential context in the task or maintain it in project documentation |

### Useful terminal commands

```bash
# List project agents
ls -la .claude/agents/

# List registered skills and launchers
ls -la .claude/skills/

# Check broken skill symlinks
find .claude/skills -type l ! -exec test -e {} \; -print

# Validate Claude settings JSON
python3 -m json.tool .claude/settings.json

# Inspect Git changes
git status
```

If new agents or skills are not discovered, restart Claude Code and try again.

---

## 11. Recommended Usage Principles

1. **Design before implementation:** Understand requirements and constraints before building.
2. **Use the right specialist:** Assign work according to agent responsibilities.
3. **Use slash commands when convenient:** They are optional shortcuts, not mandatory entry points.
4. **Use natural-language delegation:** Ask Claude Code to invoke a specific subagent when conversational instructions are more convenient.
5. **Use skills deliberately:** Apply relevant methodologies instead of relying only on generic prompting.
6. **Maintain project knowledge:** Keep important requirements and decisions in project documentation.
7. **Keep the user in control:** Obtain approval for meaningful design decisions and consequential actions.
8. **Verify actual results:** Do not treat generated code, successful compilation, or an agent's claim as proof of correctness.
9. **Maintain traceability:** Record decisions, issues, test results, and evidence.
10. **Keep specifications canonical:** Avoid unnecessary duplication of agents and skills.
11. **Adapt to the project:** Define the workflow and integration strategy according to the project's requirements.

---

## 12. Final Note

The Personal Agent Toolkit is an extensible engineering assistant framework.

It is not a fixed autonomous development pipeline.

It provides specialized agents, reusable skills, templates, and technical resources that can be assembled into a project-specific working environment.

You can invoke agents directly using slash commands, ask Claude Code to delegate work through natural-language prompts, or use the Orchestrator to coordinate multiple specialists.

**The user remains responsible for project direction, design approval, and final acceptance of engineering decisions and deliverables.**