resource "datadog_monitor" "HTTP_check_for_hostname" {
  name = "HTTP проверка для Redmine"
  type = "service check"

  query = <<EOT
"http.can_connect".over("instance:redmine_health_check").by("host").last(2).count_by_status()
EOT
  message = <<EOT
{{#is_alert}} Внимание! Сервер недоступен {{host.name}} {{/is_alert}}
@makso16108@gmail.com
EOT
  include_tags = false
  on_missing_data = "show_and_notify_no_data"
  require_full_window = false
  monitor_thresholds {
    critical = 1
    ok = 1
    warning = 1
  }

  tags = ["app:redmine"]
}