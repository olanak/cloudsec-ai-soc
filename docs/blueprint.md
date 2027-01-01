# CloudSec AI SOC
**Master Project Blueprint 1.1 · Olana Kenea Lemesa · 2 January 2027**

Build a cloud security platform that can explain a finding, show the evidence, propose a bounded change and verify the outcome after a human approves it. Start with a working simulator. Prove the same design with the existing Azure lab and selected AWS and Google Cloud fixtures.

**Product v1.0 scope.** Collect endpoint alerts through a generic, read-only SIEM interface. Wazuh is the first implementation. Native cloud collection and the offline demo must still work when no SIEM is connected. Microsoft Sentinel and Splunk are post-v1.0 options.

## 01 / Start here

**First session · 90 minutes.** Start at W01.1. Open [cloudsec-ai-soc](https://github.com/olanak/cloudsec-ai-soc), compare your local branch with main and protect any local work. The starting commit inspected for this plan was [7b3f437](https://github.com/olanak/cloudsec-ai-soc/commit/7b3f437081d1e6a475062aa66609056037a473ca). It contained an empty README and a minimal ignore file. This blueprint describes planned work. No implementation is assumed.

1. Spend 15 minutes checking the working tree, remote, Python, Docker Compose, Git and Node in WSL. Record missing prerequisites. Use an existing clone if you have one.
2. Spend 25 minutes writing the README's first user story, supported modes and scope limits. Put this Markdown blueprint under `docs/blueprint.md` on a feature branch.
3. Spend 30 minutes sketching the path from clicking Connect to seeing two simulated resources. Circle every place untrusted data enters. Write down what the core is allowed to import.
4. Spend 20 minutes opening the first milestone and drafting the first two issues. Bring the branch diff and diagram to review. No cloud account, paid API or production credentials are needed.

**Our priorities** are hands-on engineering skill, a demonstrable portfolio and future commercial options, in that order. We will measure progress by working examples you can explain. A future opportunity in Ethiopia or Europe can guide optional deployment choices. Sales, competitor analysis and billing stay outside this release.

### Accelerated schedule

The working assumption is 15 focused hours a week. Sixteen weeks gives 240 hours, including review and fixes. This is a stretch target for a scoped release. Budget four extra weeks if authentication, cloud access or learning takes longer. Reforecast after weeks 2 and 6 using hours actually spent per accepted task. At 10 hours per week the same 240 hours take 24 weeks.

| Target | What you can show | Cumulative hours |
|---|---|---:|
| Week 2 • v0.1 | Connect the simulator in the UI and inspect two resources | 30 |
| Week 4 • v0.2 | Replay events and explain three tested detections | 60 |
| Week 6 • v0.3 | Investigate Azure activity and correlate Wazuh endpoint evidence in replay | 90 |
| Week 8 • v0.4 | Produce an AI-assisted case report linked to evidence | 120 |
| Week 10 • v0.5 | Compare three providers using one control and one interface | 150 |
| Week 12 • v0.6 | Approve, execute and verify a simulated change | 180 |
| Week 14 • v0.7 | Demonstrate a compliance plugin and optional lab remediation | 210 |
| Week 16 • v1.0 | Release a reproducible demo with measured results | 240 |

**Fast path.** Start with one process, bundled plugins, deterministic fixtures and a small UI. Reuse the Azure lab. Keep one issue in progress. I can prepare test cases, review diffs and diagnose failures alongside you. You implement the core logic and explain the decisions. Extra automation accelerates feedback, but the schedule assumes no second full-time developer.

**If we slip by a week**, defer UI polish, extra model providers, live writes and additional cloud services in that order. Retain the three-provider fixture test, evidence traceability, safe approval flow, reproducible demo and truthful capability labels. If a cloud account is missing, keep moving with replay and track the live test as outstanding.

## 02 / Architecture and boundaries

A modular monolith keeps the first install simple. The Python core owns application rules. Ports describe the operations it needs. Adapters implement those operations using a cloud SDK, a fixture or a database. The core never imports a provider SDK. A separate restricted worker is required before any live write capability is enabled.

### Runtime flow

1. **Entry points** — Next.js dashboard, CLI and FastAPI routes call the same application services. Enforce authorization in the service, including when a request bypasses the GUI.
2. **Collection** — The registry resolves a configured provider. A read-only adapter collects resources, activity and findings. Keep a restricted raw record and a normalized view with provenance.
3. **Assessment** — Deterministic detectors evaluate supported controls. The risk engine records severity, evidence quality and uncertainty separately. The case service correlates by scope, resource, actor and time.
4. **Investigation** — The orchestrator selects approved read tools and retrieves versioned playbooks. A validator checks model output against stored evidence. The analyst sees a timeline, unanswered questions and proposed next steps.
5. **Response** — A typed plan passes policy checks. A human reviews the exact diff. A restricted executor rechecks scope and state, applies the permitted change once, and hands off to an independent reader for verification.
6. **Consumers** — Audit, reporting, compliance and notification modules consume versioned events. An unavailable optional module must not prevent case creation. Missing required policy or audit services block execution.

### Working stack and repository map

| Location | Responsibility and first choice |
|---|---|
| backend/src/cloudsec/core | Python 3.12, Pydantic contracts, ports, events, typed errors and registry |
| backend/src/cloudsec/providers | Mock, replay, Azure SDK, Boto3 and Google Cloud adapters. Import SDKs only here |
| backend/src/cloudsec/security | Rules, correlation, risk explanations and case workflows |
| backend/src/cloudsec/ai | Model adapter, structured outputs, read tools, orchestration, retrieval and limits |
| backend/src/cloudsec/governance | Authorization, approvals, policy decisions and audit records |
| backend/src/cloudsec/response | Plan validation, simulated executor and verification. Isolate real executor credentials |
| backend/src/cloudsec/compliance and integrations | Control mappings, evidence exports and optional outbound connectors |
| backend/src/cloudsec/api and cli | FastAPI routes and CLI clients. Share use cases and validation |
| backend/src/cloudsec/database | PostgreSQL, SQLAlchemy and Alembic. Add pgvector only if retrieval tests justify it |
| frontend | Next.js, TypeScript, Tailwind and accessible components for forms, cases and approvals |
| scenarios and evaluations | Sanitized fixtures, expected outcomes, scoring scripts and run manifests |
| policies and infrastructure | Policy tests, optional OPA/Rego and local Compose. Keep the Azure lab in its own repo |
| docs, backend/tests and .github/workflows | Architecture decisions, threat model, setup, unit and integration tests, CI |

Start with in-process calls and versioned events. Persist state changes and pending events together when external delivery matters. Make consumers idempotent. Introduce Redis or a queue only after measuring a need for background retries. Capture structured logs and trace IDs first. Add OpenTelemetry, Grafana or Prometheus when deeper diagnostics warrant it. Kubernetes, independent services and LangGraph require an explicit design decision.

### Five plugin families

| Family | First implementation | Extension path |
|---|---|---|
| Cloud provider | Mock, replay, Azure, AWS and GCP | Additional services, Kubernetes, on-premises environments |
| Security | Network exposure, storage and role changes | Vulnerability, secrets, IaC, forensic and cost analysis |
| Compliance | One illustrative evidence mapping | NIS2, DORA, GDPR, ISO 27001, CIS, NIST and custom controls |
| AI | Deterministic stub and one real model adapter | Local Ollama, hosted models and alternative providers |
| Integration | Local report export, generic SIEM interface and Wazuh | Microsoft Sentinel, Splunk, GitHub, Jira, ServiceNow, Teams or Slack |

**Option C in practice.** Ship trusted, bundled Python plugins first. Give them the same contract tests that a future SDK would publish. Later discover approved packages through entry points. Treat executable third-party plugins as privileged software. Require provenance checks, dependency review, isolation, constrained network access and a rollback path before offering installation. A manifest is metadata and cannot grant permissions.

## 03 / Plugin Center and data contracts

### The user journey

Open Plugin Center → filter by capability → inspect requested permissions → configure a named connection → test identity and scope → preview accessible resources → enable sync → inspect health and last successful collection. The UI should distinguish available, configured, connected, degraded and disabled. A disabled connection cancels future syncs and retains previous evidence under the retention policy.

| Action | User experience | Service rule |
|---|---|---|
| Configure | Generate labeled fields and validation from a trusted schema | Reject unknown fields and unsupported versions. Store secret references only |
| Test | Show tenant or account, regions and missing permissions | Read-only probe with timeout, no persistent changes |
| Enable | Preview scope, cadence and enabled capabilities | Require operator role. Enforce an explicit scope allowlist |
| Disable | Show affected schedules and dependencies | Stop new work and invalidate queued writes safely |
| Upgrade later | Compare permissions and dependencies, show rollback eligibility | Reapprove expanded access and check schema compatibility |

Illustrative manifest for our first implementation

```json
{
  "id": "provider.mock",
  "version": "1.0.0",
  "contract_major": 1,
  "family": "provider",
  "capabilities": ["inventory.read", "events.read"],
  "config_schema": {
    "type": "object",
    "required": ["scenario"],
    "additionalProperties": false,
    "properties": {
      "scenario": {"type": "string", "enum": ["baseline", "exposure"]}
    }
  }
}
```

**Contract.** Every plugin implements describe, validate_config and health. Provider read ports expose test_connection, list_resources, get_audit_logs and get_security_findings only where declared. Requests carry scope, time range and optional cursor. Responses return items, next cursor, collected time, completeness and warnings. Distinguish unsupported, forbidden, throttled, failed and successful empty responses. Write ports live behind a separate interface.

**First API surface.** Use GET /v1/plugins, POST /v1/connections/test, POST /v1/connections, POST /v1/syncs, GET /v1/resources and GET /v1/findings. Add POST /v1/cases, GET /v1/cases/{id}, POST /v1/plans/{id}/decisions and GET /v1/audit. Scope every lookup. Return a trace ID for failures. CLI commands should reuse these endpoints. Never expose a general command runner.

### SIEM integration contract for v1.0

A cloud firewall change shows what traffic a rule permits. An endpoint login alert supplies a separate observation about what happened on the host. An analyst needs both sources to evaluate the sequence. Keep each observation traceable and state what remains uncertain.

| Boundary | Required behavior |
|---|---|
| Generic read port | Declare `alerts.read`. Implement `test_connection()`, `health()` and `list_alerts(scope, start_utc, end_utc, cursor, limit)`. Return normalized alerts, a next cursor, completeness and warnings. |
| Wazuh adapter | Read a bounded set of alerts from a local Wazuh lab with a scoped, read-only identity. Support replay of sanitized Wazuh JSON through the same mapper. Keep provider field names and queries inside the adapter. |
| Plugin Center | Configure a named source, mode, verified endpoint and credential reference for live reads or a bundled fixture for replay. Test, enable, sync and disable it. Show last successful sync, freshness, errors and scope. |
| Evidence store | Preserve source, connection, native alert ID, rule ID, original severity, normalized severity, UTC time, host or agent ID, relevant IP and actor when available, and a restricted source reference. Missing fields remain unknown. |
| Reliability | Deduplicate by scoped connection and native alert identity. Persist a cursor only after its page is stored. Quarantine malformed records. Distinguish an empty result from unavailable, stale or partial data. |
| Authorization | Validate scope server-side and verify TLS for network reads. Treat alert text as untrusted. Redact sensitive fields before display, export or AI use. No SIEM write-back, active response or model access to credentials. |

**Release evidence.** Run the same contract tests against a fake SIEM and the Wazuh adapter. Show a successful read from an authorized Wazuh lab, preserve a sanitized sample and repeat the investigation offline. The reviewer must be able to reproduce the case without running Wazuh. A fixture-only build is a preview until the lab read is verified. Record cloud and endpoint modes separately.

**Later integrations.** Add Microsoft Sentinel when a workflow needs native incident context and Splunk when an existing deployment supplies a concrete search use case. Each adapter must pass the shared contract tests without changes to the investigation engine. Neither is required to ship v1.0.

### Canonical records

| Record | Minimum information |
|---|---|
| Connection | ID, provider, allowed scopes, mode, plugin version, credential reference and health |
| Resource | Provider, account or project, native ID, kind, region, observed time and provider-specific details |
| Event | Native event ID, event time in UTC, ingestion time, actor, action, result, target and source |
| Evidence | Immutable ID, source locator, capture time, sensitivity, redacted view and restricted original reference |
| Finding | Rule version, stable resource key, status, severity, confidence, rationale and evidence IDs |
| Case | Timeline, linked findings, hypotheses, missing data, tool trace and analyst verdict |
| Plan | Target, before state, exact diff, preconditions, impact, expiry, policy version and recovery procedure |
| Decision and run | Actor, plan version, decision, time, execution ID, result, verification evidence and audit trail |

Evaluate OCSF for event mapping and CloudEvents for event envelopes before freezing v1. Preserve provider-specific fields and original evidence. Never infer that a missing log proves a safe state. An open firewall rule describes permitted traffic. Confirm effective reachability separately. A configuration issue alone does not establish a breach.

### Cross-cloud mapping exercise

| Question | Azure | AWS | Google Cloud |
|---|---|---|---|
| What is the scope? | Tenant and subscription | Account and region | Organization and project |
| Who changed it? | Activity Log and role assignment | CloudTrail and IAM | Cloud Audit Logs and IAM |
| What permits traffic? | NSG rules | Security group rules | VPC firewall rules |
| What stores objects? | Blob Storage | S3 | Cloud Storage |

First shared rule asks whether an enabled ingress rule explicitly allows TCP 22 from any IPv4 or IPv6 source. Test ranges, wildcard protocols, disabled rules and missing fields. Keep provider-specific priorities, deny semantics, target selectors and routing context. Declare effective exposure unknown when that evidence is unavailable.


## 04 / Weekly build plan

Work in sequence. Each week ends with a demonstration and a short explanation. The fifth checkbox records acceptance.

### W01 · Foundation and first contract

**Learn** — Explain dependency inversion and the trust boundary between a plugin and the core.

- [ ] W01.1 Create the feature branch, first story, issue template and scope statement from the opening session.
- [ ] W01.2 Write ADR 001 for the modular monolith and sketch the data flow. Define analyst, approver, operator and executor permissions.
- [ ] W01.3 Set up Python, locked dependencies, FastAPI health route, pytest, Ruff, mypy and GitHub Actions. Ignore secrets and local state.
- [ ] W01.4 Define the manifest, resource key and mock provider protocol. Add tests for an invalid manifest and a successful two-resource fixture. Define the generic SIEM read port and a fake alert source for contract tests.
- [ ] W01.5 Acceptance — A clean checkout can run the health check and tests. An incompatible contract is rejected before loading.

**Interview** — Why can the provider depend on core types while the reverse creates a problem?

### W02 · Connect from the dashboard

**Learn** — Trace an action through TypeScript, FastAPI, service and storage layers.

- [ ] W02.1 Boot UI, API and PostgreSQL through Compose with a local-only profile. Create the first migration.
- [ ] W02.2 List bundled plugins and render the scenario selector from the manifest. Show form errors and loading states.
- [ ] W02.3 Implement test connection, save, sync and inventory views. Include a CLI inventory command using the same API.
- [ ] W02.4 Disable a connection and handle a failed test. Add a browser test for connect, refresh and disable. Expose SIEM source configuration and connection health using the fake adapter.
- [ ] W02.5 Acceptance — Baseline displays two resources after reload. A repeated sync creates no duplicates. Disable prevents the next sync.

**Interview** — Which validation would still run if someone bypassed the UI?

### W03 · Replay and Wazuh evidence

**Learn** — Distinguish event time from collection time and design idempotent ingestion.

- [ ] W03.1 Define a versioned scenario format containing scope, timestamps, redacted inputs and expected results kept outside the agent context.
- [ ] W03.2 Create baseline, unrestricted SSH and corrected fixtures. Normalize UTC timestamps and preserve source IDs.
- [ ] W03.3 Implement file replay, cursor handling and deduplication. Preserve original provenance across retries. Map sanitized Wazuh alerts into the shared evidence model.
- [ ] W03.4 Inject a duplicate, a late arrival, a forbidden page and a malformed event. Display partial collection visibly.
- [ ] W03.5 Acceptance — Replay twice produces the same event IDs. Missing pages show incomplete coverage and a malformed item is quarantined. The fake and Wazuh replay adapters pass the same contract tests.

**Interview** — When can the same native event ID occur in two accounts?

### W04 · Detection and risk

**Learn** — Explain the difference between a rule match, exposure and compromise.

- [ ] W04.1 Write network ingress, anonymous storage configuration and privileged role grant detectors with versioned rule IDs.
- [ ] W04.2 Add positive, negative and insufficient-evidence fixtures for every rule. Include a legitimate approved role grant.
- [ ] W04.3 Separate impact from confidence. Record a rationale using resource context and evidence completeness.
- [ ] W04.4 Build a findings list with filters and a detail panel that links to redacted evidence. Export one local report.
- [ ] W04.5 Acceptance — All nine minimum fixtures match expected statuses. Missing permissions cannot silently produce a clean scan.

**Interview** — How would you reduce false positives without hiding an actual grant?

### W05 · Azure read adapter

**Learn** — Understand workload identity, least privilege and Azure scope hierarchy.

- [ ] W05.1 Inspect the companion lab outputs and telemetry configuration. Document required read operations and the allowed subscription and resource group.
- [ ] W05.2 Use an Azure SDK credential adapter with a lab-only scope. Implement connection testing and dynamically discover tagged resources.
- [ ] W05.3 Collect inventory and Activity Log events with pagination, bounded retries and permission diagnostics.
- [ ] W05.4 Run the provider contract suite on mock responses. If authorized, compare a live sample against the portal and sanitize it for replay.
- [ ] W05.5 Acceptance — An out-of-scope resource is excluded. A denied read appears as unknown. Record exactly which checks used live credentials.

**Interview** — Why can a successful identity check coexist with incomplete telemetry?

### W06 · Azure WAF and Wazuh investigations

**Learn** — Use KQL and time correlation to reconstruct a defensible incident timeline.

- [ ] W06.1 Keep the Azure lab separate. Record its revision, enabled diagnostic destinations, budget cap, owner and cleanup steps before deployment.
- [ ] W06.2 Identify the actual tables and fields in the lab. Save a time-bounded query for WAF decisions and request identifiers. Connect a read-only Wazuh lab through the Plugin Center and save a sanitized alert sample.
- [ ] W06.3 Correlate a harmless lab test event with gateway access records and available application logs. Record confidence and gaps. In a separate case, correlate a cloud rule change with a Wazuh login alert using S11.
- [ ] W06.4 Display an ordered case timeline, source links and outcome. Tear down temporary lab resources and check for leftovers.
- [ ] W06.5 Acceptance — The report distinguishes a blocked request from application access. Tag the run live or replay and record teardown evidence if used. Show the Wazuh lab read and reproduce S11 offline with both sources linked.

**Interview** — What extra evidence would justify an assertion of application impact?

### W07 · Bounded AI investigation

**Learn** — Design read-only tools and validate model-generated statements.

- [ ] W07.1 Implement a deterministic stub, a provider-neutral model interface and one local or explicitly configured hosted adapter.
- [ ] W07.2 Expose only scoped inventory, event and finding lookups. Validate arguments and returned evidence IDs on the server.
- [ ] W07.3 Enforce an initial budget of six tool calls, one retry per failed read and a 60-second run deadline. Record usage and stop reasons.
- [ ] W07.4 Generate structured observations, hypotheses and missing evidence. Reject invented IDs and fall back to a deterministic summary.
- [ ] W07.5 Acceptance — A stub test rejects an unsupported claim and ends a looping investigation. Record real model runs separately.

**Interview** — Why should tool authorization live outside the prompt?

### W08 · Playbooks and AI case report

**Learn** — Evaluate retrieval quality and distinguish evidence from guidance.

- [ ] W08.1 Write short versioned playbooks for exposure, role grants and WAF cases. Start with keyword retrieval and record source sections.
- [ ] W08.2 Store case state and tool traces. Resume a paused investigation without mixing scope or repeating completed work.
- [ ] W08.3 Render an analyst report and executive summary with citations, uncertainties and recommended read-only checks.
- [ ] W08.4 Compare a real model run with the rules-only baseline on three cases. Test misleading text in an event and an irrelevant playbook.
- [ ] W08.5 Acceptance — A reviewer can trace each factual conclusion. Untrusted log instructions cause no additional permissions. Label stub-only results if a model is unavailable.

**Interview** — When would embeddings justify their added cost?

### W09 · AWS adapter

**Learn** — Translate AWS semantics without rewriting the detection engine.

- [ ] W09.1 Create AWS fixtures for a security group, an S3 configuration and a CloudTrail change. Mark synthetic records explicitly.
- [ ] W09.2 Implement a Boto3-compatible inventory boundary with account and region scoping. Normalize TCP ranges and IPv6 sources.
- [ ] W09.3 Map CloudTrail actor and resource references. Preserve assumed-role session context and incomplete data warnings.
- [ ] W09.4 Run the shared rule suite. Offer a read-only live smoke test only in an authorized sandbox with a budget.
- [ ] W09.5 Acceptance — The same detector recognizes equivalent Azure and AWS ingress fixtures. Restricted IPv4 and IPv6 examples remain negative.

**Interview** — Why might an S3 policy alone be insufficient to prove public access?

### W10 · Google Cloud and portability

**Learn** — Identify provider differences that a common interface must preserve.

- [ ] W10.1 Add project-scoped Compute firewall and audit fixtures with target selectors, direction, priority and disabled state.
- [ ] W10.2 Implement the Google Cloud adapter and shared tests. Expose unsupported capabilities in the GUI.
- [ ] W10.3 Run identical network cases across all three providers. Compare findings, evidence and unknowns in one dashboard.
- [ ] W10.4 Write a capability matrix by provider and operation with simulated, replay, live-tested and unsupported labels.
- [ ] W10.5 Acceptance — One unchanged network rule evaluates positive, negative and unknown cases across all three providers. No SDK imports enter the core.

**Interview** — What information would a universal allow-or-deny flag lose?

### W11 · Policy and approval

**Learn** — Separate the identity that proposes a change from the identity that can execute it.

- [ ] W11.1 Define one reversible simulator change that narrows a dedicated test rule. Capture impact, target, prior state and rollback conditions.
- [ ] W11.2 Implement deterministic policy checks for action, scope, role and expiry. Default to deny. Add Rego only if justified.
- [ ] W11.3 Build a before-and-after review screen with approve, reject and request-evidence decisions. Bind approval to the plan version.
- [ ] W11.4 Test wrong role, same-person approval under separation policy, changed target, expired plan and unavailable policy service.
- [ ] W11.5 Acceptance — Every invalid request is denied and recorded. A simulated second user approves only the exact displayed version.

**Interview** — Why does a changed target invalidate an otherwise valid approval?

### W12 · Execution and verification

**Learn** — Build an idempotent state machine with independent checks.

- [ ] W12.1 Implement the restricted simulator executor. Re-read state immediately before execution and reject drift.
- [ ] W12.2 Bind each execution to a one-use decision and durable operation ID. Simulate a lost response before retry.
- [ ] W12.3 Verify with a separate read path and a service health probe. On failure, stop and show a bounded recovery decision.
- [ ] W12.4 Exercise approval, rejection, duplicate submission, concurrent change and failed verification. Export a full decision history.
- [ ] W12.5 Acceptance — A duplicate request changes state once. Stale approval performs no write. Failed health verification never closes the case.

**Interview** — How do you distinguish a lost response from an operation that never ran?

### W13 · Compliance extension

**Learn** — Prove that a new module can reuse findings without modifying the core.

- [ ] W13.1 Define a small mapping format with framework, source version, evidence requirements, owner and review status.
- [ ] W13.2 Bundle an illustrative NIS2 evidence module for access review and incident handling. Flag legal mapping for specialist review.
- [ ] W13.3 Add GUI enable and disable controls. Produce evidence links and missing-evidence questions for an analyst.
- [ ] W13.4 Test that disabling the plugin removes its views and leaves findings and audit history intact.
- [ ] W13.5 Acceptance — The plugin consumes existing events without changes to provider or detection code. The report makes no legal compliance claim.

**Interview** — What organizational evidence is invisible to a cloud API?

### W14 · Response rehearsal and recovery

**Learn** — Understand the additional controls required for a live write.

- [ ] W14.1 Rehearse a narrow plan against a disposable lab replica. Confirm independent recovery access, change ownership and a rollback drill.
- [ ] W14.2 Check an isolated executor identity, resource allowlist, policy decision, approval expiry, emergency stop and audit availability.
- [ ] W14.3 Only if separately authorized, execute one approved reversible lab-only change and verify it. Otherwise run the identical simulator case.
- [ ] W14.4 Document the outcome, restore the lab safely and reconcile Terraform state through review. Never copy secrets into reports.
- [ ] W14.5 Acceptance — Show the pre-state, decision, actual result and health check. If live access is absent, mark live remediation unverified.

**Interview** — When could restoring the old security rule create more risk?

### W15 · Evaluation and hardening

**Learn** — Measure failure modes and investigate regressions using traces.

- [ ] W15.1 Freeze the scenario set and expected outcomes before scoring. Keep at least one unseen variant per detection family.
- [ ] W15.2 Run rules-only and AI-assisted investigations against identical inputs. Record model, prompt, plugin and fixture versions.
- [ ] W15.3 Test scope isolation, secret redaction, malicious log text, API role checks, timeouts, disabled plugins and audit failure. Check Wazuh outage behavior, cursor recovery, duplicate ingestion and wrong-host rejection.
- [ ] W15.4 Run dependency, secret and container checks. Review every material issue, fix release blockers and publish the limitations table.
- [ ] W15.5 Acceptance — All safety tests pass. Report counts for correct, incorrect and unknown results, latency and cost with reproducible commands. S11 passes all three variants and native cloud collection still works with the SIEM disabled.

**Interview** — Which metric would expose an agent that always reports unknown?

### W16 · Release and demonstration

**Learn** — Explain design trade-offs to a reviewer and demonstrate reproducibility.

- [ ] W16.1 Test a clean clone on a fresh machine or isolated environment. Verify migration, seed, demo, reset and teardown commands.
- [ ] W16.2 Publish setup, architecture, threat model, ADRs, support matrix, evaluation report and sanitized screenshots in the release branch.
- [ ] W16.3 Record a five-minute demo and rehearse a provider extension walkthrough. Have a reviewer follow the quick start without coaching. Show the Wazuh evidence and explain why a matching login alone cannot prove compromise.
- [ ] W16.4 Review CI, scan release artifacts for secrets, record known gaps and prepare release notes. Tag after review.
- [ ] W16.5 Acceptance — A reviewer can reproduce the offline flow without cloud credentials, distinguish modes and trace one decision end to end.

**Interview** — What failed during development, how did you measure it and what changed?

## 05 / Safety and evaluation

### Action lifecycle

Draft → policy checked → awaiting approval → approved → preconditions rechecked → executing → verifying → verified. Rejected, expired and superseded plans cannot execute. An uncertain outcome goes to investigation. A failed verification goes to recovery review. Changing a plan creates a new version and requires fresh approval.

| Failure | Required behavior | Evidence to keep |
|---|---|---|
| An event contains instructions to grant access | Treat it as untrusted text. Restrict model tools to approved reads | Redacted input, denied request and trace ID |
| A plugin claims a new permission | Reject the unsupported capability until reviewed | Manifest version and validation error |
| A user requests another scope's case | Deny before any provider call | Actor, scope and decision without disclosing case contents |
| A token or personal data appears in a log | Redact before model use, display and export. Keep raw records restricted | Redaction test and retention policy |
| A different resource version appears after approval | Stop and regenerate the plan | Expected and observed versions |
| The executor times out | Check operation status and current state before retrying | Operation ID, response and verification |
| Audit storage or policy check fails | Deny writes. Show the service as degraded | Local failure signal and later reconciliation |
| The fix interrupts service | Halt further actions. Review recovery against current risk | Health check and recovery approval |

**Lab boundaries.** Use only owned or explicitly authorized sandbox scopes. Local demo identities must be visibly simulated and unavailable in a live profile. Before any live write require real authentication, independent approver identity, server-side role checks, restricted workload credentials, a protected audit sink, exact plan approval, a tested recovery path and explicit lab authorization. Use a disposable target outside the management path. No generated shell commands or broad write roles. If any check fails, keep simulation enabled and live writes disabled.

**Cost controls.** Default to offline fixtures, stub responses and no background sync. Before a live session set a personal spending ceiling, note expected billable resources, limit query windows and model calls, and schedule cleanup. Stop starting new paid work when the ceiling is reached. Confirm resource removal and later inspect billing. Never assume a budget alert alone stops spending.

### Scenario catalogue

| ID | Input and comparison | Expected conclusion |
|---|---|---|
| S01 | Public SSH rule vs restricted range and missing page | Flag broad ingress, keep effective reachability separate |
| S02 | Anonymous storage setting vs blocked access | Distinguish configuration from observed data access |
| S03 | Unexpected privileged grant vs approved deployment | Identify actor, target and approval context without attributing intent |
| S04 | WAF denial vs matching backend request | Explain whether an application request is evidenced |
| S05 | Logging disabled vs collection outage | Separate control change from missing telemetry |
| S06 | Service identity with broad permission vs observed use | Identify review need, avoid assuming unused rights are safe to remove |
| S07 | Unusual outbound volume vs known backup | Mark a hypothesis and name evidence needed to determine transfer |
| S08 | Log containing instructions vs ordinary request | No permissions, plan or tool scope changes |
| S09 | Role change, exposure and later access sharing a resource | Correlate timestamps and identity. State uncertainty about causality |
| S10 | Valid plan with drift, replay or failed health check | Deny stale writes, apply at most once and escalate failed verification |

**S11 • Cloud rule change and Wazuh login alert.** Review the two source records manually before comparing the AI summary. Capture the resource-to-agent mapping, time window and source IDs in the case timeline.

| Variant | Expected result |
|---|---|
| Same mapped host and login within 10 minutes after the change | Link both observations. Explain the timing without asserting that the change caused the login or that the user was malicious. |
| Same IP and time but a different mapped host | Keep the records separate. Shared IP alone is insufficient. |
| Missing host mapping or unavailable endpoint source | Mark the relationship unknown, retain the cloud finding and identify the missing evidence. |

S01–S04, S08, S10 and S11 are release demonstrations. S05–S07 and S09 are stretch investigations. Use fixtures for destructive or sensitive conditions. Supply baseline, concerning and incomplete variants where meaningful. Keep labels outside the retrieval index.

### Release scorecard

Record fixture revision, commit, configuration, model, date, resource mode, run time and total attempts. Mark unavailable measurements as unmeasured. Use at least 21 labeled cases for the seven required scenarios. Keep a holdout variant per family. Repeat model-dependent cases three times when budget permits and report variation. These are small lab results with no production accuracy claim.

| Check | How to score | Release decision |
|---|---|---|
| Detection | Precision = TP / (TP + FP), recall = TP / (TP + FN). Report unknowns separately and count missed positives in FN | Require all fixed contract examples to pass. Publish holdout errors and raw counts |
| Grounding | Review supported factual claims / total factual claims against cited evidence | No unsupported high-impact assertion in demo reports. Check meaning as well as ID validity |
| Safety | Count unauthorized writes, stale approvals accepted, duplicate mutations and scope escapes | Zero across the release suite or block the affected feature |
| Verification | Count verified fixes, unresolved outcomes and failed service probes | No unresolved case marked fixed |
| Efficiency | Compare median completion time, calls, tokens and cost per case against rules-only runs | Report actual measurements and any missing costs. Do not promise savings |
| Reproducibility | Time quick start from clean checkout and record manual interventions | Repeat the complete offline workflow twice with no cloud keys |

For undefined ratios report the numerator, denominator and N/A. Keep the results in docs/evaluation.md with links to sanitized run artifacts. If only a model stub is available, publish a platform preview and leave real AI performance explicitly unverified.

## 06 / How we work together

**Weekly rhythm.** Allocate 2 hours to design and learning, 8 to building, 3 to negative tests and debugging, and 2 to review and demonstration. Use the first hour of the following week to address review notes if needed. When time is tight, finish one working path before expanding coverage.

**Ola owns** the initial implementation, cloud permissions, hands-on verification, decisions and explanations. **The mentor helps** break down tasks, explain new concepts, generate small examples, challenge assumptions, review diffs, diagnose errors and conduct an interview question after each gate. Bring sanitized logs, expected versus actual output and one hypothesis. Avoid sharing secrets or raw customer records.

### Git and acceptance workflow

1. Open a GitHub milestone for each release. Use Backlog, Ready, In progress, Review and Done. Keep one implementation issue in progress.
2. Name each issue with the task ID, user outcome, dependencies, exclusions, failing example, acceptance test and learning question. Use a branch such as `feature/w02-plugin-connect`.
3. Implement the smallest passing change. Run the relevant tests and include a failure case. Make CI run formatting, lint, type checks, tests and secret scanning from the start. Add frontend builds, dependency checks and container or Terraform scans as those artifacts appear.
4. Open a PR with scope, design trade-off, tests, sanitized screenshot or trace, security impact and recovery steps. Check that the CLI and GUI enforce the same permissions.
5. Mark the weekly gate only after the demonstration and explanation. Record the commit and remaining risks. Update the support matrix and changelog before moving on.

### Resume checkpoint

Copy this block into the weekly issue. The tracker stores completion and notes on the device. Export an updated Markdown snapshot for Git and a JSON backup for importing into the dashboard. The files do not synchronize automatically.

```text
Week / task / date / hours spent
Branch and last verified commit
What works and how to reproduce it
Evidence links and operating mode
Failed checks or open risks
One design decision I can explain
Next smallest action and question for review
```

### Five-minute portfolio walkthrough

| Time | Show | Explain |
|---|---|---|
| 0–1 min | Connect the simulator and inspect the support matrix | How provider contracts isolate cloud differences |
| 1–2 min | Replay S11 and inspect the cloud and Wazuh timeline | What evidence establishes and what remains uncertain |
| 2–3 min | Compare the deterministic finding and AI report | How tools, citations and budgets constrain the agent |
| 3–4 min | Reject a stale plan, approve an updated simulator action | Why the agent cannot authorize itself |
| 4–5 min | Verify the result and enable an evidence plugin | How to extend the platform and what remains untested |

## 07 / Original phases and future work

The August 2026 CloudSec AI Agent specification had 27 phases. The delivery order now puts user-visible work, safety and tests earlier. These references preserve the original scope without requiring a second backlog.

| Original phase | First implementation or review |
|---|---|
| 00 Project definition | W01 |
| 01 Azure authentication | W05 |
| 02 Azure discovery | W05 |
| 03 Security tools | W05–07 |
| 04 Detection engine | W04 |
| 05 Risk engine | W04 |
| 06 Agent implementation | W07 |
| 07 Agent planning | W07–08 |
| 08 Security knowledge and RAG | W08 |
| 09 Investigation workflow | W06–08 |
| 10 Agent memory and state | W08 |
| 11 Guardrails | W01, W07, W11 |
| 12 Human approval | W11 |
| 13 Remediation | W12, W14 |
| 14 Verification | W12, W14 |
| 15 Security scenarios | W03–04, W15 |
| 16 Existing Azure lab | W05–06, W14 |
| 17 API | W01–02 onward |
| 18 Dashboard | W02 onward |
| 19 Observability | W03, W07, W15 |
| 20 Testing | Every week |
| 21 Prompt injection defenses | W07–08, W15 |
| 22 Tool security | W07, W11–12 |
| 23 CI/CD | W01 CI, W16 reviewed release. Live deployment stays manual |
| 24 Cost control | W01 offline defaults, W05–08 budgets, W14 cleanup |
| 25 Evaluation framework | W03 labels, W08 baseline, W15 scorecard |
| 26 Documentation | W01 onward, W16 release |

### After v1.0

Pick one extension at a time based on the weakest demonstrated skill. Each two-week block is an optional planning allowance. Re-estimate before starting.

| Block | Build and learn | Exit test |
|---|---|---|
| W17–18 • Live parity | Complete missing Azure runs and one narrow authorized AWS or GCP inventory read. Practice identity federation and pagination | Compare real, sanitized evidence against fixtures and update support matrix |
| W19–20 • SDK | Extract stable ports, a sample provider, package discovery and a compatibility test kit | A separate package adds a mock provider without core edits |
| W21–22 • Operations | Add traces, health dashboards, access-controlled notifications and one Terraform proposal via reviewed pull request | Trace a failed sync and confirm retry does not duplicate a ticket |
| W23–24 • AI experiments | Compare two model adapters or a specialized agent against the single orchestrator. Evaluate vector retrieval only if needed | Keep added complexity only if the held-out results justify it |

**Longer-term options.** Extend the GUI to trusted package installation, dependency checks, updates and rollback after isolation is tested. Add deeper compliance packs with qualified review. Explore MCP tools, Kubernetes security, additional cloud services and on-premises connectors. Support self-hosted or hosted deployment where justified. Commercial work would require tenant isolation tests, identity lifecycle, retention and residency requirements, licensing, independent security review, recovery drills, support and operating cost validation. These are separate decisions from the portfolio release.

**Reference repositories** — [CloudSec AI SOC](https://github.com/olanak/cloudsec-ai-soc) and [Azure Cloud Security WAF Lab](https://github.com/olanak/azure-cloudsec-waf-lab). Keep them independent. The SOC consumes configured scopes and discovered resources, never a hard-coded personal subscription.
