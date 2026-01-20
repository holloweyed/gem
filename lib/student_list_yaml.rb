require_relative "student_list_yaml/version"

require_relative "student_list_yaml/custom_setter"
require_relative "student_list_yaml/data_list"
require_relative "student_list_yaml/data_list_student_short"
require_relative "student_list_yaml/student_base"
require_relative "student_list_yaml/student_list_base"
require_relative "student_list_yaml/student_list_yaml"
require_relative "student_list_yaml/student_short"
require_relative "student_list_yaml/student"

module StudentListYaml
  class Error < StandardError; end

end