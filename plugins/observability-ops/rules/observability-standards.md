# Everything Gemini Observability & Incident Triage Standards

1. **Mandatory PII & Secret Redaction**: Strip bearer tokens, session cookies, email addresses, and raw payment payloads before quoting logs or writing incident postmortems.
2. **Trace-First Root Cause Analysis**: Anchor every incident hypothesis to concrete OpenTelemetry `trace_id`, error spike timestamps, and commit hashes rather than speculation.
3. **Contain Before Deep Tuning**: Stabilize error budgets (traffic draining, feature flag rollback, pod restart) before conducting exhaustive memory/thread forensics.
4. **Blameless Evidence Trail**: Document timeline, blast radius, detection gap, and automated regression prevention test in every postmortem.
