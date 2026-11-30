# Security policy

## Supported use

This project is for legitimate, authorized device support and defensive administration.

## Required safeguards before remote-control features are implemented

1. Explicit, visible approval on the device being controlled for every session.
2. A persistent, visible session indicator and one-click disconnect.
3. Per-device identity and strong authentication; no shared default passwords.
4. HTTPS/WSS and short-lived, scoped session tokens.
5. Audit records for session start, approval, actions, and termination.
6. Rate limiting, input validation, secure secret storage, and dependency updates.
7. No stealth mode, keylogging, credential harvesting, or hidden persistence.

Report security issues privately to the repository owner. Do not include credentials, tokens, or private user data in reports.
