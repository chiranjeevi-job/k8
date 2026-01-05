{{- define "gappbackend.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "gappbackend.fullname" -}}
{{- $full := default (printf "%s-%s" .Release.Name (default .Chart.Name .Values.nameOverride)) .Values.fullnameOverride }}
{{- $full | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "gappbackend.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "gappbackend.labels" -}}
helm.sh/chart: {{ include "gappbackend.chart" . }}
{{ include "gappbackend.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "gappbackend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "gappbackend.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "gappbackend.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "gappbackend.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}
