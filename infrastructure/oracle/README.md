# OCI Always Free provisioning
Use the existing Free Tier tenancy in its home region. Do not upgrade, create a paid shape or rely on promotional credits.

- Shape: VM.Standard.A1.Flex, 2 OCPUs, 12 GB RAM (aggregate across all A1 instances).
- Ubuntu 24.04 LTS ARM64, if available.
- Boot disk: 100 GB, subject to aggregate 200 GB free block storage allowance and console verification.
- SSH: upload an existing public key or generate a key pair locally; retain the private key outside Git.
- Network: SSH only from a trusted source IP; no public browser, inference or Docker ports. Outbound HTTPS for updates and model downloads.
- Inspect the Always Free label and cost estimate before creating. If capacity is unavailable, stop and retry in an eligible availability domain. Do not substitute a paid instance.

After creation, confirm instance state RUNNING and check the billing subscription, region, shape, RAM and boot volume in the console. Record non-sensitive deployment details privately. A private SSH key or approved authenticated management connection is necessary to administer the VM.

Oracle documentation: https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm

Free instances can be reclaimed under Oracle's idle policy. Back up runtime data independently and keep source in Git.
