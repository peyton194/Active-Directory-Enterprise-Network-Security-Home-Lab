# Incident Response Report

| Field | Details |
| :--- | :--- |
| **Document ID** | IR-2026-0911-01 |
| **Severity** | HIGH |
| **Incident Type** | Unauthorized Access / Brute-Force Authentication & Post-Exploitation |
| **Status** | CONTAINED / REMEDIATION IN PROGRESS |
| **Date of Incident** | September 11, 2026 |
| **Lead Investigator** | Peyton Spooneybarger (SOC Operations / Systems Administration) |

---

## 1. Executive Summary

At approximately 09:08:22 CDT, centralized log analysis via Windows Event Forwarding (WEF) on the Domain Controller (`peytonlab.local`) identified a high-volume authentication anomaly originating from host `DESKTOP-520EQHK` (`192.168.10.128`).

An attacker conducted an automated brute-force attack using valid and non-existent domain account usernames. The attack successfully locked out administrative account `ITAdmin` before obtaining valid credentials for user `Sarah Davis` at 09:11:14 CDT. Following successful authentication, unauthorized PowerShell activity was executed on the host.

Immediate containment procedures were enacted: the compromised user account was disabled and its credentials reset, and the origin host was forcibly rebooted and isolated from the network.

---

## 2. Incident Timeline

| Timestamp (CDT) | Host / IP | Source / Event ID | Activity Description |
| :--- | :--- | :--- | :--- |
| **09:08:22 – 09:10:36** | `192.168.10.128` | Security / `4625` | 11 failed logon attempts detected from `DESKTOP-520EQHK` targeting multiple valid and non-existent usernames. |
| **09:10:00 (approx)** | `peytonlab.local` | Security / `4740` | Account lockout triggered for account `ITAdmin` due to consecutive failed authentication attempts. |
| **09:11:14** | `192.168.10.128` | Security / `4624` / `4768` | Successful Kerberos authentication and interactive logon established for domain user `Sarah Davis`. |
| **09:11:30** | `192.168.10.128` | PowerShell / `4104` | Script Block Logging captured execution of unauthorized PowerShell commands under the `Sarah Davis` context. |
| **09:15:00** | Active Directory | Administrative Action | Compromised account `Sarah Davis` disabled; password reset performed. Host `192.168.10.128` restarted remotely (`Restart-Computer -Force`). |

---

## 3. Threat Identification & Evidence Log

* **Attacking Source IP:** `192.168.10.128`
* **Attacking Hostname:** `DESKTOP-520EQHK`
* **Targeted Accounts:** `ITAdmin` (Locked out), `Sarah Davis` (Compromised), non-existent user objects
* **Primary Indicators of Compromise (IoCs):**
  * Multiple Event ID `4625` entries from a single workstation IP within a 2-minute window.
  * Event ID `4740` generated for `ITAdmin`.
  * Event ID `4624` (Logon Type `2`/`10`) immediately following repeated `4625` failures.
  * Event ID `4104` capturing command execution history under the compromised context.

---

## 4. Immediate Containment & Eradication Actions

1. **Account Isolation:**
   * Account `Sarah Davis` was instantly set to **Disabled** in Active Directory.
   * Active Directory password was forcibly changed to a high-entropy string.
2. **Host Isolation:**
   * Remote force-restart executed via PowerShell (`Restart-Computer -ComputerName "192.168.10.128" -Force`) to disrupt active network connections and terminate local user sessions.
3. **Privileged Account Verification:**
   * Verified that `ITAdmin` remained locked out and was not successfully breached.

---

## 5. Post-Incident Gap Analysis

During the post-incident investigation, two critical visibility and operational capability gaps were identified:

1. **Lack of File Share Access Telemetry:**
   * **Gap:** Audit policies were not configured to capture SMB share or file system access events. As a result, analysts could not confirm which files or file shares were accessed or exfiltrated during the compromised session.
2. **Inability to Terminate Active Sessions Without Host Reboot:**
   * **Gap:** Severing network access required a full system reboot, which risks destroying volatile memory evidence and disrupts system availability.

---

## 6. Corrective Actions & Strategic Improvement Plan

### Short-Term Improvements
* **Enable Advanced File Share Auditing (NIST SP 800-53 AU-12):**
  * Deploy GPO settings to enable **Audit File Share** (Success, Failure) and **Audit File System** (Success, Failure) to log Event IDs `5140` (Share Access) and `5145` (Detailed File Share Access Check).
* **Implement Session Termination Procedures (NIST SP 800-53 IR-4 / AC-2):**
  * Establish standard administrative procedures to close open sessions and revoke Kerberos tickets directly without restarting the host:

```powershell
# Close active SMB share sessions from target client
Close-SmbSession -ClientComputerAddress "192.168.10.128" -Force

# Terminate active Remote Desktop / Interactive user sessions
rwinsta /server:192.168.10.128 [SessionID]
