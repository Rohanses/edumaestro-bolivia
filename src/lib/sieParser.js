// ─────────────────────────────────────────────────────────────────────────
// Parser de nóminas SIE (Sistema de Información Educativa, Bolivia).
// Puro y sin dependencias del navegador para poder probarlo en Node/Vitest.
//
// Formato real de la nómina "ESTUDIANTES INSCRITOS": el NIVEL, el turno,
// «Año de Escolaridad : N» y «Paralelo : X» vienen en LÍNEAS SEPARADAS (no en
// una sola). Por eso se acumula el contexto del curso a lo largo de las líneas
// y se abre un curso nuevo en cada «Paralelo». Las filas de estudiante traen
// N° · RUDE · Carnet · Nombre · Género · Fecha nac. · Lugar de nacimiento · Matrícula.
// ─────────────────────────────────────────────────────────────────────────

export function normalizeText(value) {
  return String(value ?? "")
    .normalize("NFKC")
    .replace(/[\u200B-\u200D\u2060\uFEFF]/g, "")
    .replace(/\s+/g, " ")
    .trim();
}

export function slug(value) {
  return normalizeText(value)
    .toLowerCase()
    .normalize("NFD")
    .replace(/[\u0300-\u036F]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
}

function buildGroupId(level, grade, parallel, shift) {
  return slug(`${level}-${grade}-${parallel}-${shift}`) || `grupo-${crypto.randomUUID()}`;
}

// Detección de curso en UNA sola línea (formato compacto tipo "Secundaria 1° A").
// Se conserva como respaldo; las nóminas SIE reales usan el acumulador multilínea.
function detectGroupContext(line) {
  const value = normalizeText(line);
  const levelMatch = value.match(
    /(Inicial(?:\s+en\s+Familia\s+Comunitaria)?|Primaria(?:\s+Comunitaria\s+Vocacional)?|Secundaria(?:\s+Comunitaria\s+Productiva)?|Educaci[oó]n\s+Especial|Educaci[oó]n\s+Alternativa|EPJA)/i,
  );
  if (!levelMatch) return null;

  const gradeMatch =
    value.match(/(?:^|\s)(\d{1,2})\s*[°º]?\s*(?:AÑO|GRADO|CURSO)?\s*[-–:]?\s*([A-Z])(?:\s|$)/i) ||
    value.match(/(?:CURSO|GRADO|AÑO)\s*[:-]?\s*(\d{1,2})\s*[°º]?\s*([A-Z])/i);
  if (!gradeMatch) return null;

  const shiftMatch = value.match(/\b(MAÑANA|TARDE|NOCHE|VESPERTINO|NOCTURNO)\b/i);
  const level = normalizeText(levelMatch[1]);
  const grade = normalizeText(gradeMatch[1]);
  const parallel = normalizeText(gradeMatch[2]).toUpperCase();
  const shift = normalizeText(shiftMatch?.[1] || "PENDIENTE").toUpperCase();

  return {
    id: buildGroupId(level, grade, parallel, shift),
    level,
    grade,
    parallel,
    shift,
    label: `${level} · ${grade}° ${parallel}`,
  };
}

function findInstitution(lines) {
  const joined = lines.slice(0, 100).join(" ");
  const explicit = joined.match(
    /(?:UNIDAD\s+EDUCATIVA|CENTRO\s+DE\s+EDUCACI[ÓO]N\s+ALTERNATIVA|CEA|NOMBRE\s+UE)\s*[:-]?\s*(\d{7,12})?\s*[-–:]?\s*([A-ZÁÉÍÓÚÑ0-9][A-ZÁÉÍÓÚÑ0-9 .'-]{2,60})/i,
  );
  const codeOnly = joined.match(/\b(?:C[ÓO]DIGO|SIE)\s*[:-]?\s*(\d{7,12})\b/i);
  return {
    code: normalizeText(explicit?.[1] || codeOnly?.[1] || ""),
    name: normalizeText(explicit?.[2] || "")
      .replace(/\b(?:DISTRITO|GESTI[ÓO]N|NIVEL|TURNO|ESTUDIANTES|SISTEMA|SUB)\b.*$/i, "")
      .replace(/[\s.\-–:]+$/, "")
      .trim(),
  };
}

function parseStudentLine(line, context) {
  const value = normalizeText(line.replace(/\|/g, " "));
  // RUDE = 12-18 dígitos, a veces con una letra final (dígito verificador),
  // no precedido ni seguido de otro dígito (para no morder el N° de fila).
  const rudeMatch = value.match(/(?<!\d)(\d{12,18}[A-Za-z]?)(?!\d)/);
  if (!rudeMatch) return null;

  const afterRude = value.slice(rudeMatch.index + rudeMatch[0].length).trim();
  // El carnet (opcional) va JUSTO tras el RUDE. Si no está (fila partida por el
  // PDF o estudiante sin carnet), se sigue sin él en vez de descartar la fila.
  const ciMatch = afterRude.match(/^(\d{5,10}(?:-[A-Za-z0-9]{1,3})?)\b/);
  const afterCi = (ciMatch ? afterRude.slice(ciMatch[0].length) : afterRude).trim();

  const genderMatch = afterCi.match(/\b([MF])\b/);
  const birthMatch = afterCi.match(
    /\b(\d{1,2}\s+de\s+[a-záéíóú.]+\s+de\s+\d{4}|\d{1,2}[/-]\d{1,2}[/-]\d{4})\b/i,
  );
  const statusMatch = afterCi.match(
    /\b(EFECTIVO|NO\s+INCORPORADO|RETIRADO(?:\s+TRASLADO)?|TRASLADADO|ABANDONO|EGRESADO|PROMOVIDO)\b/i,
  );

  const stopCandidates = [genderMatch?.index, birthMatch?.index, statusMatch?.index].filter(
    (candidate) => Number.isInteger(candidate),
  );
  const nameEnd = stopCandidates.length ? Math.min(...stopCandidates) : afterCi.length;
  const name = normalizeText(afterCi.slice(0, nameEnd))
    .replace(/^\d+\s+/, "")
    .replace(/[^A-ZÁÉÍÓÚÑÜ .'-]/gi, " ")
    .replace(/\s+/g, " ")
    .trim();
  if (name.length < 4) return null;

  const group = context || detectGroupContext(value);
  return {
    rude: rudeMatch[1].toUpperCase(),
    ci: normalizeText(ciMatch?.[1] || ""),
    name: name.toUpperCase(),
    gender: normalizeText(genderMatch?.[1] || "").toUpperCase(),
    birthDate: normalizeText(birthMatch?.[1] || ""),
    enrollment: normalizeText(statusMatch?.[1] || "PENDIENTE DE VALIDACIÓN").toUpperCase(),
    level: group?.level || "PENDIENTE DE VALIDACIÓN",
    grade: group?.grade || "",
    parallel: group?.parallel || "",
    shift: group?.shift || "PENDIENTE",
    groupId: group?.id || "grupo-pendiente",
  };
}

// Encabezados que vienen en líneas separadas en la nómina SIE.
const NIVEL_HEADING_RE =
  /^(Inicial|Primaria|Secundaria|Educaci[oó]n\s+Especial|Educaci[oó]n\s+Alternativa|EPJA|CEA)\b/i;
const TURNO_RE = /^(MAÑANA|TARDE|NOCHE|VESPERTINO|NOCTURNO|DIURNO)$/i;
const GRADO_RE = /A[ñn]o\s+de\s+Escolaridad\s*[:.-]?\s*([0-9]{1,2})/i;
const PARALELO_RE = /Paralelo\s*[:.-]?\s*([A-Za-z0-9]{1,3})\b/i;

export function parseSieLines(lines, fileName) {
  const institution = findInstitution(lines);
  const groupMap = new Map();
  const students = [];
  const warnings = [];

  // Contexto de curso que se va acumulando a lo largo de las líneas.
  let level = "";
  let shift = "PENDIENTE";
  let grade = "";
  let parallel = "";
  let currentGroup = null;

  const abrirCurso = () => {
    if (!grade || !parallel) {
      currentGroup = null;
      return;
    }
    const nivel = level || "PENDIENTE DE VALIDACIÓN";
    const id = buildGroupId(nivel, grade, parallel, shift);
    currentGroup = { id, level: nivel, grade, parallel, shift };
    if (!groupMap.has(id)) {
      groupMap.set(id, {
        ...currentGroup,
        label: `${nivel} · ${grade}° ${parallel}`,
        students: [],
      });
    }
  };

  for (const rawLine of lines) {
    const line = normalizeText(rawLine);
    if (!line) continue;

    // 1) Encabezado de NIVEL (línea corta, sin RUDE ni cifras largas).
    if (line.length < 50 && !/\d{4,}/.test(line) && NIVEL_HEADING_RE.test(line)) {
      level = line;
      continue;
    }
    // 2) Turno (línea sola).
    if (TURNO_RE.test(line)) {
      shift = line.toUpperCase();
      continue;
    }
    // 3) «Año de Escolaridad : N» → fija grado y espera el paralelo.
    const gradoMatch = line.match(GRADO_RE);
    if (gradoMatch && !/\d{6,}/.test(line)) {
      grade = gradoMatch[1];
      parallel = "";
      currentGroup = null;
      continue;
    }
    // 4) «Paralelo : X» → completa el curso y lo abre.
    const paraleloMatch = line.match(PARALELO_RE);
    if (paraleloMatch && !/\d{6,}/.test(line)) {
      parallel = paraleloMatch[1].toUpperCase();
      abrirCurso();
      continue;
    }

    // 5) Fila de estudiante, asignada al curso vigente.
    const student = parseStudentLine(line, currentGroup);
    if (!student) continue;
    if (students.some((item) => item.rude === student.rude)) continue;

    let group = groupMap.get(student.groupId);
    if (!group) {
      group = {
        id: student.groupId,
        level: student.level,
        grade: student.grade || "PENDIENTE",
        parallel: student.parallel || "PENDIENTE",
        shift: student.shift,
        label: student.grade
          ? `${student.level} · ${student.grade}° ${student.parallel}`
          : "Curso pendiente de validación",
        students: [],
      };
      groupMap.set(group.id, group);
    }
    group.students.push(student);
    students.push(student);
  }

  if (!students.length) {
    warnings.push(
      "No se detectaron estudiantes. Verifica que el PDF tenga texto seleccionable y que cada fila incluya al menos el RUDE.",
    );
  }
  if (!institution.name) warnings.push("No se detectó el nombre de la unidad educativa o CEA.");
  if (!institution.code) warnings.push("No se detectó el código SIE de la institución.");
  if ([...groupMap.values()].some((group) => group.id === "grupo-pendiente")) {
    warnings.push("Algunos estudiantes no pudieron asociarse automáticamente a un curso.");
  }

  const groups = [...groupMap.values()].filter((group) => group.students.length > 0);

  // Líneas de ESTRUCTURA para diagnóstico: se descartan las filas de estudiantes
  // (las que traen un RUDE de 12+ dígitos), así el diagnóstico no expone datos
  // personales. Se deduplica y se recorta para que sea copiable.
  const vistas = new Set();
  const estructura = [];
  for (const rawLine of lines) {
    const line = normalizeText(rawLine);
    if (!line || /\d{12,}/.test(line)) continue;
    if (vistas.has(line)) continue;
    vistas.add(line);
    estructura.push(line);
    if (estructura.length >= 120) break;
  }

  return {
    fileName,
    institution,
    groups,
    students,
    warnings,
    estructura,
  };
}
