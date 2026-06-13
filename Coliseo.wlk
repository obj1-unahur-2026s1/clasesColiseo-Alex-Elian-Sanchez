import Gladiadores.*
object coliseo {
    method organizarCombate(grupo1, grupo2) {
        grupo1.combatirCon_(grupo2)
        grupo1.combatirCon_(grupo2)
        grupo1.combatirCon_(grupo2)
    }
    method organizarCombateContraGladiador(grupo, gladiador) {
        grupo.forEach({g => g.pelearCon_(gladiador)})
    }
    method curar(bando) {bando.serCurado()}
}