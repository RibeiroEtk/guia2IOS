class Animal {
    func fazerSom() {
        print("Som genérico de animal")
    }
}

class Cachorro: Animal {
    override func fazerSom() {
        print("Au Au!")
    }
}

let animal = Animal()
animal.fazerSom()

let dog = Cachorro()
dog.fazerSom()
