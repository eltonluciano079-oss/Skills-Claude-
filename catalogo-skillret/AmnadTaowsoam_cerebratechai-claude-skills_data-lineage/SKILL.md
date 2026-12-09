---
id: SKL-data-DATALINEAGE
name: Data Lineage
description: "Data Lineage is the process of tracking what happens to data as it flows\
  \ through various stages\u2014from its original source, through transformations\
  \ (ETL), to its final destination (dashboards, ML models"
version: 1.0.0
status: active
owner: '@cerebra-team'
last_updated: '2026-02-22'
category: Backend
tags:
- api
- backend
- server
- database
stack:
- Python
- Node.js
- REST API
- GraphQL
difficulty: Intermediate
---

# Data Lineage

## Skill Profile
*(Select at least one profile to enable specific modules)*
- [ ] **DevOps**
- [x] **Backend**
- [ ] **Frontend**
- [ ] **AI-RAG**
- [ ] **Security Critical**

## Overview
Data Lineage is the process of tracking what happens to data as it flows through various stages—from its original source, through transformations (ETL), to its final destination (dashboards, ML models, or external APIs). Lineage provides the "genealogy" of a dataset.

**Core Principle**: "To trust the data, you must know where it came from and how it changed."

This skill provides comprehensive guidance on implementing and using data lineage for root cause analysis, impact analysis, compliance tracking, and data discovery.

## Why This Matters
- **<Benefit>**: <short explanation>
- **<Benefit>**: <short explanation>
- **<Benefit>**: <short explanation>

## Core Concepts & Rules

### 1. Core Principles
- Follow established patterns and conventions
- Maintain consistency across codebase
- Document decisions and trade-offs

### 2. Implementation Guidelines
- Start with the simplest viable solution
- Iterate based on feedback and requirements
- Test thoroughly before deployment


## Inputs / Outputs / Contracts
* **Inputs**:
  - <e.g., env vars, request payload, file paths, schema>
* **Entry Conditions**:
  - <Pre-requisites: e.g., Repo initialized, DB running, specific branch checked out>
* **Outputs**:
  - <e.g., artifacts (PR diff, docs, tests, dashboard JSON)>
* **Artifacts Required (Deliverables)**:
  - <e.g., Code Diff, Unit Tests, Migration Script, API Docs>
* **Acceptance Evidence**:
  - <e.g., Test Report (screenshot/log), Benchmark Result, Security Scan Report>
* **Success Criteria**:
  - <e.g., p95 < 300ms, coverage ≥ 80%>

## Skill Composition
* **Depends on**: None
* **Compatible with**: None
* **Conflicts with**: None
* **Related Skills**: None

## Quick Start
#

## Assumptions
- Orchestrator supports emitting lineage events (Airflow, dbt, Spark)
- Dataset identifiers are stable across environments
- Team has access to metadata store or lineage tool
- SQL queries follow standard patterns for parsing

## Compatibility
- Works with any SQL database
- Compatible with all major orchestrators
- Language-agnostic lineage standard
- Adaptable to different metadata stores

## Test Scenario Matrix
| Scenario | Test Case | Expected Outcome |
|----------|-----------|------------------|
| Table-level lineage | Track table-to-table flow | Complete graph of data movement |
| Column-level lineage | Track field transformations | Accurate column mapping |
| Impact analysis | Query column usages | List all downstream dependencies |
| Root cause analysis | Trace data error to source | Identify upstream issue |
| PII tracking | Tag PII and trace flow | Complete PII flow map |
| Cross-system lineage | Track across databases | End-to-end data flow |

## Technical Guardrails & Security Threat Model

### 1. Security & Privacy (Threat Model)
* **Top Threats**: Injection attacks, authentication bypass, data exposure
- [ ] **Data Handling**: Sanitize all user inputs to prevent Injection attacks. Never log raw PII
- [ ] **Secrets Management**: No hardcoded API keys. Use Env Vars/Secrets Manager
- [ ] **Authorization**: Validate user permissions before state changes

### 2. Performance & Resources
- [ ] **Execution Efficiency**: Consider time complexity for algorithms
- [ ] **Memory Management**: Use streams/pagination for large data
- [ ] **Resource Cleanup**: Close DB connections/file handlers in finally blocks

### 3. Architecture & Scalability
- [ ] **Design Pattern**: Follow SOLID principles, use Dependency Injection
- [ ] **Modularity**: Decouple logic from UI/Frameworks

### 4. Observability & Reliability
- [ ] **Logging Standards**: Structured JSON, include trace IDs `request_id`
- [ ] **Metrics**: Track `error_rate`, `latency`, `queue_depth`
- [ ] **Error Handling**: Standardized error codes, no bare except
- [ ] **Observability Artifacts**:
    - **Log Fields**: timestamp, level, message, request_id
    - **Metrics**: request_count, error_count, response_time
    - **Dashboards/Alerts**: High Error Rate > 5%


## Agent Directives
1. **Always capture lineage** - For all production data movement
2. **Validate completeness** - Check lineage covers all critical paths
3. **Use for impact analysis** - Before any schema change
4. **Track PII flow** - Always know where sensitive data goes
5. **Keep it automated** - Never rely on manual documentation

## Definition of Done
Data lineage implementation is complete when:

- [ ] Lineage captured automatically for all production jobs
- [ ] Dataset identifiers standardized and stable
- [ ] Lineage visualization available and accessible
- [ ] Impact analysis procedure documented and used
- [ ] PII tagging and tracking implemented
- [ ] Alerts configured for missing lineage
- [ ] Team trained on using lineage tools
- [ ] Regular validation of lineage completeness
- [ ] Documentation complete and up-to-date
- [ ] Integration with schema change process

## Anti-patterns
1. **Manual lineage documentation** - Quickly becomes outdated
2. **Incomplete coverage** - Missing critical data flows
3. **Ignoring cross-system boundaries** - Only tracking within one system
4. **Not using lineage for decisions** - Collecting but not acting on it
5. **Over-engineering** - Column-level lineage for everything

## Reference Links
#

## Versioning
This skill follows semantic versioning (MAJOR.MINOR.PATCH):
- **MAJOR**: Breaking changes to procedures or standards
- **MINOR**: New tools or significant enhancements
- **PATCH**: Bug fixes or documentation updates
