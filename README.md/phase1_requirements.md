
# Phase 1 — Requirements & Design (CIB Governance on Lake Formation)

## 0) Scope & Assumptions
- **Scope:** CIB datasets (client, accounts/portfolios, investment transactions, market data, risk metrics, compliance logs, reference data) governed by AWS Lake Formation + Glue Catalog + S3 lakehouse (bronze/silver/gold).
- **Regions:** EMEA, APAC, NA, LATAM.  
  **Restrictions:** Luxembourg (LUX), Indonesia (IDN), Malaysia (MYS) = **high restriction**.  
  **Residency:** India (IND) data must be stored/processed in **ap-south-1** only.
- **Principles:** Least privilege, tag-based access control (LF-Tags), column-level PII protection, row-level filters for restricted countries, deterministic naming & tagging, encryption everywhere.

## 1) Personas → IAM Roles → Purpose
| Persona | IAM Role (example) | Purpose | Default Data Scope |
|---|---|---|---|
| **Data Analyst** | `LF-DataAnalystRole` | BI/analytics on curated data | **Gold**, no PII, global only |
| **Data Scientist** | `LF-DataScientistRole` | Modeling & analysis | **Silver/Gold**, no PII by default, global only |
| **AI Engineer** | `LF-AIEngineerRole` | Feature engineering, model infra | **Silver**, no PII by default, global only |
| **Trader** | `LF-TraderRole` | Desk analytics (trades + market data) | **Gold**, desk/region scoped, no PII |
| **Risk Analyst** | `LF-RiskAnalystRole` | Risk reporting (VaR, exposure) | **Gold**, no PII |
| **Compliance Officer** | `LF-ComplianceRole` | Surveillance, KYC, audit | **Silver/Gold**, can access **restricted** & **PII** |
| **Data Engineer** | `LF-DataEngineerRole` | Build/operate ingestion & ETL | **Bronze/Silver**, CREATE/ALTER, limited read Gold |
| **Data Steward** | `LF-DataStewardRole` | Tagging, quality, governance | All metadata, selective data read |
| **Auditor** | `LF-AuditorRole` | Oversight, validation | DESCRIBE on all, SELECT on logs |

## 2) Dataset Inventory & Attributes (authoritative)
(Refer to the detailed dataset descriptions provided in the main design document — includes Client Master, Accounts & Portfolios, Investment Transactions, Market Data, Risk Metrics, Compliance Logs, Reference Data with PII column identification.)

## 3) Data Zones & Physical Layout
- Bronze, Silver, Gold prefixes
- India-only storage in ap-south-1 for IND datasets

## 4) Naming & Tagging Standards
(Defined resource naming convention, AWS tags, LF-Tag taxonomy with keys & values.)

## 5) LF‑Tag Taxonomy
(Zone, domain, sensitivity, pii, regulation, region, country, residency, restriction — with default mappings per dataset.)

## 6) Compliance Mapping
(SOX, FINRA/MiFID, GDPR, PCI, Basel requirements per dataset type.)

## 7) RBAC Model
(Table/column/row-level permissions for each persona, including residency and restriction enforcement.)

## 8) Partitioning & Table Standards
(Time, region/country partitions, naming conventions.)

## 9) Security Baselines
(S3, IAM, network, secrets management, Terraform state security.)

## 10) Retention & Lifecycle
(Zone-specific retention policies, Glacier transitions.)

## 11) Data Quality SLAs
(Dataset-specific quality rules and failure handling.)

## 12) Observability & Auditability
(CloudTrail, LF logs, Glue job metrics, Athena query logs, quarterly access reviews.)

## 13) Deliverables (Phase 1 sign‑off)
- Personas & IAM roles mapping
- Dataset inventory & attributes
- LF-Tag taxonomy
- RBAC model
- Naming/tagging/partitioning standards
- Compliance matrix
- Security & retention policies
- Data quality SLAs
