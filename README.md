# CIPHER BLENDS OS — HAXE LORD

**Hoopz Blends × Cipher Blends**  
An experimental browser interface and Haxe console simulation.

> **Current status: prototype / demonstration only.** This repository is not a production operating system, security scanner, AI assistant, or remote-support product.

## Run the browser prototype

Open `index.html` in a modern browser with an internet connection for the Three.js visual background. The page contains:
- An interactive Three.js geometry display.
- A small Haxe Lord arcade simulation.
- An educational Caesar shift-cipher demonstration.
- A local password-pattern estimator. Use sample strings only; never enter a real or reused password.
- An AJEH interface demonstration using predefined sample responses, not a connected AI model.

## Run the Haxe prototype

Install Haxe, then run:

```powershell
haxe build.hxml
```

The configuration uses the source file at the repository root and runs it with the Haxe interpreter.

## Important limitations

- The browser password estimator is not a professional password audit and its entropy estimate is not a reliable crack-time prediction.
- The Caesar shift cipher is educational and must not be used to protect real information.
- The AJEH panel is not connected to an AI model, memory store, or computer-control tools.
- The arcade is fictional gameplay, not threat detection.
- Remote support is not implemented. The referenced `signaling-server/`, `host-agent/`, and `client-viewer/` components must be designed, implemented, reviewed, and tested before any remote-support claim is made.
- No vulnerability scanner, firewall controller, endpoint protection engine, or production security service is currently provided.

## Safe development principles

Any future remote-support implementation must be visible, consent-based, authenticated, encrypted, revocable, and auditable. Require explicit host approval for every session, short-lived credentials, secure device enrolment, transport security, rate limiting, and clear session termination. Do not implement stealth access, keylogging, or unattended access without a separately designed and consented enterprise management model.

Any future security scanner must begin with read-only checks, clearly identify scan scope, avoid destructive changes, and explain findings and uncertainty. Require user approval before changing firewall rules, processes, services, or system configuration.

## Development roadmap

1. Stabilise and document the browser demonstration.
2. Add automated checks and accessibility / responsive-layout testing.
3. Build a read-only Windows diagnostics module with explicit scope and safe reporting.
4. Design and threat-model the remote-support protocol before implementation.
5. Implement authenticated, consent-based host/viewer sessions and test them in an isolated lab.
6. Integrate AJEH only after defining its model interface, memory boundaries, tool permissions, audit trail, and approval flow.
7. Package and distribute only after security review, reproducible builds, and end-to-end testing.

## Windows helper scripts

See [scripts/README.md](scripts/README.md). Review every script before running it. The safe self-test checks project files and configuration; it does not prove application security or end-to-end functionality.

**Cipher Blends** — technology and digital systems.  
**Hoopz Blends** — creative studio.  
“Bringing Imaginations to Reality.”
