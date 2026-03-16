class Pessoa {
    var nome: String
    var idade: Int

    init(nome: String, idade: Int) {
        self.nome = nome
        self.idade = idade
        print("Pessoa criada: \(nome)")
    }

    func exibirInfo() {
        print("Nome: \(nome), Idade: \(idade)")
    }

    deinit {
        print("Pessoa \(nome) foi desalocada da memória.")
    }
}

var pessoa: Pessoa? = Pessoa(nome: "Gabriel", idade: 25)
pessoa?.exibirInfo()
pessoa = nil
