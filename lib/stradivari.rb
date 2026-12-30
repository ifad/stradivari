require 'stradivari/version'
require 'stradivari/engine'

# Ransack registers an Active Record load hook, which runs twice if it is added while those hooks are running.
require 'ransack' if defined?(ActiveRecord)

module Stradivari
  autoload :Error,                'stradivari/error'

  autoload :Builder,              'stradivari/builder'
  autoload :ClassNames,           'stradivari/class_names'
  autoload :Generator,            'stradivari/generator'
  autoload :Helpers,              'stradivari/helpers'
  autoload :Icons,                'stradivari/icons'
  autoload :Controller,           'stradivari/controller'

  autoload :Details,    'stradivari/details'
  autoload :Table,      'stradivari/table'
  autoload :Tabs,       'stradivari/tabs'
  autoload :Filter,     'stradivari/filter'

  autoload :CSV,        'stradivari/csv'
  autoload :XLSX,       'stradivari/xlsx'

  module Concerns
    autoload :TableBuilder, 'stradivari/concerns/table_builder'
    autoload :CssFriendly,  'stradivari/concerns/css_friendly'
  end
end
