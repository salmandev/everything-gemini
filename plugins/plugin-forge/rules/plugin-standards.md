# Everything Gemini Plugin Ecosystem Standards

1. **Plugin v2 Manifest Contract**: Every `plugin.json` must declare `name` (matching directory name), `displayName`, `version`, `description`, `category`, `skills`, `rules`, `agents`, `hooks`, and `mcpServers`.
2. **Progressive Disclosure Budget**: Every skill `SKILL.md` under a plugin must include YAML frontmatter (`name` matching folder, concise third-person `description`) and stay concise (`<= 250` lines).
3. **Zero-Secret MCP Configs**: Never hardcode API keys or tokens inside `mcpServers` blocks; use environment placeholders or stdio `npx` launches.
4. **Marketplace Registration**: Register every production plugin cleanly in `plugins/marketplace.json` and pass `everything-gemini plugin validate`.
5. **Portable Distribution Hygiene**: Use `everything-gemini plugin export <name> --format portable` to emit self-contained cross-IDE bundles cleanly without mutating source directories.
