class DispositivoEletronico {
    let marca: String
    var modelo: String
    var preco: Double {
        willSet {
            print("Preço vai mudar de \(preco) para \(newValue)")
        }
        didSet {
            print("Preço mudou de \(oldValue) para \(preco)")
        }
    }
    private let numeroSerie: String
    var ligado: Bool = false

    // Propriedade computada
    var precoComDesconto: Double {
        return preco * 0.9
    }

    // Inicializador designado
    init(marca: String, modelo: String, preco: Double) {
        self.marca = marca
        self.modelo = modelo
        self.preco = preco
        self.numeroSerie = String(Int.random(in: 10000...99999))
    }

    // Inicializador de conveniência
    convenience init(marca: String, modelo: String) {
        self.init(marca: marca, modelo: modelo, preco: 99.99)
    }

    func ligar() {
        if !ligado {
            ligado = true
            print("\(marca) \(modelo) ligado.")
        }
    }

    func desligar() {
        if ligado {
            ligado = false
            print("\(marca) \(modelo) desligado.")
        }
    }

    func exibirDetalhes() {
        print("Marca: \(marca), Modelo: \(modelo), Nº Série: \(numeroSerie), Preço: \(preco), Ligado: \(ligado)")
    }

    func aplicarDesconto(percentual: Double) {
        preco -= preco * (percentual / 100)
        print("Novo preço com desconto: \(preco)")
    }

    deinit {
        print("Dispositivo \(marca) \(modelo) foi desalocado.")
    }
}
