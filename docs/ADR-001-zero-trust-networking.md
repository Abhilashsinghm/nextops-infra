# ADR-001: Zero-Trust Networking & Secretless VM Access

- **Status:** Accepted
- **Date:** 2026-12-06
- **Owner:** Abhilash Singh

## Context

Initial infrastructure revisions exposed SSH (port 22) to `0.0.0.0/0` (`*`), attached public IPs to backend compute, enabled password authentication, and coupled the VM module directly to a single Key Vault name.

## Decision

1. **No Public SSH:** SSH (`22`) is restricted exclusively to `AzureBastionSubnet` (`10.0.4.0/26`).
2. **Private Backend Tier:** `BE-VM` has no public IP (`pip_key = null`) and accepts app traffic (`8000`) only from `FE-subnet` (`10.0.1.0/24`).
3. **SSH Key Authentication Default:** `disable_password_authentication = true` by default; SSH public key is passed securely at runtime rather than stored in code.
4. **Key Vault Hardening:** `rbac_authorization_enabled = true`, `purge_protection_enabled = true`, `soft_delete_retention_days = 90`, and `network_acls.default_action = "Deny"` with `AzureServices` bypass.
5. **Reusable Modules:** Modules receive resource IDs via explicit inputs and expose typed `variable.tf` + `output.tf` contracts.
