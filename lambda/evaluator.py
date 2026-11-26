import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def lambda_handler(event, context):
    logger.info("Received event: %s", json.dumps(event))

    detail = event.get("detail", event)
    resource_id = detail.get("resourceId")

    if not resource_id:
        evaluation = detail.get("newEvaluationResult", {})
        resource_id = evaluation.get(
            "evaluationResultIdentifier", {}
        ).get("evaluationResultQualifier", {}).get("resourceId")

    if not resource_id:
        raise ValueError("Security group resource ID missing")

    result = {
        "SecurityGroupId": resource_id,
        "RuleName": detail.get("configRuleName", "restricted-ssh"),
        "ComplianceType": detail.get("newEvaluationResult", {}).get(
            "complianceType", "NON_COMPLIANT"
        ),
        "Action": "REMEDIATE_OPEN_SSH"
    }

    logger.info("Evaluation result: %s", json.dumps(result))
    return result
