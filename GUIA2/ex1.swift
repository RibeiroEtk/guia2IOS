class Carro {
    var marca: String
    var modelo: String
    var ano: Int {
        willSet {
            print("Ano vai mudar de \(ano) para \(newValue)")
        }
    }

    init(marca: String, modelo: String, ano: Int) {
        self.marca = marca
        self.modelo = modelo
        self.ano = ano
    }
}

let carro1 = Carro(marca: "Fiat", modelo: "Uno", ano: 2010)
carro1.ano = 2020
