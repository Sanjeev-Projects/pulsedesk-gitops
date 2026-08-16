{{/*
Expand the name of the chart.
*/}}
{{- define "pulsedesk.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "pulsedesk.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Backend selector labels.
*/}}
{{- define "pulsedesk.backendSelectorLabels" -}}
app: backend
{{- end }}

{{/*
Frontend selector labels.
*/}}
{{- define "pulsedesk.frontendSelectorLabels" -}}
app: frontend
{{- end }}

{{/*
MySQL selector labels.
*/}}
{{- define "pulsedesk.mysqlSelectorLabels" -}}
app: database
{{- end }}