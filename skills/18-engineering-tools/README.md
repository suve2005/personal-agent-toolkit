# 18 Engineering Tools

| Skill | Description | Source | Usage / dependencies |
|---|---|---|---|
| [`wizard`](./wizard/) | Generates an interactive bash wizard for human-only provisioning and migration steps. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/wizard) | Includes `template.sh`; downstream templates/scripts are not executed by this integration. |
| [`correct`](./correct/) | Converts recurring agent mistakes into structural safeguards such as types, lint, tests, or CI checks. | [Pstack](https://github.com/cursor/plugins/tree/main/pstack/skills/correct) | Mines recurring corrections and proposes repository-level prevention. |
| [`context-engineering`](./context-engineering/) | Structures project context, rules, handoffs, and MCP usage for coding agents. | [Addy Osmani Agent Skills](https://github.com/addyosmani/agent-skills/tree/main/skills/context-engineering) | Retained as upstream; examples mention multiple agent hosts and do not configure Copilot. |

Matt Pocock skills retain their upstream MIT licence and attribution; see [`LICENSE-MATT-POCOCK.txt`](../LICENSE-MATT-POCOCK.txt). Pstack and Addy skills retain their upstream MIT licences and attribution; see [`LICENSE-PSTACK.txt`](../LICENSE-PSTACK.txt) and [`LICENSE-ADDY-OSMANI.txt`](../LICENSE-ADDY-OSMANI.txt).
