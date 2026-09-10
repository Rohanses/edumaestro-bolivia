import { readFile } from 'node:fs/promises'
import assert from 'node:assert/strict'
import { PGlite } from '@electric-sql/pglite'

const db = new PGlite()
await db.exec(
  `create schema storage; create table storage.buckets(id text primary key,name text,public boolean,file_size_limit bigint); create table storage.objects(id uuid default gen_random_uuid(),bucket_id text,name text); alter table storage.objects enable row level security; create function storage.foldername(name text) returns text[] language sql as $$select string_to_array(name,'/')$$;`,
)
await db.exec(
  `create role anon; create role authenticated; create schema auth; create table auth.users(id uuid primary key,email text,email_confirmed_at timestamptz); create function auth.uid() returns uuid language sql as $$ select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$; grant usage on schema auth to authenticated; grant execute on function auth.uid() to authenticated;`,
)
const teacher = '11111111-1111-4111-8111-111111111111',
  family = '22222222-2222-4222-8222-222222222222',
  stranger = '33333333-3333-4333-8333-333333333333'
await db.query(
  `insert into auth.users values ($1,'teacher@example.test',now()),($2,'family@example.test',now()),($3,'other@example.test',now())`,
  [teacher, family, stranger],
)
await db.exec(
  await readFile(
    new URL('../supabase/migrations/20260909222832_seguimiento_educativo.sql', import.meta.url),
    'utf8',
  ),
)
await db.exec(
  'grant usage on schema storage to authenticated; grant select,insert,update on storage.objects to authenticated;',
)
async function asUser(id) {
  await db.exec('reset role; set role authenticated')
  await db.query("select set_config('request.jwt.claim.sub',$1,false)", [id])
}
await asUser(teacher)
await db.query(`insert into storage.objects(bucket_id,name) values('edu-documents',$1)`, [
  `${teacher}/doc1/original`,
])
const mutation = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa'
let result = await db.query(
  `select (public.edu_guardar_registro('s1','student','{"id":"s1","name":"Ejemplo"}',0,$1,false)).*`,
  [mutation],
)
assert.equal(result.rows[0].revision, 1)
await db.query(`select public.edu_guardar_registro('s1','student','{"id":"s1"}',0,$1,false)`, [
  mutation,
])
await assert.rejects(
  db.query(`select public.edu_guardar_registro('s1','student','{}',0,gen_random_uuid(),false)`),
  /conflicto_version/,
)
await db.query(
  `select public.edu_guardar_registro('s1','student','{"name":"Corregido"}',1,gen_random_uuid(),false)`,
)
assert.equal((await db.query('select * from public.edu_record_history')).rows.length, 1)
await assert.rejects(
  db.query(`update public.edu_records set owner_id=$1,revision=3 where id='s1'`, [stranger]),
)
await asUser(stranger)
assert.equal((await db.query('select * from storage.objects')).rows.length, 0)
await assert.rejects(
  db.query(`insert into storage.objects(bucket_id,name) values('edu-documents',$1)`, [
    `${teacher}/otro/original`,
  ]),
)
assert.equal((await db.query('select * from public.edu_records')).rows.length, 0)
await assert.rejects(
  db.query(`select public.edu_publicar_informe('s1','family@example.test','{}')`),
  /publicacion_no_disponible/,
)
await asUser(teacher)
result = await db.query(
  `select public.edu_publicar_informe('s1','family@example.test','{"nombre":"Ejemplo","private":"NO"}') as id`,
)
const reportId = result.rows[0].id
await asUser(family)
result = await db.query('select * from public.edu_family_reports')
assert.equal(result.rows.length, 1)
assert.equal(result.rows[0].report.private, undefined)
assert.equal((await db.query('select * from public.edu_records')).rows.length, 0)
await db.query(
  `insert into public.edu_family_messages(report_id,author_id,body) values($1,$2,'Consulta de prueba')`,
  [reportId, family],
)
await assert.rejects(
  db.query(
    `insert into public.edu_family_messages(report_id,author_id,body) values($1,$2,'Suplantación')`,
    [reportId, teacher],
  ),
)
await asUser(stranger)
assert.equal((await db.query('select * from public.edu_family_reports')).rows.length, 0)
assert.equal((await db.query('select * from public.edu_family_messages')).rows.length, 0)
await assert.rejects(
  db.query(
    `insert into public.edu_family_messages(report_id,author_id,body) values($1,$2,'No autorizado')`,
    [reportId, stranger],
  ),
)
await asUser(teacher)
await db.query('delete from public.edu_family_reports where id=$1', [reportId])
await asUser(family)
assert.equal((await db.query('select * from public.edu_family_reports')).rows.length, 0)
assert.equal((await db.query('select * from public.edu_family_messages')).rows.length, 0)
await db.close()
console.log(
  'Permisos verificados: aislamiento, historial, conflictos, reintento, publicación, mensajes y revocación.',
)
