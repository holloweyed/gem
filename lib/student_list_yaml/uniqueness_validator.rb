require_relative 'unique_error'

module UniquenessValidator
  def validate_uniqueness(student, collection, exclude_id: nil)
    collection.each do |existing_student|
      next if exclude_id && existing_student.id == exclude_id
      
      if student == existing_student
        conflict = find_specific_conflict(student, existing_student)
        raise UniqueAttributeError.new(
          conflict[:attribute], 
          conflict[:value], 
          existing_student.id
        )
      end
    end
  end
  
  private def find_specific_conflict(student1, student2)
    Student::UNIQUE_FIELDS.each do |field|
      value1 = student1.send(field) rescue nil
      value2 = student2.send(field) rescue nil
      
      if value1 && value2 && value1 == value2
        return { attribute: field, value: value1, conflicting_id: student2.id }
      end
    end
    nil
  end
  
  def validate_uniqueness_from_hash(student_hash, collection, exclude_id: nil)
    temp_student = Student.new(
      id: exclude_id || student_hash[:id],
      last_name: student_hash[:last_name] || 'Temp',
      first_name: student_hash[:first_name] || 'Temp',
      patronymic: student_hash[:patronymic],
      phone: student_hash[:phone],
      telegram: student_hash[:telegram],
      email: student_hash[:email],
      git: student_hash[:git]
    )
    
    validate_uniqueness(temp_student, collection, exclude_id: exclude_id)
  end
end