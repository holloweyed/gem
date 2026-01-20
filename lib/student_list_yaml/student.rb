require_relative "student_base"
require_relative "custom_setter"

class Student < StudentBase
  include Comparable
  extend ValidationSetter
  include ValidationSetter::InstanceMethods

  CONTACTS = [:telegram, :email, :phone].freeze

  attr_with_validation :last_name, :name, :required
  attr_with_validation :first_name, :name, :required
  attr_with_validation :patronymic, :name, :optional
  attr_with_validation :phone, :phone, :optional
  attr_with_validation :telegram, :telegram, :optional
  attr_with_validation :email, :email, :optional
  attr_with_validation :git, :git, :optional

  private :phone, :telegram, :email, :phone=, :telegram=, :email=

  def initialize(id: nil, last_name:, first_name:, patronymic: nil, phone: nil, telegram: nil, email: nil, git: nil)
    super(id: id, git: git)
    
    self.first_name = first_name
    self.last_name = last_name
    self.patronymic = patronymic
    self.phone = phone
    self.telegram = telegram
    self.email = email
  end

  def contact
    contact_type = CONTACTS.find { |contact_type| instance_variable_get("@#{contact_type}") }
    return nil unless contact_type
    
    value = instance_variable_get("@#{contact_type}")
    "#{contact_type}: #{value}" if value
  end

  def last_name_initials
    patronymic ? "#{last_name} #{first_name[0]}. #{patronymic[0]}." : "#{last_name} #{first_name[0]}."
  end

  def to_s
    info = []
    info << "ID: #{id}" if id
    info << "Фамилия: #{last_name}"
    info << "Имя: #{first_name}"
    info << "Отчество: #{patronymic}" if patronymic
    info << "Телефон: #{@phone}" if @phone
    info << "Telegram: #{@telegram}" if @telegram
    info << "Email: #{@email}" if @email
    info << "Git: #{git}" if git
    info.join(", ")
  end

  def self.valid_email?(email)
    !email.nil? && email.match?(/\A[\w\.]+@mail\.com\z/i)
  end
    
  def self.valid_phone?(phone)
    !phone.nil? && phone.match?(/^(\+7|8)?[\s\-\(]?(\d{3})[\s\-\)]?(\d{3})[\s\-]?(\d{2})[\s\-]?(\d{2})$/)
  end
    
  def self.valid_name?(f_name)
    f_name.is_a?(String) && f_name.match?(/\A[A-ZА-ЯЁ][a-zа-яё]+\z/)
  end
    
  def self.valid_telegram?(telegram)
    !telegram.nil? && telegram.match?(/\A@[\d\w]+\z/)
  end

  def self.valid_git?(git)
    !git.nil? && git.match?(/\Ahttps:\/\/github.com\/[\w]+\z/)
  end

  def <=>(other)
    return nil unless other.is_a?(Student)
    
    [last_name, first_name, patronymic.to_s, git.to_s] <=>
    [other.last_name, other.first_name, other.patronymic.to_s, other.git.to_s]
  end

  def to_hash
    {
      id: id,
      last_name: last_name,
      first_name: first_name,
      patronymic: patronymic,
      phone: instance_variable_get(:@phone),
      telegram: instance_variable_get(:@telegram),
      email: instance_variable_get(:@email),
      git: git
    }
  end

  private

  def self.from_hash(hash)
    new(
      id: hash[:id] || hash['id'],
      last_name: hash[:last_name] || hash['last_name'],
      first_name: hash[:first_name] || hash['first_name'],
      patronymic: hash[:patronymic] || hash['patronymic'],
      phone: hash[:phone] || hash['phone'],
      telegram: hash[:telegram] || hash['telegram'],
      email: hash[:email] || hash['email'],
      git: hash[:git] || hash['git']
    )
  end

end