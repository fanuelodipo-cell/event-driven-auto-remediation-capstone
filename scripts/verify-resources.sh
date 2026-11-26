#!/bin/bash
set -e

export AWS_REGION=eu-west-2
export AWS_DEFAULT_REGION=eu-west-2
export AWS_PAGER=""

echo "Checking AWS Config rule..."
aws configservice describe-config-rules --config-rule-names restricted-ssh --query 'ConfigRules[0].ConfigRuleName' --output text

echo "Checking EventBridge rule..."
aws events describe-rule --name capstone-ssh-noncompliance --query 'State' --output text

echo "Checking Lambda function..."
aws lambda get-function-configuration --function-name capstone-security-evaluator --query 'State' --output text

echo "Checking Step Functions state machine..."
aws stepfunctions describe-state-machine --state-machine-arn arn:aws:states:eu-west-2:325657596892:stateMachine:capstone-security-remediation --query 'status' --output text

echo "Checking SNS topic..."
aws sns get-topic-attributes --topic-arn arn:aws:sns:eu-west-2:325657596892:capstone-remediation-notifications --query 'Attributes.TopicArn' --output text

echo "Verification checks completed."
