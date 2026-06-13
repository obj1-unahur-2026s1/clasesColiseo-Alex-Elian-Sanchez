class ArmaDeFilo {
    const filoDelArma
    const longitud

    method valorDeAtaque() = filoDelArma * longitud
}

class ArmaContundente {
    const pesoDelArma

    method valorDeAtaque() = pesoDelArma
}

class Armadura {
    method puntosDeArmadura(luchador) 
}

class Casco inherits Armadura {
    override method puntosDeArmadura(luchador) = 10
}
class Escudo inherits Armadura {
    override method puntosDeArmadura(luchador) = 5 + luchador.destreza() * 0.1
}