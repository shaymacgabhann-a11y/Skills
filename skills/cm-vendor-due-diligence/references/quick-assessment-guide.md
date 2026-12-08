# Answering the default ControlMap Quick Assessment

ControlMap's default vendor Quick Assessment has five questions. A partner can edit the questionnaire, so match on the question text, not only the code. The answer labels are Yes, No, Partial and NA. Each label carries a risk weight that differs by question (for VQ-001 Yes is the high-risk answer; for the others No is), so pick the answer that is true, not the one that lowers the score.

## VQ-001: Does the vendor store personally identifiable information (PII) or protected health information (PHI)?

- **Yes** if the service holds any user, contact or customer personal data. Most SaaS that has user accounts does.
- **No** only if the vendor processes no personal data at all (rare; say what it handles instead).
- **NA** is for vendors that never receive the client's data, such as a hardware reseller with no portal.

Notes: what data it holds, where it is hosted, encryption in transit and at rest, which privacy laws the DPA covers, and whether a HIPAA BAA is available. If PHI is possible but no BAA is in place, say so.

## VQ-002: Is there a fully executed contract in place that includes appropriate confidentiality terms?

This asks about the client's actual contract, which public pages can't fully prove.

- **Yes** if the client has a signed agreement or order form with confidentiality terms, or the vendor's standard terms contain explicit confidentiality obligations toward the customer and the client has accepted them.
- **Partial** if the agreement is click-through terms plus a DPA, with no explicit confidentiality obligation toward the customer, or if you can't confirm the client accepted them.
- **No** if there is no agreement at all.

Notes: how the terms are accepted (section number), what the DPA covers, whether a confidentiality clause exists, and what to confirm with the client (their signed order form, or a mutual NDA).

## VQ-003: Did the vendor provide a SOC 2 audit report?

- **Yes** only if the client has the full SOC 2 Type II report in hand (or the vendor makes it available without conditions).
- **Partial** if only the SOC 3 is public and the SOC 2 is available under NDA, or if the only report is a SOC 2 Type I.
- **No** if there is no SOC report.
- **NA** for vendors that don't host or process the client's data.

Notes: auditor, report type, period, Trust Services Criteria, opinion and date, products in scope, carve-outs, and how to request the full report.

## VQ-004: Is the vendor certified for ISO 27001 or similar and relevant certifications?

- **Yes** if a current ISO 27001 certificate (or an equivalent, such as SOC 2 Type II, FedRAMP or C5) covers the service the client uses.
- **Partial** if the certificate has expired, the scope excludes the service in use, or certification is only claimed and you couldn't open the certificate.
- **No** if there is no certification or attestation.

Notes: standard and version, certificate number, certification body and accreditation, scope statement, and issue and expiry dates.

## VQ-005: Is an SLA in place if the vendor provides business-critical services?

- **Yes** if the terms or a published SLA commit to an uptime figure, with remedies such as service credits.
- **Partial** if there is an availability commitment with no figure or no remedy.
- **No** if the terms only promise "reasonable efforts", or disclaim availability.
- **NA** if the vendor is not business-critical for this client (check the vendor's tier).

Notes: quote the section that sets (or disclaims) availability, any mitigating evidence (SOC report covering Availability, public status page and incident history), and that an SLA can be raised as a contract term if the client needs one.

## When the evidence conflicts

Go with the primary document over the marketing page, and the newest document over an older one. Mention the conflict in the note, for example "The security page lists five Trust Services Criteria; the SOC 3 report covers Security, Availability and Confidentiality."
