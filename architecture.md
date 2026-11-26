# AWS Event-Driven Auto-Remediation Architecture

```mermaid
flowchart TD
    A[AWS Config] --> B[Amazon EventBridge]
    B --> C[Amazon SQS Audit Queue]
    B --> D[Amazon Kinesis Data Stream]
    B --> E[AWS Step Functions]
    E --> F[AWS Lambda Evaluator]
    F --> E
    E --> G[Systems Manager Automation]
    G --> H[EC2 Security Group Remediation]
    E --> I[Amazon SNS Notification]
    J[Amazon CloudWatch] -. Monitoring and Logs .-> F
    J -. Monitoring .-> E
    K[AWS X-Ray] -. Tracing .-> F




```
