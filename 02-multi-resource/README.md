### Topics Covered in Project 2

*   **Root and child modules:** Architecting reusable, standalone infrastructure templates in subdirectories called by a parent orchestrator.

*   **Module input variables:** Passing configurations and context flags dynamically from parent parameters down to nested child blocks.

*   **Module outputs:** Exposing internal resource configurations (like IPs or names) upward out of a child module for parent or terminal visibility.

*   **TLS provider:** Utilizing specialized utility blocks to programmatically generate secure, local cryptographic private and public keys.

*   **AWS Key Pair resource:** Automating public key registration inside the AWS console directly from local or dynamic data arrays.

*   **Resource references:** Binding infrastructure parts together by passing resource attribute properties cleanly into companion blocks.

*   **Implicit dependencies:** Allowing Terraform's configuration graph to automatically calculate and dictate the exact chronological resource build order.

*   **VPC data sources:** Querying read-only parameters from pre-existing target network architectures already established on the cloud platform.

*   **Security groups:** Building stateful virtual firewall boundary rules to handle ingress access allowances and egress packet flow controls.

*   **S3 resources:** Initializing scalable, decoupled cloud object storage points across completely distinct runtime environments.

*   **Local provider:** Persisting generated configuration state assets, keys, or data payload objects into the local system workspace path.

*   **State management:** Interacting with infrastructure state tracking engines using targeted CLI inspect commands like list, show, and output.