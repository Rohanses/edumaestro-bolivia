// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from "vitest";
import { diferido, precargarCuandoQuieto } from "./cargaDiferida.js";

afterEach(() => vi.useRealTimers());

describe("cargaDiferida", () => {
  it("precargar baja el archivo una vez y no rompe si falla la red", async () => {
    const cargar = vi.fn().mockRejectedValue(new Error("sin red"));
    const C = diferido(cargar);
    await expect(C.precargar()).resolves.toBeUndefined();
    expect(cargar).toHaveBeenCalledTimes(1);
  });

  it("sin requestIdleCallback espera y después precarga todas", () => {
    vi.useFakeTimers();
    const original = window.requestIdleCallback;
    delete window.requestIdleCallback;
    const a = { precargar: vi.fn() };
    const b = { precargar: vi.fn() };
    precargarCuandoQuieto([a, b], { esperar: 100 });
    expect(a.precargar).not.toHaveBeenCalled();
    vi.advanceTimersByTime(100);
    expect(a.precargar).toHaveBeenCalled();
    expect(b.precargar).toHaveBeenCalled();
    if (original) window.requestIdleCallback = original;
  });

  it("al salir antes de tiempo no precarga", () => {
    vi.useFakeTimers();
    const original = window.requestIdleCallback;
    delete window.requestIdleCallback;
    const a = { precargar: vi.fn() };
    const cancelar = precargarCuandoQuieto([a], { esperar: 100 });
    cancelar();
    vi.advanceTimersByTime(200);
    expect(a.precargar).not.toHaveBeenCalled();
    if (original) window.requestIdleCallback = original;
  });
});
