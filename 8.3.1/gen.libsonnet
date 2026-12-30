{
  config: {
    // The datasource properties on config are passed through helm tpl function.
    datasource: {
      // Default: `""`
      withDatabase(database): { config+: { datasource+: { database: database } } },
      // Default: `""`
      withExtraParams(extraParams): { config+: { datasource+: { extraParams: extraParams } } },
      // Specify one of both datasource or datasourceSecret
      //
      // Default: `""`
      withHost(host): { config+: { datasource+: { host: host } } },
      // Secret name User key inside secret Only one of password, passwordFile, passwordSecret and pgpassfile can be specified
      withPassword(password): { config+: { datasource+: { password: password } } },
      // Specify passwordFile if DB password is stored in a file. For example, to use with vault-injector from Hashicorp
      //
      // Default: `""`
      withPasswordFile(passwordFile): { config+: { datasource+: { passwordFile: passwordFile } } },
      // Specify passwordSecret if DB password is stored in secret.
      withPasswordSecret(passwordSecret): { config+: { datasource+: { passwordSecret: passwordSecret } } },
      // Specify passwordSecret if DB password is stored in secret.
      //
      // **Note:** This function merges passed data with existing values
      withPasswordSecretMixin(passwordSecret): { config+: { datasource+: { passwordSecret+: passwordSecret } } },
      // Secret name Password key inside secret
      //
      // Default: `""`
      withPgpassfile(pgpassfile): { config+: { datasource+: { pgpassfile: pgpassfile } } },
      // If pgpassfile is set, it is used to initialize the PGPASSFILE environment variable. See https://www.postgresql.org/docs/14/libpq-pgpass.html for more info.
      //
      // Default: `"5432"`
      withPort(port): { config+: { datasource+: { port: port } } },
      // Default: `"disable"`
      withSslmode(sslmode): { config+: { datasource+: { sslmode: sslmode } } },
      // Default: `"postgres"`
      withUser(user): { config+: { datasource+: { user: user } } },
      // Specify userFile if DB username is stored in a file. For example, to use with vault-injector from Hashicorp
      //
      // Default: `""`
      withUserFile(userFile): { config+: { datasource+: { userFile: userFile } } },
      withUserSecret(userSecret): { config+: { datasource+: { userSecret: userSecret } } },
      // **Note:** This function merges passed data with existing values
      withUserSecretMixin(userSecret): { config+: { datasource+: { userSecret+: userSecret } } },
    },
    // define an existing secret to be mounted as the config file needs to have the key 'postgres_exporter.yml'
    existingSecret: {
      // Default: `false`
      withEnabled(enabled): { config+: { existingSecret+: { enabled: enabled } } },
      // Default: `""`
      withName(name): { config+: { existingSecret+: { name: name } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { config+: { extraArgs: std.map(f, super.extraArgs) } },
    // The datasource properties on config are passed through helm tpl function.
    withDatasource(datasource): { config+: { datasource: datasource } },
    // The datasource properties on config are passed through helm tpl function.
    //
    // **Note:** This function merges passed data with existing values
    withDatasourceMixin(datasource): { config+: { datasource+: datasource } },
    withDatasourceSecret(datasourceSecret): { config+: { datasourceSecret: datasourceSecret } },
    // **Note:** This function merges passed data with existing values
    withDatasourceSecretMixin(datasourceSecret): { config+: { datasourceSecret+: datasourceSecret } },
    // Default: `false`
    withDisableCollectorBgwriter(disableCollectorBgwriter): { config+: { disableCollectorBgwriter: disableCollectorBgwriter } },
    // Specifies if datasource should be sourced from secret value in format: postgresql://login:password@hostname:port/dbname?sslmode=disable Multiple Postgres databases can be configured by comma separated postgres connection strings Secret name Connection string key inside secret
    //
    // Default: `false`
    withDisableCollectorDatabase(disableCollectorDatabase): { config+: { disableCollectorDatabase: disableCollectorDatabase } },
    // Default: `false`
    withDisableDefaultMetrics(disableDefaultMetrics): { config+: { disableDefaultMetrics: disableDefaultMetrics } },
    // Default: `false`
    withDisableSettingsMetrics(disableSettingsMetrics): { config+: { disableSettingsMetrics: disableSettingsMetrics } },
    // define an existing secret to be mounted as the config file needs to have the key 'postgres_exporter.yml'
    withExistingSecret(existingSecret): { config+: { existingSecret: existingSecret } },
    // define an existing secret to be mounted as the config file needs to have the key 'postgres_exporter.yml'
    //
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { config+: { existingSecret+: existingSecret } },
    withExtraArgs(extraArgs): { config+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { config+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // possible values logfmt, json
    //
    // Default: `""`
    withLogFormat(logFormat): { config+: { logFormat: logFormat } },
    // possible values debug, info, warn, error, fatal
    //
    // Default: `""`
    withLogLevel(logLevel): { config+: { logLevel: logLevel } },
    // postgres_exporter.yml
    //
    // Default: `""`
    withPostgresExporter(postgresExporter): { config+: { postgresExporter: postgresExporter } },
  },
  // Labels and annotations to attach to the deployment resource
  deployment: {
    withAnnotations(annotations): { deployment+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { deployment+: { annotations+: annotations } },
    withLabels(labels): { deployment+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { deployment+: { labels+: labels } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Set to "" when image.repository already holds the full registry path.
    //
    // Default: `"quay.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // Default: `"prometheuscommunity/postgres-exporter"`
    withRepository(repository): { image+: { repository: repository } },
    // if not set appVersion field from Chart.yaml is used
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Configurable probes. If TLS client authentication is enabled at the exporter, TCP probe must be used.
  livenessProbe: {
    httpGet: {
      // Default: `"/"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `"http"`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `3`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraEnvs(f): { extraEnvs: std.map(f, super.extraEnvs) },
  // Transforms each element using the function f.
  mapExtraManifests(f): { extraManifests: std.map(f, super.extraManifests) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Add a default ingress to allow namespace access to service.targetPort Helpful if other NetworkPolicies are configured in the namespace
  networkPolicy: {
    // Specifies whether a NetworkPolicy should be created
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // Set labels for the NetworkPolicy
    withLabels(labels): { networkPolicy+: { labels: labels } },
    // Set labels for the NetworkPolicy
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { networkPolicy+: { labels+: labels } },
  },
  podDisruptionBudget: {
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Default: `1`
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
  },
  podMonitor: {
    // Specify the API version for the PodMonitor
    //
    // Default: `"monitoring.coreos.com/v1"`
    withApiVersion(apiVersion): { podMonitor+: { apiVersion: apiVersion } },
    // PodMonitor scrapes pods directly, bypassing the Kubernetes Service. Useful when a Service isn't desired/available, or you prefer pod-based discovery. ref. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#podmonitor When set true then use a PodMonitor to configure scraping
    //
    // Default: `false`
    withEnabled(enabled): { podMonitor+: { enabled: enabled } },
  },
  // The securityContext of the pod. See https://kubernetes.io/docs/concepts/policy/security-context/ for more.
  podSecurityContext: {
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { podSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `1001`
    withRunAsGroup(runAsGroup): { podSecurityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { podSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1001`
    withRunAsUser(runAsUser): { podSecurityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { podSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { podSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  prometheusRule: {
    // Transforms each element using the function f.
    mapRules(f): { prometheusRule+: { rules: std.map(f, super.rules) } },
    withAdditionalLabels(additionalLabels): { prometheusRule+: { additionalLabels: additionalLabels } },
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { prometheusRule+: { additionalLabels+: additionalLabels } },
    // Default: `false`
    withEnabled(enabled): { prometheusRule+: { enabled: enabled } },
    // Default: `""`
    withNamespace(namespace): { prometheusRule+: { namespace: namespace } },
    withRules(rules): { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  rbac: {
    // Specifies whether RBAC resources should be created
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
  },
  readinessProbe: {
    httpGet: {
      // Default: `"/"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `"http"`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `1`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // The securityContext of the container. See https://kubernetes.io/docs/concepts/policy/security-context/ for more.
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `false`
    withPrivileged(privileged): { securityContext+: { privileged: privileged } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
  },
  service: {
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // Default: `"http"`
    withName(name): { service+: { name: name } },
    // Default: `80`
    withPort(port): { service+: { port: port } },
    // Default: `9187`
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Add annotations to the ServiceAccount, useful for EKS IAM Roles for Service Accounts or Google Workload Identity.
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Add annotations to the ServiceAccount, useful for EKS IAM Roles for Service Accounts or Google Workload Identity.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use. If not set and create is true, a name is generated using the fullname template
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Use multipleTarget mode
    multipleTarget: {
      // Transforms each element using the function f.
      mapTargets(f): { serviceMonitor+: { multipleTarget+: { targets: std.map(f, super.targets) } } },
      // Use the same auth module for every target The config file should have a section like [$name]
      sharedAuthModule: {
        // Default: `false`
        withEnabled(enabled): { serviceMonitor+: { multipleTarget+: { sharedAuthModule+: { enabled: enabled } } } },
        // Default: `""`
        withName(name): { serviceMonitor+: { multipleTarget+: { sharedAuthModule+: { name: name } } } },
      },
      // Default: `false`
      withEnabled(enabled): { serviceMonitor+: { multipleTarget+: { enabled: enabled } } },
      // Use the same auth module for every target The config file should have a section like [$name]
      withSharedAuthModule(sharedAuthModule): { serviceMonitor+: { multipleTarget+: { sharedAuthModule: sharedAuthModule } } },
      // Use the same auth module for every target The config file should have a section like [$name]
      //
      // **Note:** This function merges passed data with existing values
      withSharedAuthModuleMixin(sharedAuthModule): { serviceMonitor+: { multipleTarget+: { sharedAuthModule+: sharedAuthModule } } },
      // Define each target's endpoint and name When not using sharedAuthModule the config file should have one authModule for each target with key "client.$name"
      withTargets(targets): { serviceMonitor+: { multipleTarget+: { targets: if std.isArray(v=targets) then targets else [targets] } } },
      // Define each target's endpoint and name When not using sharedAuthModule the config file should have one authModule for each target with key "client.$name"
      //
      // **Note:** This function appends passed data to existing values
      withTargetsMixin(targets): { serviceMonitor+: { multipleTarget+: { targets+: if std.isArray(v=targets) then targets else [targets] } } },
    },
    // Specify the API version for the ServiceMonitor
    //
    // Default: `"monitoring.coreos.com/v1"`
    withApiVersion(apiVersion): { serviceMonitor+: { apiVersion: apiVersion } },
    // When set true then use a ServiceMonitor to configure scraping
    //
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Use multipleTarget mode
    withMultipleTarget(multipleTarget): { serviceMonitor+: { multipleTarget: multipleTarget } },
    // Use multipleTarget mode
    //
    // **Note:** This function merges passed data with existing values
    withMultipleTargetMixin(multipleTarget): { serviceMonitor+: { multipleTarget+: multipleTarget } },
  },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withAnnotations(annotations): { annotations: annotations },
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  // Default: `false`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  withConfig(config): { config: config },
  // **Note:** This function merges passed data with existing values
  withConfigMixin(config): { config+: config },
  // Labels and annotations to attach to the deployment resource
  withDeployment(deployment): { deployment: deployment },
  // Labels and annotations to attach to the deployment resource
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  // Additional sidecar containers, e. g. for a database proxy, such as Google's cloudsql-proxy
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Additional sidecar containers, e. g. for a database proxy, such as Google's cloudsql-proxy
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // ExtraEnvs
  withExtraEnvs(extraEnvs): { extraEnvs: if std.isArray(v=extraEnvs) then extraEnvs else [extraEnvs] },
  // ExtraEnvs
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvsMixin(extraEnvs): { extraEnvs+: if std.isArray(v=extraEnvs) then extraEnvs else [extraEnvs] },
  // Extra manifests to deploy as an array
  withExtraManifests(extraManifests): { extraManifests: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Extra manifests to deploy as an array
  //
  // **Note:** This function appends passed data to existing values
  withExtraManifestsMixin(extraManifests): { extraManifests+: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Additional volume mounts
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volume mounts
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volumes, e. g. for secrets used in an extraContainer
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Additional volumes, e. g. for secrets used in an extraContainer
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Init containers, e. g. for secrets creation before the exporter
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Init containers, e. g. for secrets creation before the exporter
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Configurable probes. If TLS client authentication is enabled at the exporter, TCP probe must be used.
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // Configurable probes. If TLS client authentication is enabled at the exporter, TCP probe must be used.
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Force namespace of namespaced resources
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // Add a default ingress to allow namespace access to service.targetPort Helpful if other NetworkPolicies are configured in the namespace
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // Add a default ingress to allow namespace access to service.targetPort Helpful if other NetworkPolicies are configured in the namespace
  //
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodMonitor(podMonitor): { podMonitor: podMonitor },
  // **Note:** This function merges passed data with existing values
  withPodMonitorMixin(podMonitor): { podMonitor+: podMonitor },
  // The securityContext of the pod. See https://kubernetes.io/docs/concepts/policy/security-context/ for more.
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // The securityContext of the pod. See https://kubernetes.io/docs/concepts/policy/security-context/ for more.
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheusRule(prometheusRule): { prometheusRule: prometheusRule },
  // **Note:** This function merges passed data with existing values
  withPrometheusRuleMixin(prometheusRule): { prometheusRule+: prometheusRule },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // The securityContext of the container. See https://kubernetes.io/docs/concepts/policy/security-context/ for more.
  withSecurityContext(securityContext): { securityContext: securityContext },
  // The securityContext of the container. See https://kubernetes.io/docs/concepts/policy/security-context/ for more.
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
}
