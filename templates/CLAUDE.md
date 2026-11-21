# Claude Code Project Instructions

@AGENTS.md

The shared project rules are defined in `AGENTS.md`. Where Claude Code supports the import syntax above, use it to include those rules. Otherwise, consult `AGENTS.md` directly. This file supplements shared instructions; it must not duplicate or contradict them.

## 1. Project Context

- **Project:** [PROJECT_NAME]
- **Relevant context:** [CLAUDE_SPECIFIC_PROJECT_CONTEXT]
- **Current development environment:** [DEVELOPMENT_ENVIRONMENT_OR_NOT_CLAUDE_CODE]

Use these instructions only when working with Claude Code. Do not assume Claude Code is the project's current environment.

## 2. Shared Instructions

Follow `AGENTS.md` for project-wide requirements, architecture, development standards, security, testing and approval rules. If a Claude-specific instruction appears to conflict with it, follow the approved shared rule and ask the human to resolve the conflict.

## 3. Claude Code Workflow

- **Additional workflow:** [CLAUDE_SPECIFIC_WORKFLOW]
- **Project commands:** [APPROVED_COMMANDS]
- **Required handover or reporting:** [REPORTING_REQUIREMENTS]

Use the shared project workflow unless a clearly approved Claude-specific step supplements it.

## 4. Agent and Skill Usage

- **Configured agent definitions:** [AGENT_DEFINITION_LOCATIONS]
- **Relevant skills:** [SKILL_NAMES_OR_PATHS]
- **Task-specific routing:** [ROUTING_GUIDANCE]

Use only configured agents and existing, relevant skills. Follow their definitions and do not invent agents or skills.

## 5. Tool and Permission Guidelines

- **Permitted tools:** [APPROVED_TOOLS]
- **Permission boundaries:** [TOOL_PERMISSION_BOUNDARIES]
- **Commands requiring confirmation:** [COMMANDS_REQUIRING_APPROVAL]

Do not use tools or permissions to bypass project or human approval requirements.

## 6. Human Approval Requirements

Apply the project approval rules in `AGENTS.md`. Claude-specific approval requirements, if any, are: [CLAUDE_SPECIFIC_APPROVAL_REQUIREMENTS].

## 7. Testing and Verification

- **Verification commands:** [VERIFICATION_COMMANDS]
- **Evidence requirements:** [VERIFICATION_EVIDENCE_REQUIREMENTS]

Report actual outcomes and limitations. Do not claim checks passed unless they were run.

## 8. Security Restrictions

- **Additional security requirements:** [CLAUDE_SPECIFIC_SECURITY_REQUIREMENTS]

Follow the project's security and privacy rules. Do not expose secrets or perform unauthorized security testing.

## 9. Project-Specific Claude Instructions

[OPTIONAL_CLAUDE_CODE_INSTRUCTIONS]

Keep this section limited to instructions specific to Claude Code that are not already covered by `AGENTS.md`.
