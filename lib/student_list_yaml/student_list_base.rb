require_relative 'student'
require_relative 'student_short'
require_relative 'data_list_student_short'
require_relative 'uniqueness_validator'
require_relative 'unique_error'

class StudentsListBase
  attr_reader :students

  def initialize
    @students = []
  end

  def load_from_file(file_path)
    raise NotImplementedError, "Метод load_from_file должен быть реализован в подклассе"
  end

  def save_to_file(file_path)
    raise NotImplementedError, "Метод save_to_file должен быть реализован в подклассе"
  end

  def get_student_by_id(id)
    @students.find { |student| student.id == id }
  end

  def get_k_n_student_short_list(k, n, existing_data_list = nil)
    raise ArgumentError, "Номер страницы k должен быть положительным целым числом" unless k.is_a?(Integer) && k > 0
    raise ArgumentError, "Количество элементов n должно быть положительным целым числом" unless n.is_a?(Integer) && n > 0
    
    start_index = (k - 1) * n
    end_index = start_index + n - 1
    
    short_students = @students[start_index..end_index].compact.map do |student|
      StudentShort.from_student(student)
    end
    
    if existing_data_list && existing_data_list.is_a?(DataListStudentShort)
      existing_data_list.items = short_students
      existing_data_list
    else
      DataListStudentShort.new(short_students)
    end
  end

  def sort_by_last_name_initials
    @students.sort_by(&:last_name_initials)
  end

  def add_student(student_data)
    student_to_check = Student.new(**student_data)
    
    validate_uniqueness(student_to_check, @students)
    
    max_id = @students.map(&:id).compact.max || 0
    new_id = max_id + 1
    
    student = Student.new(id: new_id, **student_data)
    @students << student
    new_id
  end

  def replace_student_by_id(id, student_data)
    index = @students.find_index { |student| student.id == id }
    return false unless index

    validate_uniqueness_from_hash(student_data, @students, exclude_id: id)
    
    old_student = @students[index]
    old_hash = old_student.to_hash
    updated_hash = old_hash.merge(student_data)
    updated_hash[:id] = id
    
    @students[index] = Student.from_hash(updated_hash)
    true
  end

  def delete_student_by_id(id)
    @students.reject! { |student| student.id == id }
  end

  def get_student_short_count
    @students.size
  end
end