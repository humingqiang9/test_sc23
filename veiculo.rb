class Veiculo
  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
  end

  def descricao
    "Veículo: #{@marca} #{@modelo}"
  end

  def tipo_combustivel
    "Desconhecido"
  end
end

class Carro < Veiculo
  def initialize(marca, modelo, portas)
    super(marca, modelo)
    @portas = portas
  end

  def descricao
    "Carro: #{@marca} #{@modelo}, #{@portas} portas"
  end

  def tipo_combustivel
    "Gasolina"
  end
end

# Exemplo de uso
carro = Carro.new("Fiat", "Uno", 4)
puts carro.descricao
puts carro.tipo_combustivel