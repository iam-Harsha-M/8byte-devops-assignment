# Implementation approach

The implementation starts with a  infrastructure, container image, CI pipeline and Kubernetes deployment. Security and operational controls are then added incrementally: Trivy scans, non-public RDS, health probes, HPA, monitoring and database backups.

The Terraform modules are intentionally small so resource ownership is easy to follow during review.
