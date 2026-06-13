class Gladiador {
    var unidadesDeVida = 100

    method unidadesDeVida() = unidadesDeVida
    method fuerza()
    method destreza()
    method defensa()
    method poderDeAtaque()

    method crearGrupoCon_(gladiador)
    method reducirVida(unidades) {unidadesDeVida -= unidades}
    method atacarA_(gladiador) {gladiador.reducirVida(self.poderDeAtaque() - gladiador.defensa())}
    method pelearCon_(gladiador) {self.atacarA_(gladiador); gladiador.atacarA_(self)}
    method serCurado() {unidadesDeVida = 100}
}

class Mirmillon inherits Gladiador {
    var fuerza
    var armadura
    const arma

    override method fuerza() = fuerza
    override method destreza() = 15
    override method defensa() = armadura.puntosDeArmadura(self) + self.destreza()
    override method poderDeAtaque() = arma.valorDeAtaque() + self.fuerza()
    override method crearGrupoCon_(gladiador) = new Grupo(nombre="mirmillolandia", miembros=[self,gladiador])

    //Metodos propios
    method cambiarFuerza(fuerzaNueva) {fuerza = fuerzaNueva}
    method cambiarArmadura(nuevaArmadura) {armadura = nuevaArmadura}
}

class Dimachaerus inherits Gladiador {
    var destreza
    const armas = []

    override method fuerza() = 10
    override method destreza() = destreza
    override method defensa() = self.destreza() / 2
    override method poderDeAtaque() = armas.sum({a => a.valorDeAtaque()}) + self.fuerza()
    override method atacarA_(gladiador) {super(gladiador); destreza+=1}
    override method crearGrupoCon_(gladiador) = new Grupo(nombre="D -" + (self.poderDeAtaque() + gladiador.poderDeAtaque()).toString(), miembros=[self,gladiador])

    //Metodos propios
    method agregarArma(armaNueva) {armas.add(armaNueva)}
    method quitarArma(armaNueva) {armas.remove(armaNueva)}
}

//Grupos de gladiadores

class Grupo {
    const nombre
    const miembros = []
    var cantidadDePeleas = 0

    method campeon() = miembros.filter({c => c.unidadesDeSalud() > 0}).max({c => c.poderDeAtaque()})

    method registarPelea() {cantidadDePeleas += 1}
    method agregarMiembro(miembro) {miembros.add(miembro)}
    method quitarMiembro(miembro) {miembros.remove(miembro)}
    method combatirCon_(grupoEnemigo) {
        if(!self.campeon().isEmpty() or !grupoEnemigo.campeon().isEmpty()){
            self.campeon().pelearCon_(grupoEnemigo.campeon());
            self.registarPelea(); grupoEnemigo.registarPelea()
        }
        else {
            throw new Exception(message="no")
        }
    }
    method serCurado() {miembros.forEach({g=> g.serCurado()})}
}