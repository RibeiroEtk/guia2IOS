protocol FormaGeometrica {
    func calcularArea() -> Double
}

struct Retangulo: FormaGeometrica {
    var largura: Double
    var altura: Double

    func calcularArea() -> Double {
        return largura * altura
    }
}

let r = Retangulo(largura: 5, altura: 3)
print("Área do retângulo: \(r.calcularArea())")
