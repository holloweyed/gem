module ValidationSetter
  def attr_with_validation(attr_name, attr_type, validation_type = :optional)
    define_method("#{attr_name}=") do |value|
      if validation_type == :required
        instance_variable_set("@#{attr_name}", validate_required(attr_type, value))
      else
        instance_variable_set("@#{attr_name}", validate_optional(attr_type, value))
      end
    end

    attr_reader attr_name
  end
  
  module InstanceMethods
    private
    
    def validate_required(field_name, value)
      return value if self.class.send("valid_#{field_name}?", value)

      raise ArgumentError, "Экземпляр #{last_name_initials}. Поле #{field_name} имеет неверный формат"
    end

    def validate_optional(field_name, value)
      return nil if value.nil? || value.to_s.strip.empty?
      
      if self.class.send("valid_#{field_name}?", value)
        value
      else
        puts "Предупреждение: Экземпляр #{last_name_initials}. Поле #{field_name} имеет неверный формат"
        nil
      end
    end
  end
end