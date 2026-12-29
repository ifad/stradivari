module Stradivari
  module Filter
    NAMESPACE              = :q
    CONTEXT                = :context

    autoload :Generator, 'stradivari/filter/generator'
    autoload :Builder,   'stradivari/filter/builder'
    autoload :Model,     'stradivari/filter/model'

    # The namespace parameter comes from the request: a string or an array (?q=abc, ?q[]=a) holds no filters.
    def self.search_params(query)
      case query
      when Hash, ActionController::Parameters
        query
      else
        {}
      end
    end
  end
end
