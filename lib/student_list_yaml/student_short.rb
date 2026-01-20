require_relative "student_base"

class StudentShort < StudentBase
  attr_reader :last_name_initials, :contact_info

  def initialize(id:, last_name_initials:, contact: nil, git: nil)
    super(id: id, git: git)
    @last_name_initials = last_name_initials
    @contact_info = contact
  end
  
  def self.from_student(student)
    new(
      id: student.id,
      last_name_initials: student.last_name_initials,
      contact: student.contact,
      git: student.git
    )
  end

  def contact
    @contact_info
  end

  def to_s
    info = []
    info << "ID: #{id}" if id
    info << "ФИ: #{last_name_initials}"
    info << "Контакт: #{contact}" 
    info << "Git: #{git}" if git
    info.join(", ")
  end

end