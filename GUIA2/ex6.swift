struct PontoStruct {
    var x: Int
    var y: Int
}

class PontoClass {
    var x: Int
    var y: Int
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
}

// Struct cria cópia
var p1 = PontoStruct(x: 10, y: 20)
var p2 = p1
p2.x = 30
print("Struct original: \(p1.x)") // 10

// Classe compartilha referência
var c1 = PontoClass(x: 10, y: 20)
var c2 = c1
c2.x = 30
print("Classe original: \(c1.x)") // 30
