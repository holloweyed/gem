class DataList
  def initialize(items = [])
    @items = items
    @selected = []
  end

  def items=(new_items)
    @items = new_items
    @selected.clear
  end

  def select(number)
    return if number < 0 || number >= @items.size
    @selected << number unless @selected.include?(number)
  end

  def get_selected
    @selected.map { |index| @items[index].id }
  end

  def clear_selected
    @selected.clear
  end

  def get_names
    ["Номер по порядку"] + column_names
  end

  def get_data
    table_data = @items.each_with_index.map do |item, index|
      [(index + 1).to_s] + row_data(item)
    end
    
    DataTable.new(table_data)
  end

  protected

  def column_names
    raise NotImplementedError
  end

  def row_data(item)
    raise NotImplementedError
  end
end