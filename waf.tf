module "waf" {
  # v1.3.1 plus rule_group_reference_rules / regex_pattern_set_rules (branch release, not on the registry)
  source = "git@github.com:oozou/terraform-aws-waf.git?ref=release/v1.3.1-regex-and-rule-group"
  count  = var.is_enable_waf ? 1 : 0

  name                   = var.name
  prefix                 = var.prefix
  scope                  = "CLOUDFRONT"
  environment            = var.environment
  ip_sets_rule           = var.waf_ip_sets_rule
  ip_rate_based_rule     = var.waf_ip_rate_based_rule
  is_enable_default_rule = var.is_enable_waf_default_rule

  ip_set                     = var.waf_ip_set
  custom_rules               = var.waf_custom_rules
  custom_response_body       = var.waf_custom_response_body
  rule_group_reference_rules = var.waf_rule_group_reference_rules
  regex_pattern_set_rules    = var.waf_regex_pattern_set_rules

  managed_rules                    = var.waf_managed_rules
  default_action                   = var.waf_default_action
  is_enable_cloudwatch_metrics     = var.is_enable_waf_cloudwatch_metrics
  is_enable_sampled_requests       = var.is_enable_waf_sampled_requests
  is_create_logging_configuration  = var.is_create_waf_logging_configuration
  cloudwatch_log_retention_in_days = var.waf_cloudwatch_log_retention_in_days
  cloudwatch_log_kms_key_id        = var.waf_cloudwatch_log_kms_key_id
  redacted_fields                  = var.waf_redacted_fields
  logging_filter                   = var.waf_logging_filter

  tags = var.tags
}
