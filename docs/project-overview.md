# Enterprise Active Directory & Network Security Lab

## 1. Project Overview

Designed and implemented a virtualized enterprise Active Directory environment to demonstrate Windows domain administration, identity and access management, network segmentation, security hardening, centralized logging, and security monitoring.

The environment uses VMware Workstation, Windows Server 2022, Windows 10, pfSense, and Kali Linux. Selected security practices were based on NIST SP 800-53 guidance, emphasizing least privilege, access control, network isolation, and security monitoring.

### Technologies

- VMware Workstation
- Windows Server 2022
- Windows 10
- Active Directory Domain Services (AD DS)
- Group Policy
- PowerShell
- pfSense
- Kali Linux
- Windows Event Forwarding (WEF)
- Windows Event Collector (WEC)
- NIST SP 800-53

## 2. Network Architecture & Segmentation

Designed the virtual network using separate server and client subnets, with pfSense providing routing and firewall enforcement.

### Network Configuration

| Component | Network / IP |
|---|---|
| pfSense WAN | VMnet8 NAT — `192.168.109.133` |
| pfSense Server LAN | VMnet3 — `192.168.10.1` |
| Windows Server 2022 | `192.168.10.10` |
| pfSense Client LAN | VMnet4 — `192.168.20.1` |
| Windows 10 Client | DHCP: `192.168.20.100–200` |
| Kali – External Testing | Separate VMware NAT |
| Kali – Internal Testing | VMnet4 — client subnet |

### Network Implementation

- Configured pfSense with WAN, server, and client interfaces.
- Isolated domain infrastructure and workstations into separate subnets.
- Configured inter-subnet routing and firewall rules to control network communication.
- Configured DHCP relay to forward client requests to the Windows Server DHCP service.
- Configured the domain controller as the DNS server for domain clients.
- Used separate Kali Linux network configurations for internal and external-perspective security testing.

See `diagrams/network-architecture.drawio` for the network topology.

## 3. Active Directory & Identity Management

Configured Windows Server 2022 as the domain controller for `peytonlab.local`, providing centralized authentication, DNS, DHCP, and domain administration.

### Organizational Unit Structure

```text
peytonlab.local
└── Company
    ├── Company Users
    ├── Company Computers
    └── Company Groups
```

### User and Group Administration

- Created department-based security groups for IT, Sales, Accounting, and Marketing.
- Organized users, computers, and groups into dedicated organizational units.
- Configured group memberships and manager roles.
- Implemented group-based access permissions for department resources.
- Used Group Policy to centrally manage workstation and user configurations.

### PowerShell Automation

Developed PowerShell scripts to automate:

- Active Directory user creation from CSV files.
- Department group assignment.
- Account provisioning and onboarding.
- Network drive mapping based on group membership.

### Group Policy

Configured domain policies to manage security and workstation settings, including account lockout policies, security auditing, and user configurations.

## 4. Security Implementation & NIST SP 800-53 Mapping

Applied selected security practices informed by NIST SP 800-53 to strengthen identity management, access control, authentication, and auditing.

| NIST Control | Objective | Lab Implementation |
|---|---|---|
| AC-2 | Account Management | Automated user creation and account administration |
| AC-3 | Access Enforcement | Group-based shared folder permissions |
| AC-6 | Least Privilege | Department-based permissions and restricted administrative access |
| AC-7 | Unsuccessful Logon Attempts | Account lockout after five failed attempts |
| IA-2 | Identification and Authentication | Active Directory domain authentication |
| AU-2 | Event Logging | Enabled Windows security auditing |
| AU-6 | Audit Review | Reviewed security logs during investigations |
| AU-12 | Audit Record Generation | Configured auditing for selected security events |

These implementations demonstrate selected control practices and do not represent a full NIST compliance assessment.

### Access Control and Security

- Implemented department-based access control using Active Directory security groups.
- Configured shared folders with appropriate share and NTFS permissions.
- Automated network drive mapping according to group membership.
- Configured account lockout policies and security auditing through Group Policy.
- Applied network segmentation and pfSense firewall rules to restrict unnecessary communication.

## 5. Centralized Logging & Security Monitoring

Configured Windows Event Forwarding (WEF) and Windows Event Collector (WEC) to centralize workstation event logs on the domain controller.

### Logging Implementation

- Configured the Windows Server as the event collector.
- Configured domain workstations to forward selected event logs.
- Enabled auditing for authentication, account management, and logon activity.
- Verified that workstation events were received by the centralized collector.

### Monitored Windows Security Events

| Event ID | Description |
|---|---|
| 4624 | Successful logon |
| 4625 | Failed logon |
| 4720 | User account created |
| 4740 | Account locked out |
| 4728 | Member added to a security-enabled global group |

Centralized logging provides visibility into workstation activity and supports security investigations and incident response.

## 6. Project Outcomes

This project provided hands-on experience designing and administering a virtualized Windows enterprise environment while implementing security principles involving identity management, least privilege, network segmentation, security monitoring, and automation.

Key accomplishments included:

- Building a segmented virtual enterprise network using VMware and pfSense.
- Deploying and administering a Windows Server Active Directory domain.
- Implementing department-based access control and Group Policy.
- Automating account provisioning and network drive mapping with PowerShell.
- Applying selected NIST SP 800-53 security control practices.
- Configuring centralized Windows event collection.
- Establishing a lab environment for internal and external security assessments.
