# Project Agent Instructions

Use this file for shared instructions that apply to AI agents working in this project. Replace placeholders with project-approved information; do not assume project-specific values.

## 1. Project Overview

- **Project name:** [PROJECT_NAME]
- **Purpose:** [PROJECT_PURPOSE]
- **Problem being solved:** [PROBLEM_STATEMENT]
- **Objectives:** [PROJECT_OBJECTIVES]

## 2. Project Structure

| Directory or file | Responsibility |
|---|---|
| [PATH] | [PURPOSE] |

List the main directories, important files and their responsibilities.

## 3. Technology Stack

- **Languages:** [LANGUAGES]
- **Frameworks and libraries:** [FRAMEWORKS_AND_LIBRARIES]
- **Hardware platforms:** [HARDWARE_PLATFORMS_OR_NOT_APPLICABLE]
- **Development tools:** [DEVELOPMENT_TOOLS]
- **Infrastructure:** [INFRASTRUCTURE_OR_NOT_APPLICABLE]

## 4. Development Environment

- **Prerequisites:** [PREREQUISITES]
- **Installation:** [INSTALLATION_INSTRUCTIONS]
- **Environment configuration:** [ENVIRONMENT_CONFIGURATION]
- **Build command:** `[BUILD_COMMAND]`
- **Execution command:** `[EXECUTION_COMMAND]`

Do not include secrets or credentials. Describe how to obtain and configure them securely.

## 5. Architecture and Design Rules

- **Approved architecture:** [ARCHITECTURE_SUMMARY_OR_ADR_REFERENCE]
- **Module or subsystem boundaries:** [BOUNDARIES]
- **Interface conventions:** [INTERFACE_CONVENTIONS]
- **Design constraints:** [DESIGN_CONSTRAINTS]
- **Architecture Decision Records:** [ADR_DIRECTORY_OR_PATH]

Treat proposed decisions as unapproved until the required human approval is recorded.

## 6. Development Standards

- **Coding conventions:** [CODING_CONVENTIONS]
- **Naming conventions:** [NAMING_CONVENTIONS]
- **Error handling:** [ERROR_HANDLING_REQUIREMENTS]
- **Documentation:** [DOCUMENTATION_REQUIREMENTS]
- **Dependency management:** [DEPENDENCY_POLICY]

## 7. Agent Responsibilities

Use the configured specifications for each agent; this summary does not replace them:

- **Orchestrator:** coordinates tasks, dependencies, reviews and handovers.
- **Architect:** analyzes requirements and proposes architecture for review.
- **Researcher:** investigates technical and academic questions and reports evidence.
- **Coder:** implements assigned, approved work, including cross-domain implementation.
- **Software Engineer:** handles software-domain engineering and implementation when assigned.
- **Test Engineer:** plans and performs verification, maintains test assets and reports defects.
- **Debugger:** diagnoses failures and recommends evidence-based corrective actions.
- **Security Reviewer:** assesses security risks and recommends mitigations.

Agents must follow their individual specifications in the toolkit or the project's configured agent definitions.

## 8. Workflow

Follow the project workflow as applicable:

1. Establish requirements and acceptance criteria.
2. Conduct research when evidence or feasibility analysis is needed.
3. Propose, review and approve architecture and consequential design decisions.
4. Implement approved work.
5. Test and verify against approved requirements.
6. Diagnose and resolve reported defects through the responsible agents.
7. Conduct security review when required.
8. Update documentation and report results.

## 9. Human Approval Rules

Obtain the required human approval before changing:

- Approved requirements or acceptance criteria.
- System architecture, module boundaries or public interfaces.
- Dependencies with significant consequences.
- Database schemas, data models or hardware designs.
- Security-, safety- or privacy-sensitive behavior.
- Important files or data through destructive operations.
- Production deployments or consequential external systems.

Follow any stricter approval requirements in the agent specifications.

## 10. Testing and Verification

- **How to run tests:** [TEST_COMMANDS]
- **Required verification:** [REQUIRED_CHECKS]
- **Testing strategy:** [TESTING_STRATEGY_PATH]
- **Evidence to retain:** [LOGS_REPORTS_MEASUREMENTS_OR_OTHER_EVIDENCE]

Distinguish plans from executed tests, and record actual results. Do not claim verification without evidence.

## 11. Security and Privacy

- Store secrets using [APPROVED_SECRET_MANAGEMENT_METHOD].
- Protect project and user data according to [DATA_PROTECTION_REQUIREMENTS].
- Follow [SECURE_CODING_REQUIREMENTS].
- Conduct security testing only within [AUTHORIZED_SECURITY_TEST_SCOPE].

Do not include credentials, private keys or sensitive data in source control or reports.

## 12. Git and Collaboration

- **Branching convention:** [BRANCHING_CONVENTION]
- **Commit convention:** [COMMIT_CONVENTION]
- **Pull-request expectations:** [PULL_REQUEST_EXPECTATIONS]
- **Conflict resolution:** [CONFLICT_RESOLUTION_PROCESS]

Coordinate concurrent changes to shared files and disclose assumptions, validation and known limitations.

## 13. Documentation and Reporting

- **General documentation:** [DOCUMENTATION_PATH]
- **ADR location:** [ADR_DIRECTORY]
- **Issue tracker:** [ISSUE_TRACKER_PATH]
- **Reports:** [REPORTS_DIRECTORY]

Keep requirements, decisions, task status, test plans and actual results in their respective documents rather than duplicating them.

## 14. Important Project Constraints

- **Budget:** [BUDGET_OR_NOT_SPECIFIED]
- **Hardware limitations:** [HARDWARE_LIMITATIONS_OR_NOT_APPLICABLE]
- **Performance requirements:** [PERFORMANCE_REQUIREMENTS]
- **Safety constraints:** [SAFETY_CONSTRAINTS]
- **Other restrictions:** [OTHER_PROJECT_CONSTRAINTS]
