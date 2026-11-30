{{- define "buerokratt-notification-node.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "buerokratt-notification-node.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name (include "buerokratt-notification-node.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{- define "buerokratt-notification-node.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "buerokratt-notification-node.rabbitmqName" -}}
{{- printf "%s-rabbitmq" (include "buerokratt-notification-node.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

