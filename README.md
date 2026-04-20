# Proof Layer

**Cryptographic governance receipts for AI agents.**
Issued *before* the agent acts. Ed25519-signed. Hash-chained. Verifiable offline.

> Built by [WORLD999_LABS](https://prooflayer.world999labs.com). Published on npm under the legacy `@veridocs` scope.

---

## What this repo contains

This is the **public** half of Proof Layer — the parts you install and run on your own machine:

| Package | What it does | npm |
|---|---|---|
| [`@veridocs/mcp`](./packages/mcp) | MCP server for Claude Desktop, Cursor, Cline, and any MCP-aware host | [![npm](https://img.shields.io/npm/v/@veridocs/mcp.svg)](https://www.npmjs.com/package/@veridocs/mcp) |
| [`@veridocs/verify`](./packages/verify) | Standalone offline verifier — zero dependencies, audits any receipt bundle with just our public key | [![npm](https://img.shields.io/npm/v/@veridocs/verify.svg)](https://www.npmjs.com/package/@veridocs/verify) |

The **kernel** (governance engine, Gauntlet adversary/judge pipeline, billing, dashboard) is closed-source and runs at [prooflayer.world999labs.com](https://prooflayer.world999labs.com). Open-source clients + closed-source server is the same pattern Stripe, Resend, and Vercel use — you get full transparency on what runs locally and what data leaves your machine, while the proprietary server logic stays protected.

---

## Quick start

```bash
npx -y @veridocs/mcp@latest
```

Drop into Claude Desktop's `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "veridocs": {
      "command": "npx",
      "args": ["-y", "@veridocs/mcp@latest"],
      "env": {
        "VERIDOCS_API_KEY": "vd_live_...",
        "VERIDOCS_API_URL": "https://prooflayer.world999labs.com"
      }
    }
  }
}
```

Restart Claude. Eight `vd_*` tools appear in the picker. Get an API key at [prooflayer.world999labs.com](https://prooflayer.world999labs.com).

---

## Why pre-execution governance?

Most "AI safety" tools run *after* the model has acted — toxicity filters, output classifiers, post-hoc audit logs. By the time the alarm fires, the agent has already sent the email, merged the PR, or executed the trade.

Proof Layer flips this:

1. Agent proposes an action (e.g. *"send wire transfer for $50,000"*)
2. Proof Layer evaluates → returns signed verdict: `EXECUTE` / `BLOCK` / `REVIEW` / `SHADOW`
3. Receipt is written to a hash-chained, Ed25519-signed audit trail
4. Anyone with our public key can verify the entire chain offline — no trust in our infra required

A broken hash chain = tampering, immediately visible. A missing receipt = the agent acted without permission.

---

## Verifying receipts offline

Receipts are designed to outlive us. Here's how to verify a bundle without ever calling our API:

```typescript
import { verifyBundle } from "@veridocs/verify";
import fs from "fs";

const bundle = fs.readFileSync("./receipts.ndjson", "utf8");
const publicKey = fs.readFileSync("./prooflayer-public-key.pem", "utf8");

const result = verifyBundle(bundle, publicKey);
console.log(result);
// { pass: 147, fail: 0, total: 147, chainBroken: false }
```

Public key is published at [prooflayer.world999labs.com/v1/public-key](https://prooflayer.world999labs.com/v1/public-key) and rotates on a published schedule.

---

## Resources

- 🌐 **Homepage:** https://prooflayer.world999labs.com
- 🎬 **Live demo (no signup):** https://prooflayer.world999labs.com/demo
- 📖 **MCP docs:** [packages/mcp/README.md](./packages/mcp/README.md)
- 🔒 **Privacy policy:** [PRIVACY.md](./PRIVACY.md)
- 🐛 **Report issues:** [GitHub Issues](https://github.com/angladealex1-design/World999_Labs-Proof-Layer/issues)
- 💬 **Support:** support@prooflayer.world999labs.com

---

## License

MIT — see [LICENSE](./LICENSE).

The kernel and dashboard are proprietary and not included in this repo. The MCP server, verifier, and all client SDKs published under `@veridocs/*` are MIT-licensed.

---

## Contributing

Pull requests, issues, and feedback welcome. See [CONTRIBUTING.md](./CONTRIBUTING.md).
