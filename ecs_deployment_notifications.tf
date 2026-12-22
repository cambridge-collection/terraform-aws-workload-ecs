resource "aws_cloudwatch_event_rule" "ecs_service_deployment_failed" {
  count = var.ecs_service_deployment_failure_notifications_enabled ? 1 : 0

  name        = substr("${var.name_prefix}-deployment-failed", 0, 64)
  description = "Notify when the ${aws_ecs_service.this.name} ECS service deployment fails"

  event_pattern = jsonencode({
    source      = ["aws.ecs"]
    detail-type = ["ECS Deployment State Change"]
    resources   = [aws_ecs_service.this.arn]
    detail = {
      eventName = ["SERVICE_DEPLOYMENT_FAILED"]
    }
  })
}

resource "aws_cloudwatch_event_target" "ecs_service_deployment_failed" {
  count = var.ecs_service_deployment_failure_notifications_enabled ? 1 : 0

  rule      = aws_cloudwatch_event_rule.ecs_service_deployment_failed[0].name
  target_id = "sns"
  arn       = var.ecs_service_deployment_failure_sns_topic_arn

  input_transformer {
    input_paths = {
      deployment_id = "$.detail.deploymentId"
      reason        = "$.detail.reason"
    }

    input_template = jsonencode({
      text = "ECS deployment failed for ${aws_ecs_service.this.name}\nDeployment: <deployment_id>\nReason: <reason>"
    })
  }

  lifecycle {
    precondition {
      condition     = var.ecs_service_deployment_failure_sns_topic_arn != null
      error_message = "The ecs_service_deployment_failure_sns_topic_arn input must be provided when ecs_service_deployment_failure_notifications_enabled is true."
    }
  }
}
