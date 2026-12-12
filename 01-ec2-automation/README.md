### 📚 Topics Covered in Project 1

*   **Terraform project structure:** Organizing configuration files (like `main.tf`, `variables.tf`, and `outputs.tf`) systematically within a working directory.

*   **HCL syntax:** Writing clean, human-readable code using HashiCorp Configuration Language declarations, arguments, and blocks.

*   **Providers:** Configuring plugins (such as the AWS Provider) that allow Terraform to interact with external cloud APIs.

*   **Version constraints:** Pinning specific versions of Terraform and providers to prevent breaking changes during updates.

*   **Resources:** Declaring the foundational infrastructure components to be managed, such as `aws_instance` or `aws_security_group`.

*   **Variables:** Creating reusable input parameters to make configurations flexible, dynamic, and easy to customize without editing core code.

*   **Data types:** Defining strict constraints on variable types, including primitive types (strings, numbers, booleans) and structural types.

*   **Variable validation:** Writing custom validation rules inside variables to intercept invalid input formats before execution.

*   **Outputs:** Exposing specific deployment data (like instance public IPs) directly to the CLI terminal once an infrastructure build finishes.

*   **Data sources:** Fetching dynamic, read-only data from existing infrastructure configurations outside Terraform (like grabbing the latest Ubuntu AMI ID).

*   **Locals:** Assigning temporary expressions or configurations to a local name to eliminate redundant code repetition.

*   **Functions:** Utilizing built-in logic helpers (like string manipulation, mathematical calculations, and encoding) to format values dynamically.

*   **Resource references:** Linking resource parameters together by referencing properties of other blocks using the dot notation (`resource_type.name.attribute`).

*   **Implicit dependencies:** Letting Terraform naturally determine the exact order of resource creation based on internal resource references.

*   **User data:** Injecting automated initialization shell scripts into an EC2 instance to configure settings or install software like Nginx on startup.

*   **AWS security groups:** Configuring virtual stateful firewalls to control inbound and outbound traffic for network access control.