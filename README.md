# Event-Driven Auto-Remediation and Observability System on AWS

## Project Overview
This project detects security group configurations that allow unrestricted inbound SSH access and automatically remediates them.

## AWS Services Used
- AWS Config: Detects security groups allowing public SSH access.
- Amazon EventBridge: Routes non-compliance events.
- Amazon SQS: Stores audit events.
- Amazon Kinesis Data Streams: Streams audit records.
- AWS Lambda: Evaluates incoming security events.
- AWS Step Functions: Orchestrates remediation.
- AWS Systems Manager Automation: Removes unrestricted SSH access.
- Amazon SNS: Sends remediation notifications.
- Amazon CloudWatch: Provides logs, metrics, and alarms.
- AWS X-Ray: Provides distributed tracing.

## Remediation Workflow
1. AWS Config detects a non-compliant security group.
2. EventBridge receives the compliance change event.
3. EventBridge sends the event to SQS, Kinesis, and Step Functions.
4. Lambda evaluates the event and identifies the security group.
5. Step Functions starts Systems Manager Automation.
6. Systems Manager removes public inbound SSH access.
7. Step Functions publishes an SNS notification.
8. CloudWatch and X-Ray support monitoring and troubleshooting.

## Test Results
The final end-to-end execution completed successfully.
- Lambda evaluation: Success
- Systems Manager remediation: Success
- SSH removal: Success
- SNS publish: Success

## Region
eu-west-2 (London)

## Main Project Files
- lambda/evaluator.py
- lambda/evaluator.zip
- step-functions/capstone-remediation-workflow.json
- config-recorder.json
- config-trust-policy.json
- config-bucket-policy.json
