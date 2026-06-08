# Termotanques Multi-Termo

## Aclaraciones sobre el parcial
- El parcial es **individual** y se entrega **pusheando a este repositorio** como en las entregas anteriores. Recomendamos _ir pusheando cada cierto tiempo_ para evitar inconvenientes, lo ideal es después de cada punto resuelto, o cada 15 minutos.
- No se tendrán en cuenta los commits realizados después de la hora de finalización del examen.
- Una vez hecho el _push_ final, **verifiquen en github.com** que haya quedado la versión final. Nosotros corregiremos lo que está en github, si ustedes lo pueden ver ahí entonces nosotros también.
- No olvidarse de **los conceptos aprendidos**: polimorfismo, delegación, buenas abstracciones, no repetir lógica, guardar vs calcular, lanzar excepción cuando un método no puede cumplir con su responsabilidad, etc. Eso es lo que se está evaluando.
- La solución del examen consiste en la **implementación de un programa** que resuelva los requerimientos pedidos y sus **tests automatizados**.
- Este enunciado es acompañado con un archivo `.wtest` que tiene diseñado los test a realizar. Es importante aclarar que:
  - Un mínimo de tests se proponen para facilitar el desarrollo. Se puede diseñar otros si así se considera necesario.
  - El conjunto de tests propuesto es suficiente para este ejercicio. No hace falta agregar nuevos, pero tampoco se prohíbe hacerlo.
  - Todos los objetos allí usados se asumen como instancias de una clase. Si el diseño de la solución utiliza objetos bien conocidos en algunos casos entonces se debe remover la declaración de la variable y la línea en que se sugiere la instanciación
  - Según el diseño de la solución, es probable que se requiera agregar más objetos a los sugeridos en los tests
  - Los tests están comentados de manera de poder _ir incorporándolos a medida que se avanza_ con la solución del ejercicio

## Contexto 

Esta compañía siempre trabajó para revolucionar el mercado de los termotanques; no sólo por variedad, sino también elegancia, precio e innovación.
Según más les convenga, fabrican o importan, aunque para ser honesto con Uds. últimamente más bien importan, el cliente muchas veces ni se entera.

> Este es un sistema acotado por fines pedagógicos y no representa
la totalidad de los casos ni la complejidad que tendría un sistema real.

## Modelo inicial

Del la empresa se sabe con qué modelos de **termotanques** trabaja;  es factible ir agregando nuevos modelos de termos.

Los **termotanques** tienen de todo: nombre de cada modelo (para abreviar, modelo), una capacidad en litros, una cierta eficiencia energética (valor numérico de 1 a 7, siendo 7 el más eficiente). Y un poder máximo que se puede calcular.
La innovación de esta empresa es que los termos pueden usar uno o más **combustibles**. Ideal, si te quedaste sin gas, o sin luz. O te cuesta llegar a fin de mes, y le buscás la vuelta.
Para todos los termos se puede determinar el consumo de dinero estimado: aunque algunos gastan tanto. que te comen vivo.
Mientras que el poder máximo de un termo se establece como la suma de los poderes caloríficos de todos sus combustibles.

Estos son los modelos actuales, de vez en cuando se van agregando nuevos, de diferentes capacidades, combustibles, etc:

"Econotermo"
Hay de distintas capacidades, por ahora de 60 y 90 litros de capacidad, tiene una eficiencia de 2, su consumo se calcula como 1000 * capacidad * eficiencia * 5. Se vende muy bien, porque es barato. Ah, por ahora su combustible es electricidad solamente, necesita 8 unidades eléctricas.

"Platinum Plus"
Se produce de 200 litros y aún no hay planes para ofrecer otras capacidades pero todo es posible, tiene una eficiencia de 2.5 veces más que un "Econotermo", el consumo es la tercera parte del econotermo + 100. Funciona a gas (5 unid) y electricidad (3 unid).

"Solarwin" viene de 85 litros entre otras capacidades, tiene una eficiencia de 6. Consume poco o nada, apenas un 10% del econotermo. Funciona con energía solar (1 unidad) y gas (4 unid). Increíble este producto, pero si está toda la semana nublado, agarrate bien al recibir la factura ...

El impresionante "Bombatrón-Big" es de 25000 litros, se planean otras capacidades. Tiene una eficiencia de 5, el consumo se calcula como capacidad * (eficiencia + 5) * 100000. Lo interesante es que usa solamente combustible nuclear (10 unidades). Si si ... únicamente apto para clientes intrépidos y que viven al filo del peligro.

De cada **combustible**, se sabe si es peligroso o no, cantidad necesaria de unidades a suministrar, y se puede determinar para cada uno su poder calorífico.
Las unidades de medida dependen del tipo de combustible, pero no nos interesa ahondar por el alcance actual del problema, son amperes si se trata de electricidad, gramos de combustible nuclear, etc etc.

-Solar:
No es peligroso, y su poder se considera de 70, cualquiera sea la cantidad de sol a recibir por el termo (si, a veces se nubla).

-Gas:
La cantidad de unidades es variable, el poder se calcula como cantidad * 10000 + 300. Es peligroso sólo si el poder es mayor a 70000.

-Electricidad:
La cantidad de unidades varía, su poder es cantidad * 678. Peligroso entre 5 y 10 unidades de energía eléctrica.

-Nuclear:
Sin dudas ¡siempre es peligroso! y si bien hay una cierta cantidad de combustible nuclear, el poder calorífico es siempre 1000000.

Pasando a la **eficiencia** es mayor cuanto mayor es el número. Se considera mala cuando es 4 o menos, buena cuando es 5 o 6, muy buena cuando alcanza 7.
 
## 1. Consultas sobre el modelo
Nos interesa saber:

1. Cantidad de modelos ofrecidos por Multi Termo (MT)
2. Si un modelo es peligroso, pasa a serlo si alguno de sus combustibles lo es.
3. El modelo de máxima capacidad de MT.
4. Consumo de un modelo
5. Eficiencia de un modelo
6. Los modelos aptos para escuelas, no deben ser peligrosos y además deben tener una eficiencia buena o muy buena.
7. De un modelo cuántos combustibles posee que sean peligrosos.
8. El poder de un combustible
9. Los modelos cuya eficiencia es mala.
10. Potencia máxima de un modelo de termo.
11. Nombres de los termos de mala eficiencia. 

_Atención! Prestar atención a la división de responsabilidades._  

# 2. Certificaciones

Cada tanto las organizaciones de estandarización certifican la calidad de los productos; un modelo puede estar certificado o no, inicialmente ninguno de ellos está certificado.

Requerimientos
1. Debe ser posible certificar un modelo, siempre que no sea un modelo de eficiencia mala. 
2. Se quiere certificar todos los modelos que son muy eficientes (eficiencia muy buena).
3. Queremos consultar qué modelos son certificados.

_Consejos: Prestar atención! No duplicar código! cuidado con las ideas repetidas._

# 3. Certificaciones reloaded: ¡Implementarlo te da más puntaje!

Recientemente, surgió que los termos puede tener más que una sola certificación. 

¿Qué cambia en tu modelización de clases? si la certificación:

a-Tiene una fecha de otorgamiento

b-Número de resolución de la entidad certificadora

c-Una certificación está vencida si tiene más de 2 años de antiguedad - vale consultar manual de Wollok si no recordás los métodos Date() 

Requerimientos:

1. Saber si un modelo tiene al menos una certificación vigente.

2. Debe ser posible "limpiar" las certificaciones vencidas de un modelo, hacerlo considerando los ejemplos siguientes.
Ejemplos:

a-Posee una o más certificaciones vigentes, y otra/s vencida/s: elimina sólo la/s vencida/s.

b-Tiene una sola certificación y está vencida, o varias vencidas solamente, pero ninguna vigente: las deja sin eliminar.
Esta "limpieza" nunca genera errores ni excepciones, aún cuando no logre eliminar certificaciones vencidas, porque no las hay o porque no corresponde eliminarlas.

3. Deben funcionar correctamente los requerimientos de "2. Certificaciones" y por ende pasar los tests correspondientes.
