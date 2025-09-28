require_relative 'record'

class Task < Record
  attr_accessor :id, :title, :description
  
  def initialize(**args)
    @id = args[:id]
    @title = args[:title]
    @description = args[:description]
  end

  def self.hash_data_from_user_input
    title = ''
    description = ''

    while title.empty?
      puts 'Digite um título para a tarefa'
      title = gets.chomp
    end

    while description.empty?
      puts 'Digite uma descrição para a tarefa'
      description = gets.chomp
    end

    { title:, description: }
  end

  def format_for_display
    "ID: #{@id} | Título: #{@title} | Descrição: #{@description}"
  end
end