# CloudSec AI SOC

### Modular, Multi-Cloud, AI-Powered Security Operations Platform

![Status](https://img.shields.io/badge/Status-In%20Development-orange)
![Python](https://img.shields.io/badge/Python-3.12+-blue)
![Architecture](https://img.shields.io/badge/Architecture-Modular%20Monolith-purple)
![Cloud](https://img.shields.io/badge/Cloud-Azure%20%7C%20AWS%20%7C%20GCP-0078D4)

## Overview

CloudSec AI SOC is an open, modular cloud security platform under development
that aims to simplify security monitoring, threat investigation, risk assessment,
and incident response across multiple cloud environments.

The platform is designed to combine deterministic security detection,
AI-assisted investigation, and policy-controlled remediation within a
unified security operations workspace.

Its plugin-based architecture will allow cloud providers, security capabilities,
AI models, compliance frameworks, and external integrations to be extended
independently through standardized interfaces.

The project is intended for cloud security engineers, SOC analysts,
infrastructure teams, and organizations seeking greater visibility and
control over their cloud environments.

## Problem Statement

Modern organizations increasingly operate across multiple cloud providers,
each with its own identity management systems, security services, APIs,
logging formats, and configuration models. These differences introduce
operational complexity and make it difficult to maintain consistent security
visibility across environments.

Security analysts often need to manually collect evidence from multiple
sources, correlate security events, investigate configuration changes,
identify affected resources, and determine appropriate remediation actions.
This process can be time-consuming and requires expertise across several
cloud platforms.

AI-assisted investigation and security automation offer opportunities to
reduce repetitive work and improve incident response. However, granting AI
agents unrestricted access to cloud infrastructure introduces additional
security and operational risks.

CloudSec AI SOC aims to address these challenges through standardized
cloud security data models, evidence-driven AI investigations, deterministic
policy enforcement, human-approved remediation, and independent verification
of security changes.

## Project Status

**Current stage:** Engineering foundation and system design

The project is in its initial development phase. The architecture and
development roadmap have been defined, and implementation is beginning.

The capabilities described below represent the planned functionality of
the platform. Implementation progress will be documented throughout
development.

## Planned Capabilities

### Multi-Cloud Security

- Microsoft Azure, Amazon Web Services (AWS), and Google Cloud integration.
- Cloud resource discovery and inventory management.
- Unified cloud security data models.
- Cloud security posture assessment.
- Identity and access management analysis.
- Network and storage security assessment.
- Cloud audit log collection and normalization.

### AI-Assisted Investigation

- Intelligent security alert investigation.
- Dynamic investigation planning and tool selection.
- Security event correlation and timeline reconstruction.
- Evidence-backed security findings.
- Retrieval-Augmented Generation (RAG) using security knowledge sources.
- Risk assessment and remediation recommendations.
- Technical and executive incident reports.
- Support for interchangeable AI model providers.

### Detection and Incident Response

- Rule-based security detection.
- Suspicious activity identification.
- Cloud configuration change monitoring.
- Privilege escalation detection.
- Incident classification and prioritization.
- Human-approved remediation workflows.
- Post-remediation verification and recovery procedures.

### Plugin Management

- Graphical plugin management interface.
- Cloud provider onboarding and configuration.
- Dynamic configuration forms based on plugin schemas.
- Plugin enablement and disablement.
- Connection testing and health monitoring.
- Extensible plugin interfaces.
- Future support for an external plugin development SDK.

### Governance and Compliance

- Policy-as-Code enforcement.
- Role-based access control.
- Human-in-the-loop approval workflows.
- Security evidence collection.
- Comprehensive audit trails.
- Extensible compliance framework mappings.
- Compliance evidence and gap reporting.

### Simulation and Replay

- Synthetic cloud security environments.
- Reproducible security investigation scenarios.
- Recorded security event replay.
- Offline development and demonstration.
- AI investigation evaluation and benchmarking.

## System Architecture

CloudSec AI SOC follows a modular monolith architecture with
ports and adapters, dependency inversion, and plugin-based extensibility.

The core platform defines provider-independent interfaces and security
workflows. Individual adapters implement the functionality required to
interact with external cloud services, AI providers, and security tools.

```mermaid
flowchart TD
    UI[Web Dashboard] --> APP[Application Services]
    CLI[CLI] --> APP
    API[REST API] --> APP

    APP --> CORE[Core Platform]

    CORE --> PM[Plugin Manager]
    CORE --> SEC[Security Engine]
    CORE --> AI[AI Investigation Engine]
    CORE --> GOV[Governance Engine]

    PM --> CP[Cloud Providers]
    PM --> INT[External Integrations]
    PM --> CM[Compliance Modules]

    CP --> AZ[Azure]
    CP --> AWS[AWS]
    CP --> GCP[Google Cloud]
    CP --> MOCK[Simulation and Replay]

    SEC --> DET[Detection Engine]
    SEC --> RISK[Risk Engine]

    AI --> LLM[AI Model Providers]
    AI --> RAG[Security Knowledge Base]

    GOV --> POLICY[Policy Enforcement]
    GOV --> APPROVAL[Human Approval]
    APPROVAL --> EXEC[Restricted Remediation]
    EXEC --> VERIFY[Independent Verification]
```

## Security Investigation Workflow

```mermaid
flowchart TD
    A[Security Event] --> B[Evidence Collection]
    B --> C[Detection and Correlation]
    C --> D[AI-Assisted Investigation]
    D --> E[Risk Assessment]
    E --> F[Evidence-Backed Finding]
    F --> G[Remediation Proposal]
    G --> H[Policy Validation]
    H --> I{Human Approval}
    I -->|Rejected| J[Record Decision]
    I -->|Approved| K[Validate Preconditions]
    K --> L[Execute Approved Change]
    L --> M[Verify Remediation]
    M --> N{Successful}
    N -->|Yes| O[Close Incident]
    N -->|No| P[Recovery Review]
    O --> Q[Audit and Reporting]
    P --> Q
    J --> Q
```

## Design Principles

The platform is being developed according to the following principles.

- **Modularity** — Components should be independently maintainable and
  extensible through clearly defined contracts.
- **Cloud independence** — Core security workflows should remain
  independent of provider-specific SDKs.
- **Least privilege** — Every component should operate with the minimum
  permissions required for its responsibilities.
- **Evidence-driven investigation** — Security conclusions should be
  traceable to collected evidence.
- **Human oversight** — Infrastructure changes require explicit
  authorization through controlled approval workflows.
- **Model independence** — AI providers should be interchangeable
  through standardized interfaces.
- **API-first development** — Operational functionality should be
  accessible through authenticated application interfaces.
- **Security by design** — Security controls should be incorporated
  throughout the software development lifecycle.
- **Reproducibility** — Security scenarios and evaluation results should
  be repeatable.
- **Extensibility** — New capabilities should require minimal changes
  to existing core functionality.

## Planned Plugin Ecosystem

| Plugin Category | Planned Integrations |
|---|---|
| Cloud Providers | Azure, AWS, Google Cloud |
| Security | CSPM, IAM, Network Security, Storage Security |
| AI Providers | OpenAI, Anthropic, Gemini, Ollama |
| Compliance | NIS2, ISO 27001, CIS, NIST CSF |
| SIEM | Microsoft Sentinel, Wazuh, Elastic |
| Notifications | Microsoft Teams, Slack, Email |
| Ticketing | Jira, ServiceNow |
| Infrastructure | Terraform, Ansible |
| Monitoring | Prometheus, Grafana |

Initial releases will support trusted, bundled plugins. External plugin
installation and distribution will be introduced progressively following
appropriate security and compatibility reviews.

## Planned Technology Stack

| Component | Technology |
|---|---|
| Programming Language | Python 3.12+ |
| Backend Framework | FastAPI |
| Data Validation | Pydantic |
| Frontend | Next.js, TypeScript |
| User Interface | Tailwind CSS, shadcn/ui |
| Database | PostgreSQL |
| ORM | SQLAlchemy |
| Database Migrations | Alembic |
| Vector Storage | pgvector |
| Azure Integration | Azure SDK for Python |
| AWS Integration | Boto3 |
| GCP Integration | Google Cloud Client Libraries |
| Policy Engine | Open Policy Agent, Rego |
| Infrastructure as Code | Terraform |
| Containerization | Docker, Docker Compose |
| Observability | OpenTelemetry, Prometheus, Grafana |
| Testing | pytest |
| Code Quality | Ruff, mypy |
| CI/CD | GitHub Actions |
| Security Scanning | Gitleaks, Trivy, Bandit, Checkov |

Technology choices may evolve as implementation progresses and
technical requirements become clearer.

## Operating Modes

The platform is designed to support three operating modes.

| Mode | Description |
|---|---|
| Simulation | Investigate synthetic cloud resources and security events without cloud credentials |
| Replay | Reconstruct investigations using previously recorded and sanitized telemetry |
| Live | Connect to authorized cloud environments and collect real security evidence |

## Security Model

Security is a fundamental requirement of the platform, particularly when
AI agents interact with cloud infrastructure.

The planned security model includes:

- Read-only investigation identities.
- Separation of investigation and remediation privileges.
- Restricted and validated AI tool access.
- Explicit resource and permission scopes.
- Protection against indirect prompt injection.
- Server-side authorization and policy enforcement.
- Approval binding to specific remediation plans.
- Configuration drift detection before execution.
- Independent post-remediation verification.
- Sensitive information redaction.
- Auditable investigation and remediation records.

AI-generated recommendations will be treated as proposals requiring
validation before any infrastructure modification can occur.

## Planned Security Scenarios

| ID | Scenario |
|---|---|
| S01 | Unrestricted SSH exposure |
| S02 | Publicly accessible cloud storage |
| S03 | Unauthorized privileged role assignment |
| S04 | Suspicious web application traffic |
| S05 | Disabled cloud security logging |
| S06 | Excessive service identity permissions |
| S07 | Suspicious outbound data transfer |
| S08 | Prompt injection through security telemetry |
| S09 | Correlated multi-event security incident |
| S10 | Remediation drift and failed verification |

## Development Roadmap

| Version | Milestone | Status |
|---|---|---|
| v0.1 | Platform foundation and plugin management | In progress |
| v0.2 | Simulation, replay and detection engine | Planned |
| v0.3 | Azure integration and investigation | Planned |
| v0.4 | AI-assisted investigation and RAG | Planned |
| v0.5 | Multi-cloud provider integration | Planned |
| v0.6 | Policy-controlled remediation | Planned |
| v0.7 | Compliance extensibility and verification | Planned |
| v1.0 | Portfolio release and evaluation | Planned |

## Related Projects

### Azure Cloud Security WAF Lab

The existing Azure infrastructure project will serve as the initial
real-world lab environment for validating resource discovery, security
telemetry collection, incident investigation, and controlled remediation.

The infrastructure lab and security operations platform will remain
independent repositories.

Repository: [azure-cloudsec-waf-lab](https://github.com/olanak/azure-cloudsec-waf-lab)

## Getting Started

Installation instructions, configuration examples, and deployment
procedures will be added as the first functional release becomes available.

## Documentation

The following documentation will be maintained throughout development.

- [Master Project Blueprint](docs/blueprint.md)
- System Architecture
- Architecture Decision Records
- Plugin Development Specification
- Unified Security Data Model
- Threat Model
- API Reference
- Security Investigation Playbooks
- Evaluation and Benchmarking Reports

## Author

**Olana Kenea Lemesa**

MSc Applied Cybersecurity — Erasmus Mundus CyberMACS

[GitHub](https://github.com/olanak)

## License

A project license has not yet been selected.