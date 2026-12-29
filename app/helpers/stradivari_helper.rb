module StradivariHelper
  def table_for(*args, &)
    Stradivari::Table::Generator.new(self, *args, &).to_s
  end

  def csv_for(*args, &)
    Stradivari::CSV::Generator.new(self, *args, &).to_s
  end

  def xlsx_for(*args, &)
    Stradivari::XLSX::Generator.new(self, *args, &).to_s
  end

  def details_for(*args, &)
    Stradivari::Details::Generator.new(self, *args, &).to_s
  end

  def filter_for(*args, &)
    Stradivari::Filter::Generator.new(self, *args, &).to_s
  end

  def tabs_for(*args, &)
    Stradivari::Tabs::Generator.tabs(self, *args, &).to_s
  end

  def tab_navs_for(*args, &)
    Stradivari::Tabs::Generator.navs(self, *args, &).to_s
  end

  def tab_content_for(*args, &)
    Stradivari::Tabs::Generator.content(self, *args, &).to_s
  end

  def search_param(name)
    Stradivari::Filter.search_params(params[Stradivari::Filter::NAMESPACE])[name].presence
  end

  def select_tree_check_box(*args)
    name, value, checked, options =
      if args.first.is_a?(Hash)
        [nil, nil, false, args.first]
      elsif args.size == 3
        [*args, {}]
      elsif args.size == 4
        args
      else
        raise ArgumentError, "Wrong number of arguments (#{args.size}) for (1, 3..4)"
      end

    data = { bind: 'select-tree', select_tree_name: options.fetch(:name) }
    data[:select_tree_parent]      = options[:parent]      if options[:parent]
    data[:select_tree_count_total] = options[:count_total] if options[:count_total]

    check_box_tag(name, value, checked, data: data, id: options[:name])
  end
end
