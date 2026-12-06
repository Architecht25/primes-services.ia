Sentry.init do |config|
  config.dsn = ENV['SENTRY_DSN']

  # Active uniquement si DSN configuré
  config.enabled_environments = %w[production]

  # Capturer les erreurs Rails + Active Job
  config.breadcrumbs_logger = [:active_support_logger, :http_logger]

  # Exclure les paramètres sensibles
  config.send_default_pii = false

  # Sentry 7 active les logs structurés Rails par défaut : on garde le
  # comportement précédent (erreurs et traces uniquement, pas de logs envoyés).
  config.rails.structured_logging.enabled = false

  # Taux d'échantillonnage pour les traces de performance (10% en prod)
  config.traces_sample_rate = 0.1
end
