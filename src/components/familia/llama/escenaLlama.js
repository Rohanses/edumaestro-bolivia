/**
 * El dibujo de la «Carrera de la llama», hecho con Phaser (la prueba de
 * Phaser en CHISPA). Todo se dibuja con formas: no baja imágenes, así que lo
 * único que pesa es Phaser.
 *
 * Este archivo importa Phaser y por eso se carga SÓLO cuando el niño abre la
 * carrera (import() en CarreraLlama.jsx). Las pruebas lo reemplazan por uno
 * falso: en el entorno de pruebas no hay canvas.
 */
import * as Phaser from 'phaser'
import { META } from '../../../lib/juegosFamilia/carreraLlama.js'

const ANCHO = 360
const ALTO = 200
const SUELO = 160
const INICIO = 40
// La llama termina antes de la bandera: su cabeza llega hasta 28 px adelante.
const LLEGADA = 296
const BANDERA = 326

class Carrera extends Phaser.Scene {
  constructor() {
    super('carrera')
  }

  create() {
    const g = this.add.graphics()
    // Cielo del altiplano: celeste arriba, más claro al horizonte.
    g.fillGradientStyle(0x6ec6ff, 0x6ec6ff, 0xd6f0ff, 0xd6f0ff, 1)
    g.fillRect(0, 0, ANCHO, SUELO)
    // Montañas y el nevado (como el Illimani) al fondo.
    g.fillStyle(0x8d7b9c, 1)
    g.fillTriangle(-20, SUELO, 90, 60, 200, SUELO)
    g.fillTriangle(140, SUELO, 260, 40, 380, SUELO)
    g.fillStyle(0xffffff, 1)
    g.fillTriangle(236, 62, 260, 40, 284, 62)
    // Pampa y camino.
    g.fillStyle(0xc9a86a, 1)
    g.fillRect(0, SUELO, ANCHO, ALTO - SUELO)
    g.fillStyle(0xb08d4f, 1)
    for (let x = 0; x < ANCHO; x += 24) g.fillRect(x, SUELO + 14, 12, 3)
    // Marcas de cada paso: el niño ve cuánto le falta.
    const paso = (LLEGADA - INICIO) / META
    g.fillStyle(0x7a5c2e, 0.5)
    for (let k = 1; k < META; k++) g.fillCircle(INICIO + k * paso, SUELO + 4, 2)
    // La meta: banderita de Bolivia.
    g.fillStyle(0x5b4636, 1)
    g.fillRect(BANDERA, SUELO - 50, 3, 50)
    g.fillStyle(0xd52b1e, 1)
    g.fillRect(BANDERA + 3, SUELO - 50, 24, 6)
    g.fillStyle(0xf9e300, 1)
    g.fillRect(BANDERA + 3, SUELO - 44, 24, 6)
    g.fillStyle(0x007934, 1)
    g.fillRect(BANDERA + 3, SUELO - 38, 24, 6)

    // Nubes que pasan despacio.
    this.nubes = [0, 1].map((k) => {
      const n = this.add.container(60 + k * 170, 24 + k * 16, [
        this.add.ellipse(0, 0, 44, 16, 0xffffff),
        this.add.ellipse(14, -6, 28, 16, 0xffffff),
      ])
      this.tweens.add({
        targets: n,
        x: n.x + 60,
        duration: 9000,
        yoyo: true,
        repeat: -1,
        ease: 'Sine.inOut',
      })
      return n
    })

    this.llama = this.crearLlama()
    this.llama.setPosition(INICIO, SUELO - 4)
    this.paso = paso
    this.pasos = 0
    this.listo?.()
  }

  crearLlama() {
    const lana = 0xf3e6d3
    const oscuro = 0x6b4f3a
    this.patas = [-12, -4, 6, 14].map((x) =>
      this.add.rectangle(x, -8, 4, 16, oscuro).setOrigin(0.5, 0),
    )
    const cuerpo = this.add.ellipse(0, -16, 40, 22, lana)
    const cuello = this.add.rectangle(14, -34, 9, 26, lana)
    const cabeza = this.add.ellipse(20, -48, 18, 12, lana)
    const oreja = this.add.triangle(14, -58, 0, 8, 3, 0, 6, 8, lana)
    const ojo = this.add.circle(23, -50, 1.6, 0x222222)
    // Pompón de colores en la oreja, como en las ferias.
    const ponpon = this.add.circle(15, -60, 3, 0xe4007c)
    const cola = this.add.ellipse(-20, -22, 8, 10, lana)
    return this.add.container(0, 0, [
      ...this.patas,
      cola,
      cuerpo,
      cuello,
      cabeza,
      oreja,
      ponpon,
      ojo,
    ])
  }

  /** Un acierto: la llama trota un paso y levanta polvo. */
  avanzar() {
    this.pasos = Math.min(this.pasos + 1, META)
    const x = INICIO + this.pasos * this.paso
    this.patas.forEach((p, k) =>
      this.tweens.add({ targets: p, angle: k % 2 ? 25 : -25, duration: 90, yoyo: true, repeat: 2 }),
    )
    this.tweens.add({ targets: this.llama, x, duration: 380, ease: 'Quad.out' })
    this.tweens.add({ targets: this.llama, y: SUELO - 12, duration: 120, yoyo: true, repeat: 1 })
    for (let k = 0; k < 5; k++) {
      const polvo = this.add.circle(this.llama.x - 16, SUELO, 3 + k, 0xb08d4f, 0.7)
      this.tweens.add({
        targets: polvo,
        x: polvo.x - 10 - k * 6,
        y: SUELO - 6 - k * 2,
        alpha: 0,
        duration: 450,
        onComplete: () => polvo.destroy(),
      })
    }
    if (this.pasos >= META) this.celebrar()
  }

  /** Un error: tropieza, pero no retrocede. */
  tropezar() {
    this.tweens.add({ targets: this.llama, angle: -12, duration: 90, yoyo: true, repeat: 1 })
  }

  celebrar() {
    const colores = [0xd52b1e, 0xf9e300, 0x007934, 0xe4007c]
    for (let k = 0; k < 24; k++) {
      const c = this.add.rectangle(BANDERA, SUELO - 40, 4, 6, colores[k % 4])
      this.tweens.add({
        targets: c,
        x: BANDERA + Phaser.Math.Between(-80, 30),
        y: Phaser.Math.Between(10, SUELO),
        angle: Phaser.Math.Between(0, 360),
        alpha: 0,
        duration: 1200,
        delay: k * 20,
        onComplete: () => c.destroy(),
      })
    }
  }
}

/**
 * Arma el juego dentro de `contenedor`. Devuelve lo que React necesita:
 * avanzar, tropezar y destruir (al salir, para no dejar el canvas andando).
 */
export function crearCarrera(contenedor) {
  const escena = new Carrera()
  const juego = new Phaser.Game({
    type: Phaser.AUTO,
    parent: contenedor,
    width: ANCHO,
    height: ALTO,
    backgroundColor: '#d6f0ff',
    scene: escena,
    // Se ajusta al ancho del celular sin deformarse.
    scale: { mode: Phaser.Scale.FIT, autoCenter: Phaser.Scale.CENTER_HORIZONTALLY },
    // Sin el banner de Phaser en la consola ni audio propio (CHISPA ya tiene sus sonidos).
    banner: false,
    audio: { noAudio: true },
  })
  const listo = new Promise((r) => (escena.listo = r))
  return {
    avanzar: () => listo.then(() => escena.avanzar()),
    tropezar: () => listo.then(() => escena.tropezar()),
    destruir: () => juego.destroy(true),
  }
}
