require 'yaml'
require_relative 'student_list_base'

class Students_list_YAML < StudentsListBase
  include UniquenessValidator
  
  attr_reader :file_path

  def initialize(file_path)
    super()
    @file_path = file_path
    load_from_file(@file_path)
  end

  def load_from_file(file_path)
    return [] unless File.exist?(file_path)
    
    begin
      data_array = YAML.load_file(file_path, symbolize_names: true)
      
      @students = data_array.map do |student_data|
        Student.new(**student_data)
      end
    rescue Psych::SyntaxError => e
      puts "Ошибка при чтении YAML файла: #{e.message}"
      @students = []
    end
  end

  def save_to_file(file_path = nil)
    save_path = file_path || @file_path
      
    data_array = @students.map(&:to_hash)

    File.write(save_path, YAML.dump(data_array))
  end
end