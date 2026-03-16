class Funcionario {
    func calcularSalario() -> Double {
        return 2000.0
    }
}

class Gerente: Funcionario {
    override func calcularSalario() -> Double {
        return 5000.0
    }

    final func bonusEspecial() {
        print("Gerente recebe bônus especial!")
    }
}

let f = Funcionario()
print("Salário funcionário: \(f.calcularSalario())")

let g = Gerente()
print("Salário gerente: \(g.calcularSalario())")
g.bonusEspecial()
