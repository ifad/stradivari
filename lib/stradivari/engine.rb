module Stradivari
  class Railtie < ::Rails::Engine
    initializer 'stradivari.active_record' do |_app|
      ActiveSupport.on_load(:active_record) do
        ActiveRecord::Base.instance_eval do
          include Stradivari::Filter::Model::ActiveRecord
          include Stradivari::Table::Model::ActiveRecord
        end
      end
    end

    initializer 'stradivari.hawk' do |_app|
      if defined?(::Hawk)
        Hawk::Model::Base.instance_eval do
          include Stradivari::Filter::Model::Hawk
          include Stradivari::Table::Model::Hawk
        end
      end
    end

    initializer 'stradivari.setup_helpers' do |app|
      # StradivariHelper is reloadable: it cannot be referenced before to_prepare, and changes at each reload.
      app.config.to_prepare do
        %i[action_controller_base action_mailer].each do |base|
          ActiveSupport.on_load(base) { helper StradivariHelper }
        end
      end
    end

    initializer 'stradivari.setup_mime_types' do |_app|
      Mime::Type.register 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', :xlsx
    end
  end
end
