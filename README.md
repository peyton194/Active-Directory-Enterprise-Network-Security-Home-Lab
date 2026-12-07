# Active-Directory-Enterprise-Network-Security-Home-Lab
A virtualized enterprise cybersecurity lab implementing Active Directory, Windows Server administration, PowerShell automation, NIST SP 800-53 security controls, network segmentation, pfSense firewall policies, centralized logging, incident response, and internal/external penetration testing.
# Enterprise Active Directory & Zero Trust Security Lab

## Project Overview

This project involved designing, deploying, and securing a virtualized enterprise network environment to simulate real-world IT infrastructure and cybersecurity operations.

The lab was built using VMware Workstation and consisted of Windows Server, Windows 10 client machines, pfSense, and Kali Linux.

The environment implemented Active Directory domain services, centralized user management, Group Policy, PowerShell automation, network segmentation, firewall policies, centralized event logging, incident response, and penetration testing.

Security configurations and administrative practices were guided by NIST Special Publication 800-53 security controls and Zero Trust principles.

## Lab Architecture

### Virtual Infrastructure
- VMware Workstation virtualization environment
- Windows Server 2022 Domain Controller
- Windows 10 domain-joined workstation
- pfSense firewall and router
- Kali Linux penetration testing machine

### Network Architecture
- Separate server and workstation subnets
- pfSense routing between network segments
- Firewall rules restricting inter-subnet communication
- Windows Server DHCP configuration
- DHCP relay/forwarding through pfSense
- Network access restrictions based on security requirements

## Active Directory Administration

- Installed and configured Active Directory Domain Services.
- Created and configured an enterprise domain.
- Designed organizational units and department structures.
- Created department security groups for IT, Sales, Accounting, and Marketing.
- Configured user accounts and group memberships.
- Implemented administrative roles and delegated management.
- Configured Group Policy Objects to enforce workstation policies.
- Implemented role-based access to shared network resources.

## PowerShell Automation

Developed PowerShell scripts to automate administrative tasks:

- Bulk user account creation from CSV files.
- Automated organizational and group membership configuration.
- User onboarding and account management.
- Automated network drive mapping based on Active Directory group membership.
- Automated administrative configuration tasks.

## Group Policy & Resource Management

- Configured Group Policy Objects for domain users and computers.
- Created department-specific shared network drives.
- Configured startup/logon scripting for network drive mapping.
- Restricted access to shared resources based on security group membership.
- Implemented centralized policy management.

## Network Security & Zero Trust

- Deployed and configured pfSense as the network firewall and router.
- Created separate server and workstation network segments.
- Configured firewall policies to control traffic between subnets.
- Implemented least-privilege network access rules.
- Configured DHCP forwarding between network segments.
- Applied Zero Trust principles to network segmentation and access control.

## Centralized Logging & Incident Response

- Configured Windows security auditing.
- Implemented Windows Event Forwarding from client workstations to the server.
- Centralized security event collection and monitoring.
- Simulated suspicious account activity.
- Investigated forwarded security events.
- Identified the affected user account through log analysis.
- Implemented account lockout and containment procedures.
- Documented investigation and incident response activities.

## Penetration Testing & Security Assessment

Used Kali Linux to perform controlled security assessments against the isolated lab environment.

### External Network Assessment
- Conducted network discovery and service enumeration.
- Identified exposed services and potential attack surfaces.
- Evaluated network segmentation and firewall restrictions.

### Internal Network Assessment
- Conducted internal network reconnaissance.
- Evaluated Active Directory exposure.
- Assessed Kerberos authentication security.
- Performed Kerberoasting in the lab environment.
- Simulated NetBIOS/name-resolution poisoning.
- Evaluated the security implications of credential exposure and authentication weaknesses.

## NIST SP 800-53 Alignment

Applied relevant NIST SP 800-53 security control concepts, including:

- AC – Access Control
- IA – Identification and Authentication
- AU – Audit and Accountability
- CM – Configuration Management
- SC – System and Communications Protection
- IR – Incident Response

## Technologies & Tools

- Windows Server 2022
- Windows 10
- Active Directory
- Group Policy
- PowerShell
- VMware Workstation
- pfSense
- Kali Linux
- Nmap
- Responder
- Windows Event Viewer
- Windows Event Forwarding
- NIST SP 800-53

## Project Objectives

1. Build and administer a simulated enterprise Active Directory environment.
2. Automate administrative tasks using PowerShell.
3. Implement centralized identity and access management.
4. Apply network segmentation and Zero Trust security principles.
5. Centralize security logging and investigate suspicious activity.
6. Conduct controlled penetration testing to identify security weaknesses.
7. Document security configurations and map implemented controls to NIST guidance.
