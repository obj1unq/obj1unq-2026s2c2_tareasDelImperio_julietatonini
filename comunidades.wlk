import imperio.*
import habitantes.*


class Ayllu {

    const colcas = #{}


    method agregarColca(colca){
        colcas.add(colca)
    }


    method laMejorColcaPara(habitante){
        return colcas.max({colca => colca.recursosQueLeHaceProducirA(habitante)})
    }


    method colcasSuavesPara(habitante){
        return colcas.filter({colca => colca.esColcaSuavePara(habitante)})
    }


    method lasTareasMaxExigentesPara(habitante){
        return colcas.map({colca => colca.laTareaMasExigentePara(habitante)}).asSet()
    }

}




class Colca {

    const tareas = #{}


    method agregarTarea(tarea){
        tareas.add(tarea)
    }


    method recursosQueLeHaceProducirA(habitante){
        return tareas.sum({tarea => tarea.recursosProducidos(habitante.tiempo())})
    }


    method esColcaSuavePara(habitante){
        return tareas.any({tarea => tarea.recursosProducidos(habitante.tiempo()) < 200})
    }


    method laTareaMasExigentePara(habitante){
        return tareas.max({tarea => tarea.recursosProducidos(habitante.tiempo())})
    }
}