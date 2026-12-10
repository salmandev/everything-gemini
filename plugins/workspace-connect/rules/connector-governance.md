# Everything Gemini Workspace Connector Governance

1. **Read-Before-Write Discipline**: Always fetch current issue state, PR review comments, and branch protection checks before mutating external SaaS state.
2. **Human Confirmation on External Broadcasts**: Require explicit user confirmation or `human-gate` hook clearance before posting public Slack announcements, closing issues, or merging PRs.
3. **Traceable Cross-Links**: Every automated release summary must link back to concrete commit SHAs, PR numbers, and issue IDs.
