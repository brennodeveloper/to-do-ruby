require 'csv'
require 'securerandom'

class Record
  BASE_PATH = "#{File.dirname(__FILE__)}/../config/database/"

  def to_h
    object = {}
    self.instance_variables.each do |variable|
      object[variable.to_s.delete('@').to_sym] = self.instance_variable_get(variable)
    end
    object
  end

  def self.all
    begin
      table = CSV.read("#{BASE_PATH}#{self.to_s.downcase}.csv", headers: true)
    rescue
      return []
    end

    table.map do |item|
      data = item.to_h.transform_keys(&:to_sym)
      self.new(**data)
    end
  end

  def self.create(args)
    args = { id: SecureRandom.uuid, **args }

    unless File.file?("#{BASE_PATH}#{self.to_s.downcase}.csv")
      mode = 'wb'
      write_headers = true
    else
      mode = 'a+'
      write_headers = false
    end

    CSV.open("#{BASE_PATH}#{self.to_s.downcase}.csv", mode, write_headers: write_headers, headers: args.keys) do |csv|
      csv << args.values
    end

    args
  end

  def self.destroy(id)
    table = CSV.table("#{BASE_PATH}#{self.to_s.downcase}.csv")

    before = table.length
    table.delete_if { |row| row[:id] == id }

    File.open("#{BASE_PATH}#{self.to_s.downcase}.csv",'w') do |file|
      file.write(table.to_csv)
    end

    if before == table.length
      puts "Nenhum registro com ID #{id} encontrado."
    else
      puts "Registro com ID #{id} removido com sucesso."
    end
  end

  def self.list
    puts "Pressione a tecla Enter para retornar ao menu\n\n"
    self.all.each { |record| puts record.format_for_display }
    gets
  end

  def self.build
    puts self.create(hash_data_from_user_input)
    sleep 2
  end

  def self.remove
    id = ''

    while id.empty?
      puts 'Digite um id'
      id = gets.chomp
    end

    puts 'apagando...'
    sleep 2
    self.destroy(id)
  end

  def format_for_display
    to_h
  end
end