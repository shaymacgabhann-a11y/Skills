# Worked example: ScalePad as the vendor (December 8, 2026)

A full run of this skill against an MSP client's ControlMap vendor record for ScalePad. The facts below were true on that date; re-check them before reusing any.

## Documents found

| Document | URL | Read? |
| --- | --- | --- |
| Security & Compliance page | https://www.scalepad.com/security | Yes |
| SOC 3 report | https://cdn.sanity.io/files/rss1jlb9/production/50f4890e5801807e4c91e4ca0da66a5f7d32539e.pdf | Yes |
| ISO/IEC 27001 certificate | https://cdn.sanity.io/files/rss1jlb9/production/84c07fe18c81d7fc6acce70214cbaae99214d04e.pdf | Yes |
| Product security whitepaper | https://www.scalepad.com/security/scalepad-product-security-whitepaper.pdf | No: would not render as text, so linked but not cited |
| Terms of Service | https://www.scalepad.com/terms | Yes |
| Data Processing Addendum | https://www.scalepad.com/dpa | Yes |
| Privacy Policy | https://www.scalepad.com/privacy | Yes |
| Sub-processors list | https://scalepad.com/privacy/thirdparties-subprocessors | No: redirects to a JavaScript-rendered trust portal |
| Status page | https://status.scalepad.com/ | Yes |

The SOC 3 and ISO PDFs are hosted on a CDN, but they are linked from the vendor's own security page.

## Facts extracted

- **SOC 3:** auditor Accedere Inc. (CPA firm), period April 1 2025 to March 31 2026, Trust Services Criteria Security, Availability and Confidentiality, unmodified opinion dated April 27 2026. In scope: Lifecycle Manager, Backup Radar, ControlMap, Lifecycle Insights, Quoter and ScalePad Hub. Hosting on AWS with Azure and GCP services; those subservice organizations are carved out. The security page claimed all five criteria for the SOC 2; the SOC 3 lists three, so the notes went with the report.
- **SOC 2 Type II:** exists, shared only under a signed NDA through the vendor's partner team.
- **ISO/IEC 27001:2022:** certificate 9191510-01, Accedere Inc. (IAS accredited, MSCB-255), ISMS scope covers development, maintenance and operation of the ScalePad SaaS application. Certified since April 14 2023; current certificate issued April 13 2026, expires April 12 2029.
- **Terms of Service:** click-through acceptance (section 1.1), incorporates the Privacy Policy and DPA (section 1.3). Section 6.2 promises only "reasonable efforts" toward 24/7 availability and disclaims liability for interruptions. No uptime figure or service credits. No explicit confidentiality obligation toward the customer found.
- **DPA:** covers GDPR, UK GDPR, PIPEDA, Quebec Law 25, CCPA/CPRA; EU SCCs Module Two; breach notification "promptly" with no hour figure; HIPAA BAA on request only.

## Answers given

| Question | Before | After | Basis |
| --- | --- | --- | --- |
| VQ-001 PII/PHI | Yes | Yes | Holds contact and IT data; encryption in transit and at rest per SOC 3; BAA only on request |
| VQ-002 Executed contract with confidentiality | No | Partial | Click-through terms plus DPA; no customer confidentiality clause; confirm acceptance or get an NDA |
| VQ-003 SOC 2 provided | Partial | Partial | Only SOC 3 public; request SOC 2 under NDA to reach Yes |
| VQ-004 ISO 27001 | not answered | Yes | Current 27001:2022 certificate, expires 2029 |
| VQ-005 SLA | not answered | No | Terms section 6.2 "reasonable efforts" only; status page and SOC Availability noted as mitigations |

Quick Assessment risk score went from 2.67 to 2.2 (Moderate).

## Example note (VQ-004)

> ISO/IEC 27001:2022 certified. Certificate No. 9191510-01 issued by Accedere Inc. (IAS-accredited, MSCB-255). Scope: ISMS for the development, maintenance and operation of the ScalePad SaaS application, per Statement of Applicability v2.1 (Mar 14 2025). Certified since Apr 14 2023; current cycle issued Apr 13 2026, expires Apr 12 2029, subject to annual surveillance audits. Source: certificate PDF linked on scalepad.com/security.
