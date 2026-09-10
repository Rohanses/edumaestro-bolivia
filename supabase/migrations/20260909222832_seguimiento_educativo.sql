begin;
create table public.edu_records (
  owner_id uuid not null references auth.users(id) on delete cascade,
  id text not null,
  kind text not null check (kind in ('student','attendance','evidence','goal','lesson','document','support')),
  payload jsonb not null check (jsonb_typeof(payload) = 'object'),
  revision integer not null default 1 check (revision > 0),
  mutation_id uuid not null,
  deleted boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key(owner_id,id),
  check (length(id) between 1 and 180),
  check (octet_length(payload::text) <= 1048576)
);
alter table public.edu_records enable row level security;
create policy edu_owner_select on public.edu_records for select to authenticated using (owner_id = (select auth.uid()));
create policy edu_owner_insert on public.edu_records for insert to authenticated with check (owner_id = (select auth.uid()));
create policy edu_owner_update on public.edu_records for update to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
grant select,insert,update on public.edu_records to authenticated;
revoke all on public.edu_records from anon;

create table public.edu_record_history (
  owner_id uuid not null,
  id text not null,
  revision integer not null,
  payload jsonb not null,
  kind text not null,
  deleted boolean not null,
  updated_at timestamptz not null,
  primary key(owner_id,id,revision),
  foreign key(owner_id,id) references public.edu_records(owner_id,id) on delete cascade
);
alter table public.edu_record_history enable row level security;
create policy edu_history_read on public.edu_record_history for select to authenticated using (owner_id = (select auth.uid()));
grant select on public.edu_record_history to authenticated;
revoke all on public.edu_record_history from anon;

-- El historial se escribe únicamente desde el trigger, nunca desde el cliente.
create schema if not exists edu_private;
revoke all on schema edu_private from public;
create function edu_private.record_history() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if new.owner_id <> auth.uid() or old.owner_id <> new.owner_id or old.id <> new.id or old.kind <> new.kind then raise exception 'registro_no_autorizado'; end if;
  if new.revision <> old.revision + 1 then raise exception 'conflicto_version'; end if;
  insert into public.edu_record_history values(old.owner_id,old.id,old.revision,old.payload,old.kind,old.deleted,old.updated_at);
  new.updated_at := now();
  return new;
end $$;
revoke all on function edu_private.record_history() from public;
create trigger edu_record_history before update on public.edu_records for each row execute function edu_private.record_history();

create function public.edu_guardar_registro(p_id text,p_kind text,p_payload jsonb,p_revision integer,p_mutation uuid,p_deleted boolean default false)
returns public.edu_records language plpgsql security invoker set search_path = '' as $$
declare r public.edu_records; uid uuid := auth.uid();
begin
  if uid is null then raise exception 'sesion_requerida'; end if;
  select * into r from public.edu_records where owner_id=uid and id=p_id for update;
  if found then
    if r.mutation_id=p_mutation then return r; end if;
    if r.revision <> p_revision or r.kind <> p_kind then raise exception 'conflicto_version'; end if;
    update public.edu_records set payload=p_payload,revision=revision+1,mutation_id=p_mutation,deleted=p_deleted where owner_id=uid and id=p_id returning * into r;
  else
    if p_revision <> 0 then raise exception 'conflicto_version'; end if;
    begin
      insert into public.edu_records(owner_id,id,kind,payload,mutation_id,deleted) values(uid,p_id,p_kind,p_payload,p_mutation,p_deleted) returning * into r;
    exception when unique_violation then raise exception 'conflicto_version';
    end;
  end if;
  return r;
end $$;
revoke all on function public.edu_guardar_registro(text,text,jsonb,integer,uuid,boolean) from public;
grant execute on function public.edu_guardar_registro(text,text,jsonb,integer,uuid,boolean) to authenticated;

create table public.edu_family_reports (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  student_id text not null,
  recipient_id uuid not null references auth.users(id) on delete cascade,
  report jsonb not null check(jsonb_typeof(report)='object'),
  created_at timestamptz not null default now(),
  foreign key(owner_id,student_id) references public.edu_records(owner_id,id),
  check (octet_length(report::text) <= 262144)
);
alter table public.edu_family_reports enable row level security;
create policy edu_report_read on public.edu_family_reports for select to authenticated using ((select auth.uid()) in (owner_id,recipient_id));
create policy edu_report_revoke on public.edu_family_reports for delete to authenticated using (owner_id=(select auth.uid()));
grant select,delete on public.edu_family_reports to authenticated;
revoke all on public.edu_family_reports from anon;
create index edu_report_recipient on public.edu_family_reports(recipient_id,created_at);
create index edu_report_owner on public.edu_family_reports(owner_id,created_at);

-- Resolver el correo confirmado exige acceso limitado a auth.users. Función interna,
-- propietario autenticado explícito y sin acceso a ningún otro dato de la cuenta.
create function edu_private.publish_report(p_student text,p_email text,p_report jsonb)
returns uuid language plpgsql security definer set search_path = '' as $$
declare uid uuid := auth.uid(); recipient uuid; result uuid; safe_report jsonb;
begin
  if uid is null or not exists(select 1 from public.edu_records where owner_id=uid and id=p_student and kind='student' and not deleted) then raise exception 'publicacion_no_disponible'; end if;
  select id into recipient from auth.users where lower(email)=lower(trim(p_email)) and email_confirmed_at is not null limit 1;
  if recipient is null then raise exception 'publicacion_no_disponible'; end if;
  -- Lista permitida de campos. Los datos privados no se añaden desde registros internos.
  safe_report := jsonb_build_object('version',1,'studentId',p_student,'nombre',p_report->'nombre','curso',p_report->'curso','periodo',p_report->'periodo','fecha',p_report->'fecha','notas',p_report->'notas','progreso',p_report->'progreso','asistencia',p_report->'asistencia','objetivos',p_report->'objetivos','evidencias',p_report->'evidencias');
  insert into public.edu_family_reports(owner_id,student_id,recipient_id,report) values(uid,p_student,recipient,safe_report) returning id into result;
  return result;
end $$;
revoke all on function edu_private.publish_report(text,text,jsonb) from public;
grant usage on schema edu_private to authenticated;
grant execute on function edu_private.publish_report(text,text,jsonb) to authenticated;
create function public.edu_publicar_informe(p_student text,p_email text,p_report jsonb) returns uuid language sql security invoker set search_path = '' as $$ select edu_private.publish_report(p_student,p_email,p_report); $$;
revoke all on function public.edu_publicar_informe(text,text,jsonb) from public;
grant execute on function public.edu_publicar_informe(text,text,jsonb) to authenticated;

create table public.edu_family_messages (
  id uuid primary key default gen_random_uuid(),
  report_id uuid not null references public.edu_family_reports(id) on delete cascade,
  author_id uuid not null references auth.users(id),
  body text not null check(length(trim(body)) between 1 and 4000),
  created_at timestamptz not null default now()
);
alter table public.edu_family_messages enable row level security;
create policy edu_messages_read on public.edu_family_messages for select to authenticated using (exists(select 1 from public.edu_family_reports r where r.id=report_id and (select auth.uid()) in (r.owner_id,r.recipient_id)));
create policy edu_messages_send on public.edu_family_messages for insert to authenticated with check (author_id=(select auth.uid()) and exists(select 1 from public.edu_family_reports r where r.id=report_id and (select auth.uid()) in (r.owner_id,r.recipient_id)));
grant select,insert on public.edu_family_messages to authenticated;
revoke all on public.edu_family_messages from anon;
create index edu_messages_report on public.edu_family_messages(report_id,created_at);
insert into storage.buckets(id,name,public,file_size_limit) values('edu-documents','edu-documents',false,20971520) on conflict(id) do nothing;
create policy edu_document_read on storage.objects for select to authenticated using (bucket_id='edu-documents' and (storage.foldername(name))[1]=(select auth.uid())::text);
create policy edu_document_insert on storage.objects for insert to authenticated with check (bucket_id='edu-documents' and (storage.foldername(name))[1]=(select auth.uid())::text);
create policy edu_document_update on storage.objects for update to authenticated using (bucket_id='edu-documents' and (storage.foldername(name))[1]=(select auth.uid())::text) with check (bucket_id='edu-documents' and (storage.foldername(name))[1]=(select auth.uid())::text);
commit;
