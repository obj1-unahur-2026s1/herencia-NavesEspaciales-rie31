//CLASE PADRE- SUPER CLASE
class Nave{
    var velocidad
    var direccion
    var combustible

    method acelerar(cuanto) {  velocidad= (velocidad + cuanto).min(100000)  }
    method desacelerar(cuanto){  velocidad= (velocidad - cuanto).max(0)}
    method irHaciaElSol() { direccion=10  }
    method escaparDelSol() { direccion=-10}
    method ponerseParaleloAlSol() { direccion=0 }
    method acercarseUnPocoAlSol() { direccion= (direccion + 1).min(10) }
    method alejarseUnPocoDelSol() { direccion= (direccion-1).max(-10)  }

    method cargarCombustible(cantidad){ combustible+= cantidad }
    method descargarCombustible(cantidad){ combustible= (combustible-cantidad).max(0) }

    method prepararViaje(){
        self.cargarCombustible(300000)
        self.acelerar(5000)
    }
    method estaTranquila() = combustible>=4000 && velocidad<12000

    method recibirAmenaza(){
        self.escapar()
        self.avisar()
    } 
    method escapar()
    method avisar()//Metodo abstracto, debido a este metodo no se podra instanciar a la NAVE sino a sus herederos
    method tienePocaActividad()
    method estaDeRelajo()= self.estaTranquila() && self.tienePocaActividad()
}

//Herencia- SUB CLASE
class NaveBaliza inherits Nave{
    var property colorBaliza="rojo" //Verde, rojo, azul..... revisar 
    var cantVecesCambioDeColor=0
    method cambiarColorDeBaliza(colorNuevo){ 
        colorBaliza=colorNuevo 
        cantVecesCambioDeColor+=1
        }

    override method prepararViaje(){
        super() /* Si al redefinir un método necesitamos invocar al método original, lo podemos hacer mediante la palabra reservada super(), SI TIENE PARAMETROS EL METODO ORIGINAL, TAMBIEN LO DEBEMOS COLOCAR EN LA INVOCACION DEL SUPER(PARAMETRO) */
        self.cambiarColorDeBaliza("verde")
        self.ponerseParaleloAlSol()
    }
    override method estaTranquila()= super() && colorBaliza!="rojo"
    
    override method escapar(){ self.irHaciaElSol() }
    override method avisar(){ self.cambiarColorDeBaliza("rojo") }
    override method tienePocaActividad()= cantVecesCambioDeColor==0

}

class NaveDePasajeros inherits Nave{
    var cantPasajeros
    var cantComida=0
    var cantBebida=0

    method cargarComida(cantidad){ cantComida+=cantidad*cantPasajeros}
    method descargarComida(cantidad){ if(cantComida>=cantidad) cantComida-=cantidad }
    method cargarBebidas(cantidad){ cantBebida+=cantidad*cantPasajeros}
    method descargarBebidas(cantidad){ if(cantBebida>=cantidad) cantBebida-=cantidad}

    override method prepararViaje(){
        super()
        self.cargarComida(4)
        self.cargarBebidas(6)
        self.acercarseUnPocoAlSol()
    }

    override method escapar(){ velocidad*=2 }
    override method avisar(){ 
        //darle a cada pasajero una ración de comida y dos de bebida (lo único que afecta a este modelo es que se reduce la cantidad de raciones en la nave).
    }
    override method tienePocaActividad()=cantComida>=50
}

class NaveDeCombate inherits Nave{
    var estaVisible
    var misilesDesplegados
    const mensajes=[]

    method ponerseVisible(){ estaVisible=true }
    method ponerseInvisible(){ estaVisible=false }
    method estaInvisible()= estaVisible==false
    method desplegarMisiles(){ misilesDesplegados=true }
    method replegarMisiles() { misilesDesplegados=false }
    method misilesDesplegados()= misilesDesplegados==true

    method emitirMensaje(mensaje){ 
        mensajes.add(mensaje) 
        return mensaje
    }
    method mensajesEmitidos()= mensajes
    method primerMensajeEmitido()= mensajes.first()
    method ultimoMensajeEmitido()= mensajes.last()
    method esEscueta() = mensajes.all({mensaje=> mensaje.lenght()<30}) //lengh calcular la cantidad de caracteres de un string 
    method emitioMensaje(mensaje) = mensajes.contains(mensaje)

    override method prepararViaje(){
        super()
        self.cargarCombustible(15000)
        self.ponerseVisible()
        self.replegarMisiles()
        self.acelerar(15000)
        self.emitirMensaje("Saliendo en mision")
    }
    override method estaTranquila()= super() && !self.misilesDesplegados()

    override method escapar(){
        self.acercarseUnPocoAlSol()
        self.acercarseUnPocoAlSol()
     }
    override method avisar(){ self.emitioMensaje("Amenaza recibida") }

    override method tienePocaActividad()=true

}

//MAS HERENCIA

class NaveHospital inherits NaveDePasajeros{
    var property quirofanosPreparados
    override method estaTranquila()=super() && quirofanosPreparados==false
    override method recibirAmenaza(){
        super()
        quirofanosPreparados=true
    }
}

class NaveSigilosa inherits NaveDeCombate{
    override method estaTranquila()= super() && !self.estaInvisible()
    override method recibirAmenaza(){
        super()
        self.desplegarMisiles()
        self.ponerseInvisible()
    }
}