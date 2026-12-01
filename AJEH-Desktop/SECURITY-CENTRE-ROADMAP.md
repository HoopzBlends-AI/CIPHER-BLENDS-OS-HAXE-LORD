# AJEH Cybersecurity Centre

## Product goal
AJEH should become a defensive security companion for the computer and networks the user owns or is explicitly authorised to assess. It should help the user understand exposure, detect suspicious changes, prioritise risks, and take safe corrective action with clear consent.

## Security modules

### 1. Security overview
- Overall posture based on completed checks, not a made-up score.
- Alerts grouped by critical, high, medium, low, and informational.
- Last scan time, scan scope, checks completed, checks skipped, and limitations.
- Plain-language explanations and recommended next steps.

### 2. Windows health and hardening (read-only first)
- Windows version/build and security update status.
- Microsoft Defender status, signatures, and recent detections where available.
- Firewall profile state and default inbound/outbound policy.
- Local listening ports and owning processes, with process path and publisher where available.
- Startup applications, scheduled tasks, services, and installed applications review.
- Local administrator accounts and security-relevant account settings.
- Disk encryption status and Secure Boot / TPM state where supported.
- Event-log review for selected security events.
- No automatic disabling of services, killing processes, changing firewall rules, or modifying registry settings.

### 3. Network defence
- Read-only inventory of local network interfaces, gateways, DNS servers, and active connections.
- Port and service discovery only on explicitly selected, owned or authorised IP ranges.
- Rate-limited checks with scope confirmation and an audit record.
- Identify exposed services and explain why they matter.
- No stealth scanning, exploitation, credential attacks, persistence, or scanning public ranges without authorisation.

### 4. Threat and file checks
- Integrate Microsoft Defender scans where supported.
- Hash files and check signature/publisher metadata.
- Flag suspicious file locations, extensions, and startup persistence indicators.
- Quarantine or delete only after explicit user confirmation and a recoverable backup path.
- Never upload private files to third-party scanners without separate consent.

### 5. Browser, account, and privacy checks
- Review browser update status and extension inventory where permissions allow.
- Explain password-manager, MFA, recovery, and passkey hygiene.
- Check privacy and app permission settings without silently changing them.
- Never request or store passwords, one-time codes, recovery keys, or private keys.

### 6. Incident response assistant
- Guided steps for suspected malware, account compromise, phishing, or lost-device incidents.
- Preserve relevant logs and timestamps before remediation.
- Provide containment recommendations, then ask before network isolation or other disruptive steps.
- Keep a human-readable incident timeline and exportable report.

### 7. Firewall and protection controls
- Show current firewall profiles and rules.
- Propose narrow, reversible changes with a before/after explanation.
- Require explicit approval for every change; record who approved, what changed, when, and the result.
- Provide a rollback path wherever technically possible.

### 8. Reports and learning
- Generate a dated security report with evidence, severity, confidence, and remediation.
- Explain unfamiliar terms and teach safe security habits.
- Track resolved findings without claiming a system is perfectly secure.

## Safety and permission model
- Default mode is read-only.
- Every scan displays its target, scope, intensity, and expected impact before it runs.
- Only assess devices, accounts, and networks the user owns or has explicit permission to test.
- High-impact actions require a separate confirmation immediately before execution.
- Use least privilege; elevate through Windows UAC only for a specific approved task.
- Log tool name, arguments, target, approval, timestamp, outcome, and errors.
- Include a global stop control and cancel long-running scans.
- Do not implement stealth, keylogging, credential theft, evasion, persistence, ransomware, exploit deployment, or unauthorised access.

## Delivery roadmap
1. **Foundation:** security centre UI, capability status, audit log, permission prompts, and safe defaults.
2. **Read-only Windows audit:** Defender, firewall profiles, updates, listening ports, startup items, services, and account posture.
3. **Network visibility:** local device inventory and explicitly scoped, rate-limited port checks.
4. **Threat review:** Defender integration, file metadata and hashes, and incident evidence collection.
5. **Guided remediation:** reversible, individually approved hardening actions and rollback.
6. **Advanced integrations:** browser checks, account hygiene guidance, and report export.
7. **Verification:** test on a disposable Windows VM, document coverage and false positives, and review security before distribution.

## Current implementation status
This document defines the target scope. The current AJEH desktop starter only connects chat to a local Ollama service. None of the security checks or protective controls above should be represented as active until implemented and tested individually.
