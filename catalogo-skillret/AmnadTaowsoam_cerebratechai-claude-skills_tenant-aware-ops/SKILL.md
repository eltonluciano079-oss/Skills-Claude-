---
id: SKL-tenant-TENANTAWAREOPS
name: Tenant Aware Ops
description: "\u0E27\u0E34\u0E18\u0E35\u0E01\u0E32\u0E23\u0E17\u0E33 operations (debugging,\
  \ monitoring, maintenance) \u0E43\u0E19 multi-tenant environment \u0E42\u0E14\u0E22\
  \u0E44\u0E21\u0E48\u0E01\u0E23\u0E30\u0E17\u0E1A tenants \u0E2D\u0E37\u0E48\u0E19\
  \ \u0E41\u0E25\u0E30\u0E21\u0E35 visibility per tenant. This skill enables tenant\
  \ isolation, per-tenant debugging, f"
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

# Tenant Aware Ops

## Skill Profile
*(Select at least one profile to enable specific modules)*
- [ ] **DevOps**
- [x] **Backend**
- [ ] **Frontend**
- [ ] **AI-RAG**
- [ ] **Security Critical**

## Overview
วิธีการทำ operations (debugging, monitoring, maintenance) ใน multi-tenant environment โดยไม่กระทบ tenants อื่น และมี visibility per tenant. This skill enables tenant isolation, per-tenant debugging, fairness controls, and compliance-aware access.

## Why This Matters
- **Isolation**: แก้ปัญหา tenant หนึ่งไม่กระทบอื่น
- **Visibility**: Debug per tenant ได้
- **Fairness**: ป้องกัน noisy neighbor
- **Compliance**: Data access per tenant

---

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
  - Tenant ID in request context
  - Tenant configuration (quotas, tier, plan)
  - Authorization rules for tenant access
  - Maintenance/migration scripts with tenant scoping
* **Entry Conditions**:
  - Multi-tenant architecture is implemented
  - Tenant context propagation is set up
  - Authorization system enforces tenant access
* **Outputs**:
  - Tenant-scoped logs, metrics, and traces
  - Per-tenant maintenance results
  - Fairness enforcement metrics
  - Compliance audit logs
* **Artifacts Required (Deliverables)**:
  - Tenant context middleware
  - Per-tenant monitoring dashboards
  - Tenant-scoped operation scripts
  - Authorization policies for support tools
* **Acceptance Evidence**:
  - Logs can be filtered by tenantId
  - Metrics don't cause cardinality explosion
  - Operations can be scoped to specific tenants
  - Support tools enforce authorization
* **Success Criteria**:
  - Zero cross-tenant data leakage
  - Per-tenant debugging time < 5 minutes
  - Noisy neighbor incidents < 1 per month
  - Compliance audit passes

## Skill Composition
* **Depends on**: [observability-packaging](../69-platform-engineering-lite/observability-packaging/SKILL.md), [config-distribution](../69-platform-engineering-lite/config-distribution/SKILL.md)
* **Compatible with**: [deployment-patterns](../69-platform-engineering-lite/deployment-patterns/SKILL.md), [env-matrix-dev-stg-prod](../69-platform-engineering-lite/env-matrix-dev-stg-prod/SKILL.md)
* **Conflicts with**: Global operations that affect all tenants, tenant-blind jobs
* **Related Skills**: [multi-tenancy-saas](../62-scale-operations/multi-tenancy-saas/SKILL.md)

---

## Quick Start / Implementation Example

1. Review requirements and constraints
2. Set up development environment
3. Implement core functionality following patterns
4. Write tests for critical paths
5. Run tests and fix issues
6. Document any deviations or decisions

```python
# Example implementation following best practices
def example_function():
    # Your implementation here
    pass
```


## Assumptions / Constraints / Non-goals

* **Assumptions**:
  - Development environment is properly configured
  - Required dependencies are available
  - Team has basic understanding of domain
* **Constraints**:
  - Must follow existing codebase conventions
  - Time and resource limitations
  - Compatibility requirements
* **Non-goals**:
  - This skill does not cover edge cases outside scope
  - Not a replacement for formal training


## Compatibility & Prerequisites

* **Supported Versions**:
  - Python 3.8+
  - Node.js 16+
  - Modern browsers (Chrome, Firefox, Safari, Edge)
* **Required AI Tools**:
  - Code editor (VS Code recommended)
  - Testing framework appropriate for language
  - Version control (Git)
* **Dependencies**:
  - Language-specific package manager
  - Build tools
  - Testing libraries
* **Environment Setup**:
  - `.env.example` keys: `API_KEY`, `DATABASE_URL` (no values)


## Test Scenario Matrix (QA Strategy)

| Type | Focus Area | Required Scenarios / Mocks |
| :--- | :--- | :--- |
| **Unit** | Core Logic | Must cover primary logic and at least 3 edge/error cases. Target minimum 80% coverage |
| **Integration** | DB / API | All external API calls or database connections must be mocked during unit tests |
| **E2E** | User Journey | Critical user flows to test |
| **Performance** | Latency / Load | Benchmark requirements |
| **Security** | Vuln / Auth | SAST/DAST or dependency audit |
| **Frontend** | UX / A11y | Accessibility checklist (WCAG), Performance Budget (Lighthouse score) |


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


## Agent Directives & Error Recovery
*(ข้อกำหนดสำหรับ AI Agent ในการคิดและแก้ปัญหาเมื่อเกิดข้อผิดพลาด)*

- **Thinking Process**: Analyze root cause before fixing. Do not brute-force.
- **Fallback Strategy**: Stop after 3 failed test attempts. Output root cause and ask for human intervention/clarification.
- **Self-Review**: Check against Guardrails & Anti-patterns before finalizing.
- **Output Constraints**: Output ONLY the modified code block. Do not explain unless asked.


## Definition of Done (DoD) Checklist

- [ ] Tests passed + coverage met
- [ ] Lint/Typecheck passed
- [ ] Logging/Metrics/Trace implemented
- [ ] Security checks passed
- [ ] Documentation/Changelog updated
- [ ] Accessibility/Performance requirements met (if frontend)


## Anti-patterns / Pitfalls

* ⛔ **Don't**: Log PII, catch-all exception, N+1 queries
* ⚠️ **Watch out for**: Common symptoms and quick fixes
* 💡 **Instead**: Use proper error handling, pagination, and logging


## Reference Links & Examples

* Internal documentation and examples
* Official documentation and best practices
* Community resources and discussions


## Versioning & Changelog

* **Version**: 1.0.0
* **Changelog**:
  - 2026-02-22: Initial version with complete template structure

