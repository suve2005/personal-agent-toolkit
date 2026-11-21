# 17 Research and Documentation

| Skill | Description | Source | Usage / dependencies |
|---|---|---|---|
| [`writing-for-agents`](./writing-for-agents/) | Guides writing and editing documents for agent consumption, including skills and agent instruction files. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/writing-for-agents) | Includes `SKILL-MECHANICS.md` and applies to `SKILL.md`, `AGENTS.md`, and `CLAUDE.md` authoring. |
| [`teach`](./teach/) | Explains a codebase or change by combining how it works with why it was designed that way. | [Pstack](https://github.com/cursor/plugins/tree/main/pstack/skills/teach) | Depends on Pstack `how`, `why`, and `unslop`; the first two are in `02-architecture-design`. |
| [`technical-writing`](./technical-writing/) | Applies a layered technical-writing standard to docs, RFCs, READMEs, PR descriptions, and commits. | [Pstack](https://github.com/cursor/plugins/tree/main/pstack/skills/technical-writing) | Uses the Pstack `unslop` dependency in this category. |
| [`unslop`](./unslop/) | Removes AI-writing tells and supports Pstack writing workflows. | [Pstack](https://github.com/cursor/plugins/tree/main/pstack/skills/unslop) | Supporting dependency for `teach` and `technical-writing`. |
| [`documentation-and-adrs`](./documentation-and-adrs/) | Records decisions, documents APIs, and checks whether documentation has drifted from code. | [Addy Osmani Agent Skills](https://github.com/addyosmani/agent-skills/tree/main/skills/documentation-and-adrs) | Follow the repository's existing ADR and documentation conventions. |

Matt Pocock skills retain their upstream MIT licence and attribution; see [`LICENSE-MATT-POCOCK.txt`](../LICENSE-MATT-POCOCK.txt). Pstack and Addy skills retain their upstream MIT licences and attribution; see [`LICENSE-PSTACK.txt`](../LICENSE-PSTACK.txt) and [`LICENSE-ADDY-OSMANI.txt`](../LICENSE-ADDY-OSMANI.txt).
