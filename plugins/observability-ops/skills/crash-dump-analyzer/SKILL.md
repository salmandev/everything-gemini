---
name: crash-dump-analyzer
description: Analyzes thread stack traces, Node.js heap snapshots, OOM killer events, and deadlock cycles to diagnose process crashes and resource exhaustion.
---

# Crash Dump & Thread Stack Analyzer

Performs structured forensic inspection of native thread stacks (`pstack`/`gdb`/LLDB), V8/Node.js heap snapshots, and Linux OOM events to resolve hard crashes and memory leaks.

## When to Use

- Diagnosing container `OOMKilled` (`Exit Code 137`), segmentation faults (`SIGSEGV`), or hung worker threads.
- Pinpointing event-loop blocking or unbounded retainer trees in long-running Node.js/Python agent daemons.

## Forensic Analysis Protocol

1. **Classify Exit Signal & Memory Pressure**:
   - Inspect kernel/runtime exit signals (`137`/`SIGKILL`, `139`/`SIGSEGV`, `SIGABRT`) and RSS vs container limit headroom.
2. **Inspect Thread Stacks & Lock Contention**:
   - Group identical thread backtraces; highlight mutex wait chains and circular lock acquisitions.
3. **Diff Heap Snapshots**:
   - Identify growing constructor/retainer paths (unbounded in-memory caches, unclosed streams, orphaned event listeners).
4. **Produce Verification Probe**:
   - Provide bounded reproduction test or memory ceiling guardrails (`--max-old-space-size`, stream backpressure) to prevent recurrence.
