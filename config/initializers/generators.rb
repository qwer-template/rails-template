Rails.application.config.generators do |g|
  # Use UUID as primary key type
  g.orm :active_record, primary_key_type: :uuid

  # Don't generate system test files
  g.system_tests = false

  # Use Tailwind-friendly HTML structure
  g.helper_specs = false
  g.view_specs = false

  # Generate with factory_bot if available
  # g.fixture_replacement :factory_bot, dir: 'spec/factories'

  # Skip generating assets
  g.assets = false

  # Skip generating helper files
  g.helper = true

  # Skip generating jbuilder views
  g.jbuilder = false

  # Test framework
  g.test_framework :test_unit,
                   fixture: true,
                   fixture_replacement: nil

  # Templates
  g.template_engine :erb

  # Stylesheets
  g.stylesheets = false
  g.javascripts = false
end