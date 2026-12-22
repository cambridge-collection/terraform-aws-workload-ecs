mock_provider "aws" {
  mock_data "aws_iam_policy_document" {
    defaults = {
      json = "{\"Version\":\"2012-10-17\",\"Statement\":[]}"
    }
  }

  mock_resource "aws_ecs_service" {
    defaults = {
      arn = "arn:aws:ecs:eu-west-1:123456789012:service/test-cluster/test-service"
    }
  }

  mock_resource "aws_ecs_task_definition" {
    defaults = {
      arn = "arn:aws:ecs:eu-west-1:123456789012:task-definition/test:1"
    }
  }

  mock_resource "aws_iam_policy" {
    defaults = {
      arn = "arn:aws:iam::123456789012:policy/test"
    }
  }

  mock_resource "aws_iam_role" {
    defaults = {
      arn = "arn:aws:iam::123456789012:role/test"
    }
  }
}

mock_provider "aws" {
  alias = "us-east-1"
}

variables {
  name_prefix                        = "test"
  account_id                         = "123456789012"
  domain_name                        = "test.example.com"
  vpc_id                             = "vpc-0123456789abcdef0"
  alb_arn                            = "arn:aws:elasticloadbalancing:eu-west-1:123456789012:loadbalancer/app/test/1234567890abcdef"
  cloudfront_waf_acl_arn             = "arn:aws:wafv2:us-east-1:123456789012:global/webacl/test/00000000-0000-0000-0000-000000000000"
  ecs_cluster_arn                    = "arn:aws:ecs:eu-west-1:123456789012:cluster/test-cluster"
  ecs_service_container_name         = "test"
  ecs_service_container_port         = 8080
  ecs_task_def_container_definitions = "[]"
  alb_listener_arn                   = "arn:aws:elasticloadbalancing:eu-west-1:123456789012:listener/app/test/1234567890abcdef/1234567890abcdef"
  cloudwatch_log_group_arn           = "arn:aws:logs:eu-west-1:123456789012:log-group:test"
  alb_target_group_port              = 8080
  route53_zone_id                    = "Z1234567890ABC"
  asg_name                           = "test"
  asg_security_group_id              = "sg-0123456789abcdef0"
  alb_security_group_id              = "sg-0123456789abcdef1"

  allow_public_access            = false
  cloudfront_distribution_create = false
}

run "notifications_disabled_by_default" {
  command = plan

  assert {
    condition     = length(aws_cloudwatch_event_rule.ecs_service_deployment_failed) == 0
    error_message = "No EventBridge rule should be created when the SNS topic ARN is null."
  }

  assert {
    condition     = length(aws_cloudwatch_event_target.ecs_service_deployment_failed) == 0
    error_message = "No EventBridge target should be created when the SNS topic ARN is null."
  }
}

run "notifications_require_topic_arn" {
  command = plan

  variables {
    ecs_service_deployment_failure_notifications_enabled = true
  }

  expect_failures = [
    aws_cloudwatch_event_target.ecs_service_deployment_failed,
  ]
}

run "notifications_enabled" {
  command = apply

  variables {
    ecs_service_deployment_failure_notifications_enabled = true
    ecs_service_deployment_failure_sns_topic_arn         = "arn:aws:sns:eu-west-1:123456789012:ecs-deployment-failures"
  }

  assert {
    condition     = length(aws_cloudwatch_event_rule.ecs_service_deployment_failed) == 1
    error_message = "One EventBridge rule should be created when an SNS topic ARN is supplied."
  }

  assert {
    condition     = length(aws_cloudwatch_event_target.ecs_service_deployment_failed) == 1
    error_message = "One EventBridge target should be created when an SNS topic ARN is supplied."
  }

  assert {
    condition = jsondecode(aws_cloudwatch_event_rule.ecs_service_deployment_failed[0].event_pattern) == {
      source      = ["aws.ecs"]
      detail-type = ["ECS Deployment State Change"]
      resources   = ["arn:aws:ecs:eu-west-1:123456789012:service/test-cluster/test-service"]
      detail = {
        eventName = ["SERVICE_DEPLOYMENT_FAILED"]
      }
    }
    error_message = "The EventBridge rule should match only deployment failures for this ECS service ARN."
  }

  assert {
    condition     = aws_cloudwatch_event_target.ecs_service_deployment_failed[0].arn == "arn:aws:sns:eu-west-1:123456789012:ecs-deployment-failures"
    error_message = "The EventBridge target should use the supplied SNS topic ARN."
  }

  assert {
    condition = (
      aws_cloudwatch_event_target.ecs_service_deployment_failed[0].input_transformer[0].input_paths["deployment_id"] == "$.detail.deploymentId" &&
      aws_cloudwatch_event_target.ecs_service_deployment_failed[0].input_transformer[0].input_paths["reason"] == "$.detail.reason"
    )
    error_message = "The input transformer should extract the deployment ID and failure reason."
  }

  assert {
    condition     = jsondecode(aws_cloudwatch_event_target.ecs_service_deployment_failed[0].input_transformer[0].input_template).text == "ECS deployment failed for test-service\nDeployment: <deployment_id>\nReason: <reason>"
    error_message = "The notification should include the service name, deployment ID and failure reason."
  }
}
