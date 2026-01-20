class UniqueAttributeError < ArgumentError
  attr_reader :attribute, :value, :conflicting_id
  
  def initialize(attribute, value, conflicting_id = nil)
    @attribute = attribute
    @value = value
    @conflicting_id = conflicting_id
    
    message = "Атрибут '#{attribute}' со значением '#{value}' должен быть уникальным"
    message += " (конфликт с ID: #{conflicting_id})" if conflicting_id
    super(message)
  end
end