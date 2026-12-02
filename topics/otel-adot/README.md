# Knowledge: OpenTelemetry to ADOT Translation Table

Last updated: 2026-12-02

Agent-oriented reference mapping upstream OpenTelemetry (OTel) components to their AWS Distro for OpenTelemetry (ADOT) counterparts, consolidated from `otel-adot-translation-table`. Maintenance rules for agents are in [AGENTS.md](../../AGENTS.md).

## Component Mappings

| Component Type               | OpenTelemetry (OTel)                                                                                           | AWS Distro for OpenTelemetry (ADOT)                                                                     | Notes                                                                                                   |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| Collector (Core)             | [opentelemetry-collector](https://github.com/open-telemetry/opentelemetry-collector)                           | [aws-otel-collector](https://github.com/aws-observability/aws-otel-collector)                           | AWS-packaged distribution of the OTel Collector (core + selected contrib components).                   |
| Collector (Contrib)          | [opentelemetry-collector-contrib](https://github.com/open-telemetry/opentelemetry-collector-contrib)           | [aws-otel-collector](https://github.com/aws-observability/aws-otel-collector)                           | ADOT Collector bundles selected contrib receivers, processors, and exporters.                           |
| Lambda Extension / Layers    | [opentelemetry-lambda](https://github.com/open-telemetry/opentelemetry-lambda)                                 | [aws-otel-lambda](https://github.com/aws-observability/aws-otel-lambda)                                 | Prebuilt AWS-managed Lambda layers for Collector and language auto-instrumentation.                     |
| Java Auto-Instrumentation    | [opentelemetry-java-instrumentation](https://github.com/open-telemetry/opentelemetry-java-instrumentation)     | [aws-otel-java-instrumentation](https://github.com/aws-observability/aws-otel-java-instrumentation)     | Java agent and instrumentation packaged with AWS extensions (including CloudWatch Application Signals). |
| Python Auto-Instrumentation  | [opentelemetry-python-contrib](https://github.com/open-telemetry/opentelemetry-python-contrib)                 | [aws-otel-python-instrumentation](https://github.com/aws-observability/aws-otel-python-instrumentation) | Python auto-instrumentation distro with AWS extensions.                                                 |
| Node.js Auto-Instrumentation | [opentelemetry-js-contrib](https://github.com/open-telemetry/opentelemetry-js-contrib)                         | [aws-otel-js-instrumentation](https://github.com/aws-observability/aws-otel-js-instrumentation)         | Node.js auto-instrumentation distro (`aws-distro-opentelemetry-node-autoinstrumentation`).              |
| .NET Auto-Instrumentation    | [opentelemetry-dotnet-instrumentation](https://github.com/open-telemetry/opentelemetry-dotnet-instrumentation) | [aws-otel-dotnet-instrumentation](https://github.com/aws-observability/aws-otel-dotnet-instrumentation) | .NET automatic instrumentation distro with AWS extensions.                                              |
| Go Instrumentation           | [opentelemetry-go-instrumentation](https://github.com/open-telemetry/opentelemetry-go-instrumentation)         | [aws-otel-go](https://github.com/aws-observability/aws-otel-go)                                         | Go auto-instrumentation and AWS-supported Go instrumentation helpers and propagators.                   |
| Ruby Instrumentation         | [opentelemetry-ruby-contrib](https://github.com/open-telemetry/opentelemetry-ruby-contrib)                     | [aws-otel-ruby](https://github.com/aws-observability/aws-otel-ruby)                                     | Ruby instrumentation libraries and AWS-supported ADOT Ruby helpers.                                     |

## Purpose

ADOT is AWS's supported distribution of OpenTelemetry components, adding AWS-managed packaging (such as Lambda layers), default AWS resource detectors and propagators, and integrations such as CloudWatch Application Signals and X-Ray.
Use this table to trace an ADOT package or Lambda layer back to its upstream OpenTelemetry repository—or to find the ADOT counterpart when moving an upstream OTel setup onto AWS-supported artifacts.

Related AWS announcements for ADOT, OpenTelemetry, and OTLP support are tracked daily in [news/otel-adot.md](../../news/otel-adot.md).
