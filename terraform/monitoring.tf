resource "datadog_synthetics_test" "redmine_availability" {
    type = "api"
    subtype = "http"
    name = "Тест приложения Redmine по пути maksodas.ru/login"
    message = " {{! Test result details }}\nYour test {{#is_alert}}failed{{else}}recovered{{/is_alert}} after running for {{eval \"synthetics.attributes.result.duration/1000\" }}s on the {{#if synthetics.attributes.location.privateLocation}}Private{{else}}Managed{{/if}} Location {{synthetics.attributes.location.id}}.\n\n{{! If alert, provide details about the failure }}\n{{#is_alert}}{{#is_exact_match \"synthetics.attributes.result.failure.code\" \"INCORRECT_ASSERTION\"}}\n{{! Test failed due to failed assertions, list them }}\n# Failed assertions\n{{#each synthetics.attributes.result.assertions}}{{#unless valid}}\n* Assertion `{{type}}` `{{operator}}`: expected `{{{expected}}}`, found `{{{actual}}}`\n{{/unless}}{{/each}}\n{{else}}\n{{! Test failed for another reason, show the error }}\n# Error message\nThe test failed with the error `{{{synthetics.attributes.result.failure.message}}}` (`{{{synthetics.attributes.result.failure.code}}}`).\n{{/is_exact_match}}{{/is_alert}}\n\n{{! HTTP request and response details }}\n{{#with synthetics.attributes.result}}\nWe made a `{{request.method}}` request to {{#if request.service}}the `{{request.service}}` service located at {{/if}}`{{{request.url}}}` and received an HTTP {{response.httpVersion}} response with a {{response.statusCode}} status code.\n{{/with}}\n\n{{! HTTP Timings }}\n{{#with synthetics.attributes.result.timings}}\n# Timings\n{{#if redirect}}* Redirect: {{redirect}}\n{{/if}}* DNS: {{dns}}\n* TCP: {{tcp}}\n{{#if authentication}}* Authentication: {{authentication}}\n{{/if}}{{#if ssl}}* SSL: {{ssl}}\n{{/if}}* FirstByte: {{firstByte}}\n* Download: {{download}}\n{{/with}}\n\n{{! Display config variables if any }}\n{{#if synthetics.attributes.result.variables.config}}\n# Config Variables\nThe test used the following variables:\n{{#each synthetics.attributes.result.variables.config}}\n* **Name:** `{{name}}`\nType: `{{type}}`\nValue: {{#if secure}}*Obfuscated (value hidden)*{{else}}`{{{value}}}`{{/if}}{{/each}}\n{{/if}}\n\n{{! Display extracted variables, available only if the test is successful }}\n{{#if synthetics.attributes.result.variables.extracted}}\n# Extracted Variables\nThe test extracted the following variables:\n{{#each synthetics.attributes.result.variables.extracted}}\n* **Name:** `{{name}}` (Global Variable ID: `{{id}}`)\nValue: {{#if secure}}*Obfuscated (value hidden)*{{else}}`{{{val}}}`{{/if}}{{/each}}\n{{/if}}\n@makso16108@gmail.com"
    status = "live"
    tags = []
    locations = ["aws:af-south-1", "aws:ap-east-1", "aws:ap-northeast-1", "aws:ap-northeast-2", "aws:ap-northeast-3", "aws:ap-south-1", "aws:ap-southeast-1", "aws:ap-southeast-2", "aws:ap-southeast-3", "aws:ca-central-1", "aws:eu-central-1", "aws:eu-north-1", "aws:eu-south-1", "aws:eu-west-1", "aws:eu-west-2", "aws:eu-west-3", "aws:sa-east-1", "aws:us-east-1", "aws:us-east-2", "aws:us-west-1", "aws:us-west-2", "azure:eastus", "gcp:asia-northeast1", "gcp:europe-west3", "gcp:us-east4", "gcp:us-south1", "gcp:us-west1", "gcp:us-west2"]

    request_definition {
        method = "GET"
        url = "https://maksodas.ru/login"
    }

    options_list {
        tick_every = 60
        min_failure_duration = 120
        min_location_failed = 1
        http_version = "any"
        retry {
            count = 0
            interval = 300
        }
        monitor_options {
            notification_preset_name = "show_all"
        }
    }

    assertion {
        type     = "responseTime"
        operator = "lessThan"
        target = "2000"
    }
    assertion {
        type     = "statusCode"
        operator = "is"
        target = "200"
    }
    assertion {
        type     = "header"
        operator = "is"
        target = "text/html; charset=utf-8"
        property = "content-type"
    }
}