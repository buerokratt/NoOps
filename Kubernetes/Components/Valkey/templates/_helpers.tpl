{{- define "valkey-stack.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "valkey-stack.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name (include "valkey-stack.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{- define "valkey-stack.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
app.kubernetes.io/name: {{ include "valkey-stack.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "valkey-stack.valkeyName" -}}
{{- printf "%s-valkey" (include "valkey-stack.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "valkey-stack.adminName" -}}
{{- printf "%s-admin" (include "valkey-stack.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

