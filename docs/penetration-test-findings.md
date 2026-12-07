# Internal Penetration Test Report

| Field | Details |
| :--- | :--- |
| **Document ID** | PT-2026-001 |
| **Target Environment** | `peytonlab.local` (Isolated Virtual Lab) |
| **Attacker Source IP** | `192.168.30.20` |
| **Scope / Authorization** | Authorized internal lab assessment |
| **Lead Tester** | Peyton Spooneybarger |

---

## 1. Executive Summary

An internal network assessment was conducted from attacker host `192.168.30.20` against the `peytonlab.local` environment. Network configuration discovery identified the domain, gateway, and core identity/DHCP infrastructure, while service enumeration confirmed exposed Active Directory, RPC, SMB, and NetBIOS services on the domain controller (`DC01`).

Unauthenticated null-session enumeration against SMB (`139/tcp`) and MSRPC (`rpcclient`) was blocked. However, active LLMNR/NBT-NS poisoning via Responder captured an authentication attempt caused by a typo (`\\DCo1` instead of `\\DC01`), enabling offline hash cracking and demonstrating the risk of legacy name-resolution fallbacks and weak credential hygiene.

---

## 2. Reconnaissance & Network Discovery

* **Host Network Inspection:** Ran `nmcli connection show "wired connection 1"` from `192.168.30.20`.
* **Discovered Infrastructure:**
  * **Domain Name:** `peytonlab.local`
  * **Default Gateway / Router:** `192.168.30.1`
  * **DNS & DHCP Server:** `192.169.10.10` *(note: verify whether this reflects an intentional subnet or a typo for `192.168.10.10`)*

---

## 3. Service Enumeration (`DC01`)

An `nmap` service version scan against the DNS/domain controller host identified the following open ports and services:

| Port / Protocol | Service | Notes / Security Relevance |
| :--- | :--- | :--- |
| `53/tcp` | `domain` (DNS) | Domain name resolution |
| `88/tcp` | `kerberos-sec` | Active Directory Kerberos authentication |
| `135/tcp` | `msrpc` | Microsoft RPC endpoint mapper |
| `139/tcp` | `netbios-ssn` | Legacy NetBIOS session service |
| `389/tcp` | `ldap` | Lightweight Directory Access Protocol |
| `445/tcp` | `microsoft-ds` | SMB over TCP |
| `464/tcp` | `kpasswd5` | Kerberos password change service |
| `593/tcp` | `ncacn_http` | Microsoft Windows RPC over HTTP 1.0 |
| `636/tcp` | `tcpwrapped` | LDAPS / wrapped TCP service |
| `3268/tcp` | `ldap` | Active Directory Global Catalog |

---

## 4. Findings & Exploitation Narrative

### Finding 1: Unauthenticated SMB & RPC Access Blocked (Hardened / Expected)
* **Observation:** Attempted unauthenticated SMB share enumeration using `smbclient -L //DC01 -p 139 -N` and tested RPC access with `rpcclient`.
* **Result:** `smbclient` established an initial connection but immediately failed with no access; `rpcclient` opened a session but returned `NT_STATUS_ACCESS_DENIED`.
* **Assessment:** Anonymous/null-session enumeration is properly restricted on these interfaces.

### Finding 2: NBT-NS / NetBIOS Poisoning via Typosquatting (`\\DCo1`)
* **Observation:** Ran **Responder** on the local segment to listen for broadcast/multicast name-resolution traffic. A user or automated process mistyped `\\DC01` as `\\DCo1`, triggering a name-resolution fallback.
* **Result:** Responder intercepted the connection attempt, captured the authentication hash, and allowed offline cracking of the captured credential material.
* **Impact:** An attacker on the segment can harvest authentication hashes from mistyped UNC paths and crack weak passwords to gain valid domain credentials.

---

## 5. Remediation Recommendations

* **Disable NetBIOS over TCP/IP & LLMNR:** Disable LLMNR via Group Policy (`Turn OFF Multicast Name Resolution`) and disable NetBIOS over TCP/IP on domain-joined hosts where legacy compatibility is not required.
* **Enforce Strong Passwords & MFA:** Enforce long, high-entropy passwords (14+ characters) and multi-factor authentication so captured hashes resist offline brute-force or dictionary cracking.
* **Enable SMB Signing & Extended Protection:** Require SMB signing across clients and servers to prevent relay attacks alongside hash capture.
* **Monitor Authentication Anomalies:** Alert on unusual NTLM/Kerberos authentication events, failed logons, and unexpected name-resolution traffic in centralized logs.
