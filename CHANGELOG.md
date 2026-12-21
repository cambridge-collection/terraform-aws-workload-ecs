# Changelog

All notable changes to this project will be documented in this file. See
[Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## [4.8.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.7.0...v4.8.0) (2026-12-21)


### Features

* **ecs:** notify SNS when deployments fail ([e996168](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/e996168744329faffb9662f766b05a1e4e39c64d))

## [4.7.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.6.1...v4.7.0) (2026-12-18)


### Features

* **ecs:** support ordered placement strategy on the ECS service ([5fff866](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/5fff86613b34485dad2a368139403339df8b5b52))

## [4.6.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.6.0...v4.6.1) (2026-12-03)


### Bug Fixes

* **route53:** skip CloudFront alias when no distribution is created ([7610118](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/76101183ffb3136d93c64d303d96637ce4ec1520))

## [4.6.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.5.0...v4.6.0) (2026-11-30)


### Features

* **ecs:** allow disabling the existing-EFS ASG egress rule ([07ea2d2](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/07ea2d29d087f3421d39e4c937957513768e5793))

## [4.5.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.4.1...v4.5.0) (2026-11-26)


### Features

* **ecs:** add deployment circuit breaker and health check grace period ([99a8a16](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/99a8a16447acf336bd63b96e85a49cab460f5059))


### Bug Fixes

* **ecs:** allow health check grace period without a load balancer ([58dd766](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/58dd76610c975c7425bb28eb4b09cbb2f8faec72))
* **ecs:** validate health check grace period as integer ([db3d749](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/db3d7490d5c4a035bccdc71353baa5f6ccb335f2))

## [4.4.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.4.0...v4.4.1) (2026-10-19)


### Bug Fixes

* Add alternative_domain_names to certificate SAN ([0c3d15f](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/0c3d15f79aca284a4dc8e8d567eeb1e8998705f3))

## [4.4.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.3.1...v4.4.0) (2026-05-11)


### Features

* **cloudfront:** add opt-in VPC origin support ([834be6e](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/834be6e47e5a39d6e62c0485cf1f5faa7d51168c))

## [4.3.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.3.0...v4.3.1) (2025-06-30)


### Bug Fixes

* **outputs:** Fix logic on output cloudfront_distribution_id ([4ef5e5e](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/4ef5e5e041fbf16276b5f0646c2b4e61e9eb40ea))

## [4.3.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.2.1...v4.3.0) (2025-06-27)


### Features

* **cloudfront:** Add optional origin, ordered_cache_behaviour and error pages ([276c578](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/276c57820a0539f899f2ebd431fdf1a3f016a794))

## [4.2.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.2.0...v4.2.1) (2025-06-27)


### Bug Fixes

* **outputs:** Outputs updated to include conditional logic ([eec70c7](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/eec70c7ff0198f2aeeba198304cef0b29348e1f9))

## [4.2.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.1.0...v4.2.0) (2025-06-26)


### Features

* **outputs:** Add cloudwatch_log_group_arn output ([1f47b04](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/1f47b04f13946df12d9ce113dae1b3cfe506feb5))
* **outputs:** Add module outputs ([7c72df8](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/7c72df8143fe3f8ce80bdadc90f9d9c0ababc887))

## [4.1.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v4.0.0...v4.1.0) (2025-06-13)


### Features

* **cloudfront:** Update condition on CloudFront Distribution ([4e28d5c](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/4e28d5c0255a769926d1d44a0e78bb7de8f67e1c))

## [4.0.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.6.0...v4.0.0) (2025-06-12)


### ⚠ BREAKING CHANGES

* **ecs:** Rename ecs_service_capacity_provider_tasks input
variable to ecs_service_capacity_provider_strategy_base
* **vpc:** Input variable has been replaced

### Features

* **cloudmap:** Add outputs for Cloud Map service discovery ([018168a](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/018168a2d09f49fb0700df7daacad5e063b72b56))
* **cloudmap:** Remove data.external.route53_a_record and update private_access_host output ([105e222](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/105e222cea4589bdc23b999f4f08d2c2f7a98ec1))
* **ecs:** Add appautoscaling.tf adding a scaling policy to the ECS service ([7e0bdcf](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/7e0bdcfc31a7998a2627918223acaab79fd308e1))
* **ecs:** Add precondition to aws_ecs_service.this for awsvpc network mode ([f794968](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/f7949681cb21afadb0f09ab26a1d129ed2286c3f))
* **ecs:** Add second dynamic volume block on ECS task definition ([b8c1b57](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/b8c1b579097dd814e841552479646e970b9cfe50))
* **ecs:** Allow number of tasks to be configured in service ([37e2801](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/37e2801b65d296af558edd5853fe9b22f49fe2ec))
* **ecs:** Remove ecs_service_resource_id local variable ([be1001d](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/be1001dbf7287422d361615bbe847f03cde04938))
* **ecs:** Set values in aws_appautoscaling_policy.this using variables ([2fd1d88](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/2fd1d8843fc475627fd28934888ae3e5d6d00031))
* **ecs:** Update ECS service scaling ([c04d793](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c04d793919ada370b747f8178212c8d0881285c8))
* **iam:** Add task execution permissions for secrets manager ([f2eaea7](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/f2eaea7a2328e35dc4f4166abb975c5145427ebc))
* **lb:** Add condition to aws_lb_listener_rule.this resource ([1a7663e](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/1a7663e5b168c96d1e43f75ed479279bda2cf4d4))
* Make CloudFront distribution conditional ([2a3de76](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/2a3de76c434828b89280121be0f0f364eedc10bf))
* **outputs:** Add ecs_service_id output ([a1216ca](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/a1216caeddc57cac8443cc34b90f26a1e6dc9b44))
* **route53:** Add switch to turn off CloudFront alias record ([5539184](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/553918422dbfdbbd23276283e1e8a724c8c81e44))
* **vpc:** Remove aws_security_group_rule.asg_ingress_private_access resource ([2995c6f](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/2995c6f5db7fefaaeef0b14a7fc435baca752940))
* **vpc:** Update aws_security_group_rule.private_access_egress ([5b63a69](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/5b63a690403ddbe1618d711e2987c5c11098aa65))


### Bug Fixes

* **ecs:** Add compact to security_groups argument for aws_ecs_service.this ([e5b2891](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/e5b2891aa0933a5b605b2ded8199ab07a672de0e))
* **outputs:** Fix outputs to use correct conditions ([c50a0cc](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c50a0cc3ccb5f248cb0cdeec31317d86d106bc4a))
* **outputs:** Use local.domain_name in domain_name and link outputs ([4388498](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/438849895c002158ceb66d89bf68982da4d9ab8a))

## [3.6.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.5.0...v3.6.0) (2025-01-22)


### Features

* **cloudfront:** Enable CloudFront access logging ([2e63ef9](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/2e63ef9700dc6997a01d53904aa034a8979b79bf))

## [3.5.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.4.0...v3.5.0) (2025-01-17)


### Features

* **ecs:** Add configure_at_launch argument to volume block of aws_ecs_task_definition.this ([502e557](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/502e5578d181aa52a3b3929c9f928bbb11bee952))
* **efs:** Add ability to set EFS throughput mode ([557cdf9](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/557cdf961c7ae8b402c90258503ec82530e78387))

## [3.4.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.3.2...v3.4.0) (2024-10-31)


### Features

* Adding a variable to support response events for cloudfront functions ([deb5527](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/deb552799f7c72ef181060eb4f93da562f1c4ddc))

## [3.3.2](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.3.1...v3.3.2) (2024-10-10)


### Bug Fixes

* **cloudfront:** Allow origin read timeout to be set using input ([f9c2879](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/f9c28798a020d43eb503865b4bcc3e88c836e8f7))

## [3.3.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.3.0...v3.3.1) (2024-10-10)


### Bug Fixes

* **tf:** Remove provider version limits in terraform.tf ([fdb038e](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/fdb038ec8c74018428f249c9b2774f8779cf689e))

## [3.3.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.2.1...v3.3.0) (2024-10-08)


### Features

* **cloudfront:** Add ability to use a CloudFront Function ([3bdd2c7](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/3bdd2c713c841af8146263f390a6246d3efc48d7))

## [3.2.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.2.0...v3.2.1) (2024-10-04)


### Bug Fixes

* Allow additional domain names ([56bd7c1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/56bd7c1d1a6dc7ac5fd6590ba49c4023406d8a9d))

## [3.2.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.1.0...v3.2.0) (2024-10-02)


### Features

* **acm:** Allow use of existing certificate ([29320a9](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/29320a965c43e56c054c40ae23ac81e6cd0af9de))

## [3.1.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v3.0.0...v3.1.0) (2024-09-26)


### Features

* **iam:** Allow additional IAM policies to be attached to ECS tasks ([7757d29](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/7757d29e42ad7842cebbecc72f74beec50ea6ca2))

## [3.0.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.5.1...v3.0.0) (2024-09-05)


### ⚠ BREAKING CHANGES

* **efs:** Input variable use_efs_persistence replaced with
efs_create_filesystem

### Features

* **efs:** Add aws_efs_access_point.other ([88d4441](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/88d4441dc51973221f266c7fd7dbab91aa0df619))
* **efs:** Allow alternate EFS file system to be passed in ([1a8d930](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/1a8d930150fb73c3c191d4ce3b83aa1717af8cdc))
* **security:** Add security group rule for existing EFS ([ca39975](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/ca399753ceb732a8bf4c905a68b47a5c40452f04))


### Bug Fixes

* **datasync:** Amend condition on datasync resources and add depends_on block ([9f9c828](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/9f9c82843b4e96396e5555a1555c56d70b931693))
* **efs:** Fix invalid count argument error ([22ee979](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/22ee979609e48f612dc059cc91ebee6e12c5f00d))
* **efs:** Fix invalid index error with EFS mount ([f1e5f60](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/f1e5f6092162acb8903978b0c1378e6f39b2cd75))
* **iam:** Update condition on EFS statement in ECS task policy ([79cf697](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/79cf69701f37b9e0a49ea7611a5b89ceae34ae62))

## [2.5.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.5.0...v2.5.1) (2024-09-05)


### Bug Fixes

* **datasync:** Add dynamic includes block to aws_datasync_task.s3_to_efs ([3f84a8b](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/3f84a8b35a3b5c8395b18659dea11713ffe4407b))
* **datasync:** Allow alternate bucket source for datasync ([f0eb5db](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/f0eb5dbb63c66714ea25c2a0f91ce3967a2e98d3))
* **datasync:** Remove datasync_s3_bucket_arn local variable ([07d109b](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/07d109b383d9477034f16502c46be1e558502433))
* **datasync:** Update data.aws_iam_policy_document.datasync_permissions ([20a3094](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/20a30948dad0a67e2313a5bd3b372329eae2f3e2))
* **datasync:** Use for_each loop in datasync resources based on data.aws_subnet.ecs ([c22ec99](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c22ec99a178c0531a74f5515b1c2440bc03e59a0))

## [2.5.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.4.0...v2.5.0) (2024-09-05)


### Features

* **vpc:** Additional VPC Security Groups can be added to the service ([3edec0a](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/3edec0aa942c22c102fad68d6ab5a32ba1602515))

## [2.4.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.3.0...v2.4.0) (2024-09-05)


### Features

* **alb:** Add deregistration_delay and slow_start to target group ([5e832db](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/5e832dbaa561f52f0b0ecbe77320a589ad38ff3e))

## [2.3.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.2.0...v2.3.0) (2024-09-04)


### Features

* **iam:** Add dynamic block for ecr permission in task execution role ([b638be0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/b638be0b5dbb6f17aaa2049c440341cb41779922))
* **iam:** Add SSM permission to task execution role ([1159a38](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/1159a38954d5383d993bffd6342c8fdf2f607360))

## [2.2.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.1.1...v2.2.0) (2024-07-23)


### Features

* **appautoscaling:** Remove aws_appautoscaling_policy.ecs ([49cac2d](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/49cac2db2c87a1471f45f282019f7bf3b857be92))
* **ecs:** Add capacity_provider_strategy block to aws_ecs_service ([c215d16](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c215d16abdd4eb95e7fe7a11bf2d9d84861f82ff))
* **ecs:** Add input ecs_service_scheduling_strategy ([c7cdddb](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c7cdddb75eef00c0cf79677de453faa7c3a481f5))

## [2.1.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.1.0...v2.1.1) (2024-07-23)


### Bug Fixes

* **ecs:** Set deployment properties of ECS service using inputs ([81edf9c](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/81edf9cc982e3acc09a725e2e9f89468c3e703aa))

## [2.1.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.0.1...v2.1.0) (2024-07-19)


### Features

* **ecs:** Add network_configuration block to aws_ecs_service.this ([98b2076](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/98b20769496750b4e61b8f0da4e9c013bf57fb6f))


### Bug Fixes

* **asg:** Add count to aws_autoscaling_attachment resource based on ecs_network_mode input ([ef765e2](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/ef765e2df50c53422210ea4c658379b78217ca2e))
* **ecs:** Add condition to container_port argument of service_registries in aws_ecs_service.this ([56cf781](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/56cf7816d300060eab9ebfc49e4e90050b79dac5))
* **lb:** Fix target type for aws_lb_target_group when network mode is awsvpc ([d114437](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/d114437658a59a790945b9be0f926d71ccc53939))

## [2.0.1](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v2.0.0...v2.0.1) (2024-07-15)


### Bug Fixes

* **efs:** Add precondition blocks to EFS resources ([ae99b81](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/ae99b8108477a2037ff89d84c86c91f86f0449ff))

## [2.0.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v1.1.0...v2.0.0) (2024-07-12)


### ⚠ BREAKING CHANGES

* **iam:** input s3_task_bucket renamed to s3_task_buckets
* **ecs:** Input variable ecs_cluster_name removed

### Bug Fixes

* **acm:** Validate domain name ([c384433](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c38443318db31832e383bc15ac800f7786b6ec2a))
* **ecs:** Address potentially invalid ecs_cluster_name ([28531dc](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/28531dc5779f97d00584322a3730917675e8d6fd))
* **iam:** Fix error with count values ([286d522](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/286d5227539f3c8a626e5b12a3010a2f4184a8d5))
* **iam:** Fix malformed policy document error on Task IAM policy ([6759486](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/6759486a354e609a9b8c804404c34b007aa0e25d))
* **security:** Add precondition to aws_security_group_rule.asg_ingress_private_access ([6a9c3c3](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/6a9c3c32f2569415a97710cafd9ff6a3217a1154))

## [1.1.0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/compare/v1.0.0...v1.1.0) (2024-06-18)


### Features

* **cloudmap:** Add route 53 zone associations for Cloud Map ([c7f5cc7](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c7f5cc7d54ddc9cf6784ff818b98ca8f413a5821))
* **security:** Remove private_access security group ([121bf86](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/121bf86d29d7ede3919252e144cf32fc9cc6bf92))


### Bug Fixes

* **datasync:** Add dependency on EFS mount targets in aws_datasync_location_efs resources ([64ec243](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/64ec24350ea22fc2bd4fbeb04684ef1ea8d7a618))
* **iam:** Fix error building permissions for DataSync ([a219906](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/a219906b13e5af717e2348c49fbda784032daac4))
* **s3:** Fix error with for_each loop on aws_s3_object resources ([c40c90d](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/c40c90df4655c12c54ed102dc24cac3dbe1d87a8))
* **security:** Add null default value to ingress_security_group_id variable ([2c0ed60](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/2c0ed604fd06a1b01d09ff2a77c7e3da4bd78f52))

## 1.0.0 (2024-06-05)


### ⚠ BREAKING CHANGES

* **s3:** inputs s3_env_bucket and s3_env_objects have been
replaced

### Features

* **datasync:** Add aws_security_group_rule.efs_egress_nfs_to_vpc ([417c2b9](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/417c2b91cb5db507fb3aaa1bc212faa467c3de3f))
* **datasync:** Add DataSync resources ([66a6fb8](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/66a6fb8c168b4fb8241ac910c1783e1274a85b4e))
* **datasync:** Add ipv6 cidr blocks argument to aws_security_group_rule.efs_ingress_nfs_from_s3 ([a5b6b02](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/a5b6b02ab3e61dae32a989d8aab0ee10ca2b55a5))
* **datasync:** Add variables for datasync task ([a6235da](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/a6235da1074cb2980430aa4005d77e3b810da548))
* **datasync:** Create security group rule for EFS for DataSync ([e46e693](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/e46e69346271b729a9a7ea6e02cf64f54d6f56d2))
* **datasync:** Refactor aws_security_group_rule.efs_ingress_nfs_from_s3 to use vpc cidr ([d936f2c](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/d936f2c8cdaf9386074b749a4f23f796182e2276))
* **datasync:** Refactor S3 subdirectory source ([bf6bcc4](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/bf6bcc410938240660aae6007fb33647438be677))
* **datasync:** Use prefix list for S3 ingress ([72fb518](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/72fb518375f66af7f7a02ae7d72ff814db24c89f))
* **efs:** Add EFS Access Point ([cd3b706](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/cd3b706217b3ef14189ff87091df821503568d08))
* **efs:** Add optional EFS file system to task definition ([ff96f27](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/ff96f271db3e6cc5f517673477b12d3c0e2f7d91))
* **efs:** Add security group for EFS mount target ([0ae62a2](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/0ae62a28eff8a23e8ce39c7120d4e647c2167e4c))
* **efs:** Adjust conditions on EFS volume in task definition ([a4dc3da](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/a4dc3dadde1b7a4a426967d915cc3ca2e46c330d))
* **efs:** Update default values for variables ([d989ee0](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/d989ee0e51db6ff7a15ed28d34e95ac7d3ce3135))
* **iam:** Add elasticfilesystem permissions to task role ([49f1bed](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/49f1bed637e04f7ec6038d2da31d0908808e5abb))
* Initial commit from template ([7384085](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/738408500b5aa18d4df44da660f0d5ebe3afe231))
* **s3:** Refactor inputs for S3 ([2c1001a](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/2c1001a7d5a1d3ed0e1a1719dac01730b45adb0f))
* **s3:** Rename inputs for S3 service bucket ([e4ab795](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/e4ab79555ed5cd8a2676bbbe9656e1125774b295))
* **tf:** Add Terraform code ([0cf5a1f](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/0cf5a1f8a680ab75361ef47e1977c330bc311dee))
* **tf:** Run Terraform fmt ([8ff4e0f](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/8ff4e0f2a2aae759377f9637a5f37f5bb75e1082))
* **tf:** Terraform refactoring ([6821496](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/68214962755ecfc030568699fae694afe7c58bdf))
* **workflow:** Add code for GitHub workflows ([5b55343](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/5b553434d6ec3269f6d8d1d25bc4be04cd1db7dc))


### Bug Fixes

* **outputs:** Add depends_on reference to data.external.route53_a_record ([d9fb46b](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/d9fb46b16d86ecd0cf25be1f1fca3ad9a971506a))
* **outputs:** Use try function for output private_access_host in case of failure ([e19b520](https://github.com/cambridge-collection/terraform-aws-workload-ecs/commit/e19b5203ae15b90f0d55ed5329fce29267957ff4))
