---
name: log-trace-triage
description: Correlates structured application logs, OpenTelemetry distributed traces, and SLO burn spikes to isolate production root causes and mitigation steps.
---

# Log & Trace Triage

Connects structured logs, distributed trace spans, and release deployments to rapidly pinpoint failing services and cascade bottlenecks during production incidents.

## When to Use

- Investigating elevated HTTP 5xx rates, p99 latency spikes, or SLO error-budget burn alerts.
- Auditing error telemetry emitted via OpenTelemetry, Sentry, Datadog, or Cloud Logging.

## Triage Sequence

1. **Establish Blast Radius & Deployment Delta**:
   - Identify impacted endpoints, regions, and recent commits or config rollouts preceding `t0`.
2. **Pivot from Error Rate to `trace_id`**:
   - Sample 3-5 representative failing traces and locate the deepest failing downstream span (`status_code=ERROR`).
3. **Correlate Structured Logs**:
   - Filter structured JSON logs by `trace_id`, `request_id`, or `pod_name` while stripping PII/secrets.
4. **Emit Stabilization Plan**:
   - Recommend immediate containment (rollback revision, circuit-breaker trip, connection pool cap) paired with a permanent fix.
