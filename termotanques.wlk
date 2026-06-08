
class capacidadNoValidaExcepcion inherits Exception { }

class Modelo{
    var property capacidades = []
    var property tipoCapacidad
    method modelo() {}
    method capacidad() {}
    method eficiencia() {}
    method poderMax() {}
    method tipoCombustible() {}
    method consumo() {}
}

// MODELOS
class Ecotermo inherits Modelo{
    override method capacidades() = [60, 90]

    override method modelo() = "ecotermo"

    override method capacidad() {
        if (tipoCapacidad < 0 || tipoCapacidad >= self.capacidades().size()) {
            throw new capacidadNoValidaExcepcion(message = "Tipo de capacidad no válido: " + tipoCapacidad)
        }
        else {
            return self.capacidades().get(tipoCapacidad)
        }
    }

    override method eficiencia() = 2

    override method consumo() = 1000 * self.capacidad() / (self.eficiencia() * 5)

    override method tipoCombustible() = electricidad
}
class PlatinumPlus inherits Modelo{
    const ecotermoDRef = new Ecotermo(tipoCapacidad = 0)  // instancia de referencia

    override method capacidades() = [200]

    override method modelo() = "platinumPlus"

    override method capacidad() {
        if (tipoCapacidad < 0 || tipoCapacidad >= self.capacidades().size()) {
            throw new capacidadNoValidaExcepcion(message = "Tipo de capacidad no válido: " + tipoCapacidad)
        }
        else {
            return self.capacidades().get(tipoCapacidad)
        }
    }

    override method eficiencia() = ecotermoDRef.eficiencia() + (ecotermoDRef.eficiencia() * 2.5) 

    override method consumo() = (ecotermoDRef.consumo() / 3) + 100

    // override method tipoCombustible() = gas
}
class Solarwin inherits Modelo{
    const ecotermoDRef = new Ecotermo(tipoCapacidad = 0)  // instancia de referencia

    override method capacidades() = [85]

    override method modelo() = "solarwin"

    override method capacidad() {
        if (tipoCapacidad < 0 || tipoCapacidad >= self.capacidades().size()) {
            throw new capacidadNoValidaExcepcion(message = "Tipo de capacidad no válido: " + tipoCapacidad)
        }
        else {
            return self.capacidades().get(tipoCapacidad)
        }
    }

    override method eficiencia() = 6

    override method consumo() = ecotermoDRef.consumo() * 0.1

    // override method tipoCombustible() = solar
}
class BombatronBig inherits Modelo{
    override method capacidades() = [25000]

    override method modelo() = "Bombatron Big"

    override method capacidad() {
        if (tipoCapacidad < 0 || tipoCapacidad >= self.capacidades().size()) {
            throw new capacidadNoValidaExcepcion(message = "Tipo de capacidad no válido: " + tipoCapacidad)
        }
        else {
            return self.capacidades().get(tipoCapacidad)
        }
    }

    override method eficiencia() = 5

    override method consumo() = self.capacidad() * (self.eficiencia() + 5) * 100000

    // override method tipoCombustible() = gas
}

class Combustible{
    method esPeligroso() {}
    method unidadesNecesarias() {}
    method poderCalorífico() {}
    method tipo() {}
    method poderCalorico() {}
}

// COMBUSTIBLES
object solar inherits Combustible{}
object gas inherits Combustible{}
object electricidad inherits Combustible{}
object nuclear inherits Combustible{}

