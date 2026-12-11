locals {
  cloudfront_ordered_cache_behaviors = [
    for b in var.cloudfront_ordered_cache_behaviors : merge(b, {
      target_origin_id                = coalesce(b.target_origin_id, local.domain_name)
      allowed_methods                 = b.allowed_methods != null ? b.allowed_methods : b.target_origin_id == null ? var.cloudfront_allowed_methods : ["GET", "HEAD"]
      cached_methods                  = b.cached_methods != null ? b.cached_methods : b.target_origin_id == null ? var.cloudfront_cached_methods : ["GET", "HEAD"]
      cache_policy_name               = b.prevent_all_caching ? "Managed-CachingDisabled" : b.cache_policy_name
      origin_request_policy_name      = b.origin_request_policy_name != null ? b.origin_request_policy_name : b.target_origin_id == null ? var.cloudfront_default_origin_request_policy : null
      attach_viewer_request_function  = b.attach_viewer_request_function != null ? b.attach_viewer_request_function : b.target_origin_id == null
      attach_viewer_response_function = b.attach_viewer_response_function != null ? b.attach_viewer_response_function : b.target_origin_id == null
    })
  ]
  cloudfront_cache_policy_names = toset(concat(
    [var.cloudfront_default_cache_policy],
    [for b in local.cloudfront_ordered_cache_behaviors : b.cache_policy_name if b.prevent_all_caching || b.cache_policy_id == null],
  ))
  cloudfront_origin_request_policy_names = toset(concat(
    [var.cloudfront_default_origin_request_policy],
    compact([for b in local.cloudfront_ordered_cache_behaviors : b.origin_request_policy_name]),
  ))
  cloudfront_response_headers_policy_names = toset(compact([for b in local.cloudfront_ordered_cache_behaviors : b.response_headers_policy_name]))
  cloudfront_prevent_all_caching_used      = anytrue([for b in local.cloudfront_ordered_cache_behaviors : b.prevent_all_caching])
}

data "aws_cloudfront_cache_policy" "selected" {
  for_each = var.cloudfront_distribution_create && var.allow_public_access ? local.cloudfront_cache_policy_names : []

  provider = aws.us-east-1
  name     = each.value
}

data "aws_cloudfront_response_headers_policy" "selected" {
  for_each = var.cloudfront_distribution_create && var.allow_public_access ? local.cloudfront_response_headers_policy_names : []

  provider = aws.us-east-1
  name     = each.value
}

# A cache policy only stops CloudFront caching; without this header the browser is free to
# cache heuristically. No AWS managed response headers policy sets Cache-Control.
resource "aws_cloudfront_response_headers_policy" "no_store" {
  count = var.cloudfront_distribution_create && var.allow_public_access && local.cloudfront_prevent_all_caching_used ? 1 : 0

  provider = aws.us-east-1
  name     = "${replace(local.domain_name, ".", "-")}-no-store"
  comment  = "Prevents browser and proxy caching"

  custom_headers_config {
    items {
      header   = "Cache-Control"
      value    = "no-store"
      override = true
    }
  }
}

data "aws_cloudfront_origin_request_policy" "selected" {
  for_each = var.cloudfront_distribution_create && var.allow_public_access ? local.cloudfront_origin_request_policy_names : []

  provider = aws.us-east-1
  name     = each.value
}

resource "aws_cloudfront_distribution" "this" {
  count = var.cloudfront_distribution_create && var.allow_public_access ? 1 : 0

  provider = aws.us-east-1

  comment         = "${local.domain_name} CloudFront Distribution"
  price_class     = "PriceClass_100"
  enabled         = true
  web_acl_id      = var.cloudfront_waf_acl_arn
  http_version    = "http2"
  is_ipv6_enabled = true
  aliases         = concat([local.domain_name], var.alternative_domain_names)

  origin {
    dynamic "vpc_origin_config" {
      for_each = var.cloudfront_vpc_origin_id != null ? [1] : []
      content {
        vpc_origin_id            = var.cloudfront_vpc_origin_id
        origin_keepalive_timeout = 5
        origin_read_timeout      = var.cloudfront_origin_read_timeout
      }
    }

    dynamic "custom_origin_config" {
      for_each = var.cloudfront_vpc_origin_id == null ? [1] : []
      content {
        http_port                = 80
        https_port               = 443
        origin_keepalive_timeout = 5
        origin_protocol_policy   = "https-only"
        origin_read_timeout      = var.cloudfront_origin_read_timeout
        origin_ssl_protocols     = ["TLSv1.2"]
      }
    }

    connection_attempts = var.cloudfront_origin_connection_attempts
    domain_name         = var.cloudfront_vpc_origin_id != null ? local.domain_name : var.alb_dns_name
    origin_id           = local.domain_name
    origin_path         = ""
  }

  dynamic "origin" {
    for_each = { for additional_origin in var.cloudfront_additional_origins : additional_origin.id => additional_origin }
    content {
      domain_name              = origin.value.domain_name
      origin_id                = origin.value.id
      origin_access_control_id = origin.value.access_control_id
      origin_path              = origin.value.path
    }
  }

  default_cache_behavior {
    allowed_methods          = var.cloudfront_allowed_methods
    cached_methods           = var.cloudfront_cached_methods
    compress                 = true
    smooth_streaming         = false
    target_origin_id         = local.domain_name
    viewer_protocol_policy   = "redirect-to-https"
    cache_policy_id          = data.aws_cloudfront_cache_policy.selected[var.cloudfront_default_cache_policy].id
    origin_request_policy_id = data.aws_cloudfront_origin_request_policy.selected[var.cloudfront_default_origin_request_policy].id

    dynamic "function_association" {
      for_each = var.cloudfront_viewer_request_function_arn != null ? [1] : []
      content {
        event_type   = "viewer-request"
        function_arn = var.cloudfront_viewer_request_function_arn
      }
    }

    dynamic "function_association" {
      for_each = var.cloudfront_viewer_response_function_arn != null ? [1] : []
      content {
        event_type   = "viewer-response"
        function_arn = var.cloudfront_viewer_response_function_arn
      }
    }
  }

  dynamic "ordered_cache_behavior" {
    for_each = local.cloudfront_ordered_cache_behaviors
    content {
      path_pattern           = ordered_cache_behavior.value.path_pattern
      target_origin_id       = ordered_cache_behavior.value.target_origin_id
      allowed_methods        = ordered_cache_behavior.value.allowed_methods
      cached_methods         = ordered_cache_behavior.value.cached_methods
      viewer_protocol_policy = ordered_cache_behavior.value.viewer_protocol_policy
      compress               = ordered_cache_behavior.value.compress
      cache_policy_id = (
        ordered_cache_behavior.value.prevent_all_caching || ordered_cache_behavior.value.cache_policy_id == null
        ? data.aws_cloudfront_cache_policy.selected[ordered_cache_behavior.value.cache_policy_name].id
        : ordered_cache_behavior.value.cache_policy_id
      )
      origin_request_policy_id = (
        ordered_cache_behavior.value.origin_request_policy_name != null
        ? data.aws_cloudfront_origin_request_policy.selected[ordered_cache_behavior.value.origin_request_policy_name].id
        : null
      )
      response_headers_policy_id = (
        ordered_cache_behavior.value.prevent_all_caching
        ? aws_cloudfront_response_headers_policy.no_store.0.id
        : ordered_cache_behavior.value.response_headers_policy_name != null
        ? data.aws_cloudfront_response_headers_policy.selected[ordered_cache_behavior.value.response_headers_policy_name].id
        : null
      )

      dynamic "function_association" {
        for_each = ordered_cache_behavior.value.attach_viewer_request_function && var.cloudfront_viewer_request_function_arn != null ? [1] : []
        content {
          event_type   = "viewer-request"
          function_arn = var.cloudfront_viewer_request_function_arn
        }
      }

      dynamic "function_association" {
        for_each = ordered_cache_behavior.value.attach_viewer_response_function && var.cloudfront_viewer_response_function_arn != null ? [1] : []
        content {
          event_type   = "viewer-response"
          function_arn = var.cloudfront_viewer_response_function_arn
        }
      }
    }
  }

  dynamic "custom_error_response" {
    for_each = { for response in var.cloudfront_custom_error_responses : response.error_code => response }
    content {
      error_code            = custom_error_response.value.error_code
      response_page_path    = custom_error_response.value.response_page_path
      response_code         = custom_error_response.value.response_code
      error_caching_min_ttl = custom_error_response.value.error_caching_min_ttl
    }
  }

  viewer_certificate {
    acm_certificate_arn            = var.acm_create_certificate ? aws_acm_certificate.us-east-1.0.arn : var.acm_certificate_arn_us-east-1
    cloudfront_default_certificate = false
    minimum_protocol_version       = "TLSv1.2_2021"
    ssl_support_method             = "sni-only"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  dynamic "logging_config" {
    for_each = var.cloudfront_access_logging ? [1] : []
    content {
      include_cookies = false
      bucket          = var.cloudfront_access_logging_bucket
      prefix          = var.name_prefix
    }
  }
}
