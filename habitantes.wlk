import imperio.*


class Persona{

    var property energia 


    method indiceResistencia() 


    method tiempo()


    method energiaPerdida(tarea){
        return tarea.recursosProducidos(self.tiempo()) / self.indiceResistencia()
    }


    method realizarTarea(tarea){
        self.validarRealizarTarea(tarea)
        energia = energia - self.energiaPerdida(tarea)
    }


    method validarRealizarTarea(tarea){
        if(self.energiaPerdida(tarea) > energia){
            self.error("No se puede realizar la tarea, no hay suficiente energia")
        }
    }
}




class Campesino inherits Persona{

    var property tiempoTareas


    override method indiceResistencia(){
        return 10
    }

    override method tiempo(){
        return tiempoTareas
    }
}





class Elite inherits Persona{

    override method indiceResistencia(){
        return 12
    }


    override method tiempo(){
        return 10
    }


    override method energiaPerdida(tarea){
        return super(tarea) - 5    // para mi acá tendría que ser + 5, porque la energía perdida es menor para los elites, no mayor.
    }


    override method realizarTarea(tarea){
        self.validarRecursosProducidos(tarea)
        super(tarea)
    }


    method validarRecursosProducidos(tarea){
        if (tarea.recursosProducidos(self.tiempo()) <= 500){
            self.error ("No se puede realizar la tarea, no hay suficientes recursos producidos")
        }
    }
}

