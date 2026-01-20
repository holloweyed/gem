class DataListStudentShort < DataList
  private

  def column_names
    ["Фамилия и инициалы", "Контакт", "Git"]
  end

  def row_data(student)
    [
      student.last_name_initials,
      student.contact_info || "",
      student.git || ""
    ]
  end
end