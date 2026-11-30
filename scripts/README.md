# Windows helper scripts

These scripts are intentionally conservative. Review each script before running it.

## Available scripts

- `doctor.ps1` — checks for required tools and expected project folders.
- `diag.ps1` — collects basic local diagnostics.
- `selftest.ps1` — checks project files and configuration syntax; it does not kill processes or start unknown services.
- `enroll-device.ps1` — creates a visible, consent-based device configuration only. It does not install, launch, hide, or configure unattended access.
- `open-console.ps1` — opens the local console URL only after checking availability.
- `start-all.ps1` / `stop-all.ps1` — retained as project helpers; inspect before use.
- `clean-disk.ps1` — run only after reviewing its preview.

## Remote-support security requirements

A future host/viewer implementation must provide visible session indicators, explicit host-side approval, strong per-device credentials, short-lived tokens, encrypted transport (HTTPS/WSS), access revocation, and audit logs. Do not deploy without these controls.

## Missing application components

The uploaded ZIP references `signaling-server/`, `host-agent/`, and `client-viewer/`, but none were included. The scripts cannot make those missing components appear; end-to-end tests are therefore unavailable until the source is supplied.
