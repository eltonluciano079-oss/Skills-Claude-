---
id: SKL-data-DATARETENTIONARCHIVING
name: Data Retention Archiving
description: Data is an asset, but after a certain point, it becomes a liability.
  **Retention** defines how long you keep data available in primary systems. **Archiving**
  is the process of moving infrequently acce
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

# Data Retention Archiving

## Skill Profile
*(Select at least one profile to enable specific modules)*
- [ ] **DevOps**
- [x] **Backend**
- [ ] **Frontend**
- [ ] **AI-RAG**
- [ ] **Security Critical**

## Overview
Data is an asset, but after a certain point, it becomes a liability. **Retention** defines how long you keep data available in primary systems. **Archiving** is the process of moving infrequently accessed data to secondary, low-cost storage.

**Core Principle**: "Delete data you don't need; archive data you might need; protect data you must keep."

This skill provides comprehensive guidance on implementing data retention and archiving strategies to balance storage costs, system performance, and legal compliance.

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
- Data inventory is available and accurate
- Legal requirements are well-defined
- Team has access to storage tiering features
- Retrieval time requirements are understood

## Compatibility
- Works with AWS S3, GCP Cloud Storage, Azure Blob Storage
- Compatible with SQL and NoSQL databases
- Framework-agnostic approach
- Adaptable to different compliance requirements

## Test Scenario Matrix
| Scenario | Test Case | Expected Outcome |
|----------|-----------|------------------|
| TTL expiration | Data expires after TTL | Data automatically deleted |
| Partition drop | Drop old partition | Partition removed efficiently |
| Archive transition | Data moves to cold storage | Data transitioned at scheduled time |
| Legal hold | Suspend deletion for specific data | Deletion paused for specified records |
| Retrieval request | Restore archived data | Data restored within SLA |
| Compliance audit | Verify retention compliance | All requirements met |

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
1. **Automate everything** - Never rely on manual processes
2. **Compliance first** - Legal requirements override cost optimization
3. **Document all deletions** - Keep audit trail
4. **Test retrieval** - Verify archived data can be restored
5. **Review regularly** - Update policies as requirements change

## Definition of Done
Data retention implementation is complete when:

- [ ] Data inventory complete and documented
- [ ] Retention policies defined for all data types
- [ ] Lifecycle policies configured for all storage
- [ ] Automated jobs scheduled and tested
- [ ] Legal hold procedure documented and tested
- [ ] Deletion logs maintained and auditable
- [ ] Retrieval procedures tested
- [ ] Cost savings calculated and tracked
- [ ] Compliance requirements verified
- [ ] Team trained on procedures

## Anti-patterns
1. **Manual deletion** - Always automate retention
2. **Ignoring compliance** - Legal requirements are mandatory
3. **No legal hold** - Must be able to suspend deletion
4. **Over-retention** - Keeping data too long increases risk
5. **No retrieval testing** - Don't wait until you need it

## Reference Links
#

## Versioning
This skill follows semantic versioning (MAJOR.MINOR.PATCH):
- **MAJOR**: Breaking changes to procedures or standards
- **MINOR**: New retention methods or significant enhancements
- **PATCH**: Bug fixes or documentation updates
