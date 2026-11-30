# CIPHER BLENDS OS — HAXE LORD

**Hoopz Blends × Cipher Blends**  
A Haxe console simulation and standalone browser interface.

> The supplied archive contains a prototype and helper scripts, not the complete remote-support application. It references `signaling-server/`, `host-agent/`, and `client-viewer/` folders that were not present in the uploaded ZIP.

## Run the browser prototype
Open `index.html` in a modern browser. It runs locally without a server.

## Run the Haxe prototype
Install Haxe, then run `haxe build.hxml`. The configuration uses the source file at the repository root and runs it with the Haxe interpreter.

## Windows scripts
See [scripts/README.md](scripts/README.md). Review scripts before running. The safer self-test does not kill processes or launch unknown services.

## Security baseline
Remote support must be visible, consent-based, authenticated, encrypted, revocable, and auditable. This project does not provide stealth access or keylogging. Never deploy a signaling service publicly without TLS, strong authentication, rate limiting, and deployment hardening.

## Project status
**Prototype only — not production-ready remote support.** The missing application folders must be supplied or implemented and tested before end-to-end remote-support functionality can be claimed.

**Cipher Blends** — technology and digital systems.  
**Hoopz Blends** — creative studio.  
“Bringing Imaginations to Reality.”
