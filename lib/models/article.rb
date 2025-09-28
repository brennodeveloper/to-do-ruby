require_relative 'record'

class Article < Record
  attr_accessor :id, :text, :date
  
  def initialize(**args)
    @id = args[:id]
    @text = args[:text]
    @date = args[:date]
  end

  def self.hash_data_from_user_input
    text = ''
    date = ''

    while text.empty?
      puts 'Digite um texto para o artigo'
      text = gets.chomp
    end

    while date.empty?
      puts 'Digite uma data para o artigo'
      date = gets.chomp
    end

    { text:, date: }
  end

  def format_for_display
    "ID: #{@id} | Texto: #{@text} | Data: #{@date}"
  end
end