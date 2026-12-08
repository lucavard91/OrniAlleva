-- Promote shared catalog and stable functions from development commit 6d5508357ee9523978a15f0c35007b30c4c8f2f6.
-- No customer table is imported, deleted, or replaced.
set local lock_timeout='10s';
set local statement_timeout='90s';
-- Recognize the explicit unverified state used by the expanded standards catalog.
alter table public.ob_judging_sheet_templates drop constraint ob_judging_sheet_templates_status_chk;
alter table public.ob_judging_sheet_templates add constraint ob_judging_sheet_templates_status_chk check(status in ('DRAFT','PARTIAL','VERIFIED','SUPERSEDED','UNAVAILABLE','UNVERIFIED'));
do $promotion$
declare t text; actual text; expected text; assignments text; n bigint; before_users jsonb:='{}'::jsonb;
begin
 if (select count(*) from ob_release_341840.catalog_rows)<>3404 then raise exception 'Incomplete staged catalog';end if;
 -- Fingerprints contain no personal values and detect accidental changes.
 foreach t in array array['alimentazione','allevamenti','anellini','calendario','checklist_settimanale','contabilita','contatti_allevatori','coppie','foi_valutazioni','gabbie','gabbie_soggetti','genealogia','notifiche_stato','ob_guest_cleanup_queue','ob_subject_genotype_states','ornibreed_pagamenti','ornibreed_partner_utenti','profili_utenti','riproduzione','salute','schede_giudizio','soggetti','soggetti_foto','stagioni_riproduttive','valutazioni_ai','valutazioni_ia','valutazioni_mostre'] loop
 execute format('select md5(coalesce(jsonb_agg(to_jsonb(r) order by to_jsonb(r)::text),''[]''::jsonb)::text) from public.%I r',t) into actual;
 before_users:=before_users||jsonb_build_object(t,actual);
 end loop;
 lock table public.ob_sources in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_sources r;
 if actual<>'000e8ef3f9e571cbb0836555c2d63f4e' then raise exception 'Catalog changed concurrently: ob_sources';end if;
 lock table public.ob_taxa in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_taxa r;
 if actual<>'806d7b47f696a143464e3f43864e7961' then raise exception 'Catalog changed concurrently: ob_taxa';end if;
 lock table public.ob_breeds in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_breeds r;
 if actual<>'510e6ebd1b52f410e41f96ff63872bd3' then raise exception 'Catalog changed concurrently: ob_breeds';end if;
 lock table public.ob_mutations in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_mutations r;
 if actual<>'c0e601f6274752ba38e794bda2e46b76' then raise exception 'Catalog changed concurrently: ob_mutations';end if;
 lock table public.ob_genetic_rules in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_genetic_rules r;
 if actual<>'e4f6238449f42ee0c89a3f5e907f98a3' then raise exception 'Catalog changed concurrently: ob_genetic_rules';end if;
 lock table public.ob_allelic_loci in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_allelic_loci r;
 if actual<>'540534e20378a0d37bd5e90c507fe571' then raise exception 'Catalog changed concurrently: ob_allelic_loci';end if;
 lock table public.ob_allelic_locus_mutations in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_allelic_locus_mutations r;
 if actual<>'2bffadd71037b76fc048fff2d09568e2' then raise exception 'Catalog changed concurrently: ob_allelic_locus_mutations';end if;
 lock table public.ob_phenotype_components in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_phenotype_components r;
 if actual<>'fbaba5bfd8600b39081594cde40ebd3d' then raise exception 'Catalog changed concurrently: ob_phenotype_components';end if;
 lock table public.ob_canary_color_combinations in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_canary_color_combinations r;
 if actual<>'0d9e2640ab840ab1a659abecec773064' then raise exception 'Catalog changed concurrently: ob_canary_color_combinations';end if;
 lock table public.ob_exhibition_variants in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_exhibition_variants r;
 if actual<>'6422c4992cf26858e5ae88a39cc5f980' then raise exception 'Catalog changed concurrently: ob_exhibition_variants';end if;
 lock table public.ob_exhibition_variant_mutations in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_exhibition_variant_mutations r;
 if actual<>'380f669254d1b5602420fff297a9dd4d' then raise exception 'Catalog changed concurrently: ob_exhibition_variant_mutations';end if;
 lock table public.ob_standard_versions in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_standard_versions r;
 if actual<>'6f9721c7304591e9ac79e53cb0f1abf6' then raise exception 'Catalog changed concurrently: ob_standard_versions';end if;
 lock table public.ob_standard_criteria in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_standard_criteria r;
 if actual<>'98040dafc4b5f62a0920fb89367ad7f2' then raise exception 'Catalog changed concurrently: ob_standard_criteria';end if;
 lock table public.ob_judging_sheet_templates in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_judging_sheet_templates r;
 if actual<>'1176a6aab2e64cf272e73e9e45f57f95' then raise exception 'Catalog changed concurrently: ob_judging_sheet_templates';end if;
 lock table public.ob_judging_sheet_fields in share row exclusive mode;
 select md5(coalesce(jsonb_agg(to_jsonb(r) order by id),'[]'::jsonb)::text) into actual from public.ob_judging_sheet_fields r;
 if actual<>'e2e39bdce381eb074c17444626f1a961' then raise exception 'Catalog changed concurrently: ob_judging_sheet_fields';end if;
 insert into public.ob_sources select (jsonb_populate_record(null::public.ob_sources,payload)).* from ob_release_341840.catalog_rows where table_name='ob_sources' on conflict(id) do update set "organization_id"=excluded."organization_id","title"=excluded."title","url"=excluded."url","document_date"=excluded."document_date","version_label"=excluded."version_label","status"=excluded."status","metadata"=excluded."metadata";
 insert into public.ob_taxa select (jsonb_populate_record(null::public.ob_taxa,payload)).* from ob_release_341840.catalog_rows where table_name='ob_taxa' on conflict(id) do update set "scientific_name"=excluded."scientific_name","common_name"=excluded."common_name","rank"=excluded."rank","parent_id"=excluded."parent_id","aliases"=excluded."aliases","group_code"=excluded."group_code","active"=excluded."active","metadata"=excluded."metadata";
 insert into public.ob_breeds select (jsonb_populate_record(null::public.ob_breeds,payload)).* from ob_release_341840.catalog_rows where table_name='ob_breeds' on conflict(id) do update set "taxon_id"=excluded."taxon_id","name"=excluded."name","group_code"=excluded."group_code","aliases"=excluded."aliases","status"=excluded."status","source_id"=excluded."source_id","metadata"=excluded."metadata";
 insert into public.ob_mutations select (jsonb_populate_record(null::public.ob_mutations,payload)).* from ob_release_341840.catalog_rows where table_name='ob_mutations' on conflict(id) do update set "taxon_id"=excluded."taxon_id","breed_id"=excluded."breed_id","name"=excluded."name","aliases"=excluded."aliases","inheritance_mode"=excluded."inheritance_mode","sex_linked"=excluded."sex_linked","dominance"=excluded."dominance","lethal_rule"=excluded."lethal_rule","standardized"=excluded."standardized","status"=excluded."status","source_id"=excluded."source_id","metadata"=excluded."metadata";
 insert into public.ob_genetic_rules select (jsonb_populate_record(null::public.ob_genetic_rules,payload)).* from ob_release_341840.catalog_rows where table_name='ob_genetic_rules' on conflict(id) do update set "taxon_id"=excluded."taxon_id","mutation_id"=excluded."mutation_id","rule_type"=excluded."rule_type","inheritance_mode"=excluded."inheritance_mode","sex_linked"=excluded."sex_linked","dominance"=excluded."dominance","lethal"=excluded."lethal","carrier_inference_from_photo"=excluded."carrier_inference_from_photo","male_rule"=excluded."male_rule","female_rule"=excluded."female_rule","offspring_rule"=excluded."offspring_rule","source_id"=excluded."source_id","status"=excluded."status","metadata"=excluded."metadata";
 insert into public.ob_allelic_loci select (jsonb_populate_record(null::public.ob_allelic_loci,payload)).* from ob_release_341840.catalog_rows where table_name='ob_allelic_loci' on conflict(id) do update set "taxon_id"=excluded."taxon_id","locus_code"=excluded."locus_code","locus_name"=excluded."locus_name","inheritance_mode"=excluded."inheritance_mode","source_id"=excluded."source_id","status"=excluded."status","metadata"=excluded."metadata","created_at"=excluded."created_at";
 insert into public.ob_allelic_locus_mutations select (jsonb_populate_record(null::public.ob_allelic_locus_mutations,payload)).* from ob_release_341840.catalog_rows where table_name='ob_allelic_locus_mutations' on conflict(id) do update set "locus_id"=excluded."locus_id","mutation_id"=excluded."mutation_id","allele_code"=excluded."allele_code","allele_rank"=excluded."allele_rank","source_id"=excluded."source_id","status"=excluded."status","metadata"=excluded."metadata";
 insert into public.ob_phenotype_components select (jsonb_populate_record(null::public.ob_phenotype_components,payload)).* from ob_release_341840.catalog_rows where table_name='ob_phenotype_components' on conflict(id) do update set "taxon_id"=excluded."taxon_id","component_type"=excluded."component_type","code"=excluded."code","name"=excluded."name","aliases"=excluded."aliases","genetically_independent"=excluded."genetically_independent","standardized"=excluded."standardized","status"=excluded."status","source_id"=excluded."source_id","metadata"=excluded."metadata";
 insert into public.ob_canary_color_combinations overriding system value select (jsonb_populate_record(null::public.ob_canary_color_combinations,payload)).* from ob_release_341840.catalog_rows where table_name='ob_canary_color_combinations' on conflict(id) do update set "name"=excluded."name","base_type"=excluded."base_type","additional_factor"=excluded."additional_factor","lipochrome"=excluded."lipochrome","category"=excluded."category","review_status"=excluded."review_status","source_url"=excluded."source_url","metadata"=excluded."metadata","created_at"=excluded."created_at";
 insert into public.ob_exhibition_variants select (jsonb_populate_record(null::public.ob_exhibition_variants,payload)).* from ob_release_341840.catalog_rows where table_name='ob_exhibition_variants' on conflict(id) do update set "taxon_id"=excluded."taxon_id","form_id"=excluded."form_id","name"=excluded."name","aliases"=excluded."aliases","variant_type"=excluded."variant_type","status"=excluded."status","standardized"=excluded."standardized","source_id"=excluded."source_id","metadata"=excluded."metadata","active"=excluded."active","created_at"=excluded."created_at","updated_at"=excluded."updated_at";
 insert into public.ob_exhibition_variant_mutations select (jsonb_populate_record(null::public.ob_exhibition_variant_mutations,payload)).* from ob_release_341840.catalog_rows where table_name='ob_exhibition_variant_mutations' on conflict(id) do update set "variant_id"=excluded."variant_id","mutation_id"=excluded."mutation_id","role"=excluded."role","metadata"=excluded."metadata";
 insert into public.ob_standard_versions select (jsonb_populate_record(null::public.ob_standard_versions,payload)).* from ob_release_341840.catalog_rows where table_name='ob_standard_versions' on conflict(id) do update set "organization_id"=excluded."organization_id","taxon_id"=excluded."taxon_id","breed_id"=excluded."breed_id","mutation_id"=excluded."mutation_id","title"=excluded."title","version_label"=excluded."version_label","effective_from"=excluded."effective_from","effective_to"=excluded."effective_to","is_current"=excluded."is_current","status"=excluded."status","source_id"=excluded."source_id","metadata"=excluded."metadata","form_id"=excluded."form_id","exhibition_variant_id"=excluded."exhibition_variant_id";
 insert into public.ob_standard_criteria select (jsonb_populate_record(null::public.ob_standard_criteria,payload)).* from ob_release_341840.catalog_rows where table_name='ob_standard_criteria' on conflict(id) do update set "standard_version_id"=excluded."standard_version_id","criterion_name"=excluded."criterion_name","official_max"=excluded."official_max","official_range"=excluded."official_range","ideal"=excluded."ideal","defects"=excluded."defects","exclusions"=excluded."exclusions","quality_band"=excluded."quality_band","photo_observability"=excluded."photo_observability","ai_enabled"=excluded."ai_enabled","numeric_scoring_enabled"=excluded."numeric_scoring_enabled","sort_order"=excluded."sort_order","metadata"=excluded."metadata";
 insert into public.ob_judging_sheet_templates select (jsonb_populate_record(null::public.ob_judging_sheet_templates,payload)).* from ob_release_341840.catalog_rows where table_name='ob_judging_sheet_templates' on conflict(id) do update set "organization_id"=excluded."organization_id","standard_version_id"=excluded."standard_version_id","taxon_id"=excluded."taxon_id","breed_id"=excluded."breed_id","mutation_id"=excluded."mutation_id","group_code"=excluded."group_code","sex"=excluded."sex","title"=excluded."title","version_label"=excluded."version_label","effective_from"=excluded."effective_from","effective_to"=excluded."effective_to","source_id"=excluded."source_id","status"=excluded."status","is_current"=excluded."is_current","official_sheet"=excluded."official_sheet","numeric_scoring_enabled"=excluded."numeric_scoring_enabled","manual_fallback_enabled"=excluded."manual_fallback_enabled","resolution_priority"=excluded."resolution_priority","metadata"=excluded."metadata","created_at"=excluded."created_at","updated_at"=excluded."updated_at","form_id"=excluded."form_id","exhibition_variant_id"=excluded."exhibition_variant_id";
 insert into public.ob_judging_sheet_fields select (jsonb_populate_record(null::public.ob_judging_sheet_fields,payload)).* from ob_release_341840.catalog_rows where table_name='ob_judging_sheet_fields' on conflict(id) do update set "template_id"=excluded."template_id","standard_criterion_id"=excluded."standard_criterion_id","field_code"=excluded."field_code","criterion_name"=excluded."criterion_name","official_max"=excluded."official_max","official_range"=excluded."official_range","required"=excluded."required","numeric_field"=excluded."numeric_field","sort_order"=excluded."sort_order","metadata"=excluded."metadata","created_at"=excluded."created_at";
 if (select count(*) from public.ob_sources)<>236 then raise exception 'Unexpected count: ob_sources';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_sources r on r.id::text=s.id where s.table_name='ob_sources' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_sources';end if;
 if (select count(*) from public.ob_taxa)<>458 then raise exception 'Unexpected count: ob_taxa';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_taxa r on r.id::text=s.id where s.table_name='ob_taxa' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_taxa';end if;
 if (select count(*) from public.ob_breeds)<>41 then raise exception 'Unexpected count: ob_breeds';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_breeds r on r.id::text=s.id where s.table_name='ob_breeds' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_breeds';end if;
 if (select count(*) from public.ob_mutations)<>710 then raise exception 'Unexpected count: ob_mutations';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_mutations r on r.id::text=s.id where s.table_name='ob_mutations' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_mutations';end if;
 if (select count(*) from public.ob_genetic_rules)<>716 then raise exception 'Unexpected count: ob_genetic_rules';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_genetic_rules r on r.id::text=s.id where s.table_name='ob_genetic_rules' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_genetic_rules';end if;
 if (select count(*) from public.ob_allelic_loci)<>19 then raise exception 'Unexpected count: ob_allelic_loci';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_allelic_loci r on r.id::text=s.id where s.table_name='ob_allelic_loci' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_allelic_loci';end if;
 if (select count(*) from public.ob_allelic_locus_mutations)<>40 then raise exception 'Unexpected count: ob_allelic_locus_mutations';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_allelic_locus_mutations r on r.id::text=s.id where s.table_name='ob_allelic_locus_mutations' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_allelic_locus_mutations';end if;
 if (select count(*) from public.ob_phenotype_components)<>105 then raise exception 'Unexpected count: ob_phenotype_components';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_phenotype_components r on r.id::text=s.id where s.table_name='ob_phenotype_components' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_phenotype_components';end if;
 if (select count(*) from public.ob_canary_color_combinations)<>802 then raise exception 'Unexpected count: ob_canary_color_combinations';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_canary_color_combinations r on r.id::text=s.id where s.table_name='ob_canary_color_combinations' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_canary_color_combinations';end if;
 if (select count(*) from public.ob_exhibition_variants)<>165 then raise exception 'Unexpected count: ob_exhibition_variants';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_exhibition_variants r on r.id::text=s.id where s.table_name='ob_exhibition_variants' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_exhibition_variants';end if;
 if (select count(*) from public.ob_exhibition_variant_mutations)<>123 then raise exception 'Unexpected count: ob_exhibition_variant_mutations';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_exhibition_variant_mutations r on r.id::text=s.id where s.table_name='ob_exhibition_variant_mutations' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_exhibition_variant_mutations';end if;
 if (select count(*) from public.ob_standard_versions)<>168 then raise exception 'Unexpected count: ob_standard_versions';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_standard_versions r on r.id::text=s.id where s.table_name='ob_standard_versions' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_standard_versions';end if;
 if (select count(*) from public.ob_standard_criteria)<>396 then raise exception 'Unexpected count: ob_standard_criteria';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_standard_criteria r on r.id::text=s.id where s.table_name='ob_standard_criteria' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_standard_criteria';end if;
 if (select count(*) from public.ob_judging_sheet_templates)<>168 then raise exception 'Unexpected count: ob_judging_sheet_templates';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_judging_sheet_templates r on r.id::text=s.id where s.table_name='ob_judging_sheet_templates' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_judging_sheet_templates';end if;
 if (select count(*) from public.ob_judging_sheet_fields)<>1051 then raise exception 'Unexpected count: ob_judging_sheet_fields';end if;
 if exists(select from ob_release_341840.catalog_rows s left join public.ob_judging_sheet_fields r on r.id::text=s.id where s.table_name='ob_judging_sheet_fields' and to_jsonb(r) is distinct from s.payload) then raise exception 'Catalog differs: ob_judging_sheet_fields';end if;
 for t,expected in select key,value#>>'{}' from jsonb_each(before_users) loop
 execute format('select md5(coalesce(jsonb_agg(to_jsonb(r) order by to_jsonb(r)::text),''[]''::jsonb)::text) from public.%I r',t) into actual;
 if actual<>expected then raise exception 'Customer data changed during promotion: %',t;end if;
 end loop;
end $promotion$;
create or replace view public.ob_global_verified_genetic_rules with (security_invoker=true) as
 SELECT g.id AS genetic_rule_id,
    g.taxon_id,
    m.name AS mutation_name,
    g.mutation_id,
    g.inheritance_mode,
    g.sex_linked,
    g.dominance,
    g.lethal,
    g.source_id,
        CASE
            WHEN g.status <> 'VERIFIED'::text THEN 'NOT_VERIFIED'::text
            WHEN g.source_id IS NULL THEN 'SOURCE_REQUIRED'::text
            WHEN COALESCE(g.carrier_inference_from_photo, false) THEN 'PHOTO_INFERENCE_BLOCKED'::text
            WHEN g.inheritance_mode = 'BLUE_LOCUS_ALLELIC'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Agapornis fischeri'::text AND m.name = 'Blu 1'::text OR t.scientific_name = 'Agapornis fischeri'::text AND m.name = 'Blu 2'::text OR t.scientific_name = 'Agapornis nigrigenis'::text AND m.name = 'Blu 1'::text OR t.scientific_name = 'Agapornis nigrigenis'::text AND m.name = 'Blu 2'::text OR t.scientific_name = 'Melopsittacus undulatus'::text AND m.name = 'Faccia Dorata'::text OR t.scientific_name = 'Melopsittacus undulatus'::text AND m.name = 'Faccia Gialla Tipo 1'::text OR t.scientific_name = 'Melopsittacus undulatus'::text AND m.name = 'Faccia Gialla Tipo 2'::text OR t.scientific_name = 'Psittacula cyanocephala'::text AND m.name = 'Aqua'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'SPECIES_AUTOSOMAL_ALLELIC_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Spinus cucullatus'::text AND m.name = 'Pastello Bruno'::text OR t.scientific_name = 'Spinus spinus'::text AND m.name = 'Pastello Bruno'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'Z_LINKED_TWO_LOCI_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN g.inheritance_mode = 'AUTOSOMAL_SEX_LINKED_COMBINATION'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND t.scientific_name = 'Platycercus elegans'::text AND m.name = 'Cannella-Blu'::text)) AND (g.metadata ->> 'runtime_model'::text) = 'AUTOSOMAL_BLUE_Z_CINNAMON_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Carduelis carduelis'::text AND m.name = 'Satiné'::text OR t.scientific_name = 'Chloris chloris'::text AND m.name = 'Satiné'::text OR t.scientific_name = 'Pyrrhula pyrrhula'::text AND m.name = 'Pastello Bruno'::text OR t.scientific_name = 'Acanthis flammea'::text AND m.name = 'Pastello Bruno'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'Z_LINKED_TWO_LOCI_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN g.inheritance_mode = 'BLUE_LOCUS_ALLELIC'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Amazona aestiva'::text AND m.name = 'Parblue Italiano'::text OR t.scientific_name = 'Psittacula alexandri'::text AND m.name = 'Blu'::text OR t.scientific_name = 'Psittacula eupatria'::text AND m.name = 'Parblue Aqua'::text OR t.scientific_name = 'Psittacula eupatria'::text AND m.name = 'Turchese'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'SPECIES_AUTOSOMAL_ALLELIC_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND m.name = 'Isabella'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = ANY (ARRAY['Carduelis carduelis'::text, 'Chloris chloris'::text, 'Carduelis chloris'::text])))) AND (g.metadata ->> 'runtime_model'::text) = 'FRINGILLID_BRUNO_AGATA_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND m.name = 'Isabella'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND t.scientific_name = 'Serinus canaria domestica'::text)) AND (g.metadata ->> 'runtime_model'::text) = 'CANARY_BRUNO_AGATA_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'READY'::text
            WHEN lower(COALESCE(m.metadata ->> 'specific_engine_required'::text, 'false'::text)) = 'true'::text THEN 'SPECIFIC_ENGINE_REQUIRED'::text
            WHEN lower(COALESCE(g.metadata ->> 'phase_aware'::text, 'false'::text)) = 'true'::text THEN 'PHASE_AWARE'::text
            WHEN g.inheritance_mode = ANY (ARRAY['AUTOSOMAL_RECESSIVE'::text, 'AUTOSOMAL_DOMINANT'::text, 'AUTOSOMAL_INCOMPLETE_DOMINANT'::text, 'SEX_LINKED_RECESSIVE'::text, 'SEX_LINKED_DOMINANT'::text]) THEN 'READY'::text
            ELSE 'SPECIFIC_ENGINE_REQUIRED'::text
        END AS runtime_status,
        CASE
            WHEN g.inheritance_mode = 'BLUE_LOCUS_ALLELIC'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Agapornis fischeri'::text AND m.name = 'Blu 1'::text OR t.scientific_name = 'Agapornis fischeri'::text AND m.name = 'Blu 2'::text OR t.scientific_name = 'Agapornis nigrigenis'::text AND m.name = 'Blu 1'::text OR t.scientific_name = 'Agapornis nigrigenis'::text AND m.name = 'Blu 2'::text OR t.scientific_name = 'Melopsittacus undulatus'::text AND m.name = 'Faccia Dorata'::text OR t.scientific_name = 'Melopsittacus undulatus'::text AND m.name = 'Faccia Gialla Tipo 1'::text OR t.scientific_name = 'Melopsittacus undulatus'::text AND m.name = 'Faccia Gialla Tipo 2'::text OR t.scientific_name = 'Psittacula cyanocephala'::text AND m.name = 'Aqua'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'SPECIES_AUTOSOMAL_ALLELIC_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'SPECIES_AUTOSOMAL_ALLELIC_V1'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Spinus cucullatus'::text AND m.name = 'Pastello Bruno'::text OR t.scientific_name = 'Spinus spinus'::text AND m.name = 'Pastello Bruno'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'Z_LINKED_TWO_LOCI_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'Z_LINKED_TWO_LOCI_NO_DOUBLE_HET_V1'::text
            WHEN g.inheritance_mode = 'AUTOSOMAL_SEX_LINKED_COMBINATION'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND t.scientific_name = 'Platycercus elegans'::text AND m.name = 'Cannella-Blu'::text)) AND (g.metadata ->> 'runtime_model'::text) = 'AUTOSOMAL_BLUE_Z_CINNAMON_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'AUTOSOMAL_BLUE_Z_CINNAMON_V1'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Carduelis carduelis'::text AND m.name = 'Satiné'::text OR t.scientific_name = 'Chloris chloris'::text AND m.name = 'Satiné'::text OR t.scientific_name = 'Pyrrhula pyrrhula'::text AND m.name = 'Pastello Bruno'::text OR t.scientific_name = 'Acanthis flammea'::text AND m.name = 'Pastello Bruno'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'Z_LINKED_TWO_LOCI_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'Z_LINKED_TWO_LOCI_NO_DOUBLE_HET_V1'::text
            WHEN g.inheritance_mode = 'BLUE_LOCUS_ALLELIC'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = 'Amazona aestiva'::text AND m.name = 'Parblue Italiano'::text OR t.scientific_name = 'Psittacula alexandri'::text AND m.name = 'Blu'::text OR t.scientific_name = 'Psittacula eupatria'::text AND m.name = 'Parblue Aqua'::text OR t.scientific_name = 'Psittacula eupatria'::text AND m.name = 'Turchese'::text))) AND (g.metadata ->> 'runtime_model'::text) = 'SPECIES_AUTOSOMAL_ALLELIC_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'SPECIES_AUTOSOMAL_ALLELIC_V1'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND m.name = 'Isabella'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND (t.scientific_name = ANY (ARRAY['Carduelis carduelis'::text, 'Chloris chloris'::text, 'Carduelis chloris'::text])))) AND (g.metadata ->> 'runtime_model'::text) = 'FRINGILLID_BRUNO_AGATA_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'FRINGILLID_BRUNO_AGATA_NO_DOUBLE_HET_V1'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_COMBINATION'::text AND m.name = 'Isabella'::text AND (EXISTS ( SELECT 1
               FROM ob_taxa t
              WHERE t.id = m.taxon_id AND t.scientific_name = 'Serinus canaria domestica'::text)) AND (g.metadata ->> 'runtime_model'::text) = 'CANARY_BRUNO_AGATA_NO_DOUBLE_HET_V1'::text AND (g.metadata ->> 'verified_rule_end_to_end_tested'::text) = 'true'::text AND (m.metadata ->> 'specific_runtime_tested'::text) = 'true'::text THEN 'CANARY_BRUNO_AGATA_NO_DOUBLE_HET_V1'::text
            WHEN lower(COALESCE(m.metadata ->> 'specific_engine_required'::text, 'false'::text)) = 'true'::text THEN m.metadata ->> 'required_engine'::text
            WHEN lower(COALESCE(g.metadata ->> 'phase_aware'::text, 'false'::text)) = 'true'::text THEN 'Z_LINKED_PHASE_RUNTIME'::text
            WHEN g.inheritance_mode = 'AUTOSOMAL_RECESSIVE'::text THEN 'AUTOSOMAL_RECESSIVE_V2'::text
            WHEN g.inheritance_mode = ANY (ARRAY['AUTOSOMAL_DOMINANT'::text, 'AUTOSOMAL_INCOMPLETE_DOMINANT'::text]) THEN 'AUTOSOMAL_FACTOR_RUNTIME'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_RECESSIVE'::text THEN 'Z_LINKED_RECESSIVE_RUNTIME'::text
            WHEN g.inheritance_mode = 'SEX_LINKED_DOMINANT'::text THEN 'Z_LINKED_DOMINANT_RUNTIME'::text
            ELSE NULL::text
        END AS runtime_engine,
    false AS carrier_inference_from_photo
   FROM ob_genetic_rules g
     JOIN ob_mutations m ON m.id = g.mutation_id;
create or replace view public.ob_judging_route_audit with (security_invoker=true) as
 SELECT t.id AS taxon_id,
    t.common_name AS species_name,
    b.id AS breed_id,
    b.name AS breed_name,
    sv.id AS standard_version_id,
    sv.title AS standard_title,
    sv.version_label AS standard_version,
    sv.status AS standard_status,
    jt.id AS template_id,
    jt.title AS template_title,
    jt.version_label AS template_version,
    jt.status AS template_status,
    jt.is_current AS template_current,
    ( SELECT count(*) AS count
           FROM ob_judging_sheet_fields jf
          WHERE jf.template_id = jt.id) AS field_count
   FROM ob_taxa t
     LEFT JOIN ob_breeds b ON b.taxon_id = t.id AND upper(COALESCE(b.status, 'ACTIVE'::text)) <> 'SUPERSEDED'::text
     LEFT JOIN ob_standard_versions sv ON sv.taxon_id = t.id AND NOT sv.breed_id IS DISTINCT FROM b.id AND sv.is_current AND upper(COALESCE(sv.status, 'PARTIAL'::text)) <> 'SUPERSEDED'::text
     LEFT JOIN ob_judging_sheet_templates jt ON jt.standard_version_id = sv.id AND jt.is_current AND upper(COALESCE(jt.status, 'PARTIAL'::text)) <> 'SUPERSEDED'::text
  WHERE t.active = true
UNION ALL
 SELECT t.id AS taxon_id,
    t.common_name AS species_name,
    NULL::uuid AS breed_id,
    NULL::text AS breed_name,
    sv.id AS standard_version_id,
    sv.title AS standard_title,
    sv.version_label AS standard_version,
    sv.status AS standard_status,
    jt.id AS template_id,
    jt.title AS template_title,
    jt.version_label AS template_version,
    jt.status AS template_status,
    jt.is_current AS template_current,
    ( SELECT count(*) AS count
           FROM ob_judging_sheet_fields jf
          WHERE jf.template_id = jt.id) AS field_count
   FROM ob_taxa t
     JOIN ob_standard_versions sv ON sv.taxon_id = t.id AND sv.breed_id IS NULL AND sv.is_current AND upper(COALESCE(sv.status, 'PARTIAL'::text)) <> 'SUPERSEDED'::text
     JOIN ob_judging_sheet_templates jt ON jt.standard_version_id = sv.id AND jt.taxon_id = t.id AND jt.breed_id IS NULL AND jt.is_current AND upper(COALESCE(jt.status, 'PARTIAL'::text)) <> 'SUPERSEDED'::text
  WHERE t.active AND (EXISTS ( SELECT 1
           FROM ob_breeds b
          WHERE b.taxon_id = t.id AND upper(COALESCE(b.status, 'ACTIVE'::text)) <> 'SUPERSEDED'::text));
alter view public.ob_autosomal_factor_safety_rules set(security_invoker=true);
alter view public.ob_canarino_catalogo_selettore_v1 set(security_invoker=true);
alter view public.ob_canarino_catalogo_selettore_v2 set(security_invoker=true);
alter view public.ob_canarino_denominazioni_v1 set(security_invoker=true);
alter view public.ob_canarino_denominazioni_v2 set(security_invoker=true);
alter view public.ob_canarino_denominazioni_v3 set(security_invoker=true);
alter view public.ob_canarino_denominazioni_v4 set(security_invoker=true);
alter view public.ob_canary_color_search_index set(security_invoker=true);
alter view public.ob_cardellino_forms_runtime set(security_invoker=true);
alter view public.ob_fringillidi_genetic_master set(security_invoker=true);
alter view public.ob_fringillidi_pairing_genetic_rules set(security_invoker=true);
alter view public.ob_fringillidi_species_runtime_status set(security_invoker=true);
alter view public.ob_genetic_rule_runtime_registry set(security_invoker=true);
alter view public.ob_global_catalog_quality_v1 set(security_invoker=true);
alter view public.ob_global_genetic_research_pending set(security_invoker=true);
alter view public.ob_global_genetic_runtime_router set(security_invoker=true);
alter view public.ob_global_genetic_runtime_summary set(security_invoker=true);
alter view public.ob_global_mutation_runtime_state set(security_invoker=true);
alter view public.ob_global_taxon_genetic_coverage set(security_invoker=true);
alter view public.ob_global_verified_genetic_rules set(security_invoker=true);
alter view public.ob_judging_route_audit set(security_invoker=true);
alter view public.ob_pairing_allelic_runtime set(security_invoker=true);
alter view public.ob_pairing_autosomal_factor_runtime set(security_invoker=true);
alter view public.ob_pairing_autosomal_factor_safe_runtime set(security_invoker=true);
alter view public.ob_pairing_autosomal_recessive_runtime set(security_invoker=true);
alter view public.ob_pairing_autosomal_recessive_v2 set(security_invoker=true);
alter view public.ob_pairing_candidates set(security_invoker=true);
alter view public.ob_pairing_decision_runtime set(security_invoker=true);
alter view public.ob_pairing_genetic_engine_v1 set(security_invoker=true);
alter view public.ob_pairing_genetic_runtime set(security_invoker=true);
alter view public.ob_pairing_global_genetic_route set(security_invoker=true);
alter view public.ob_pairing_kinship_runtime_v2 set(security_invoker=true);
alter view public.ob_pairing_zlinked_dominant_runtime set(security_invoker=true);
alter view public.ob_pairing_zlinked_phase_runtime set(security_invoker=true);
alter view public.ob_pairing_zlinked_recessive_runtime set(security_invoker=true);
alter view public.ob_phase_combination_components set(security_invoker=true);
alter view public.ob_psittaciformi_allelic_mutation_runtime set(security_invoker=true);
alter view public.ob_psittaciformi_final_research_status set(security_invoker=true);
alter view public.ob_psittaciformi_genetic_engine_router set(security_invoker=true);
alter view public.ob_psittaciformi_genetic_master set(security_invoker=true);
alter view public.ob_psittaciformi_genetic_research_queue set(security_invoker=true);
alter view public.ob_psittaciformi_mutation_engine_router set(security_invoker=true);
alter view public.ob_psittaciformi_pairing_genetic_rules set(security_invoker=true);
alter view public.ob_psittaciformi_runtime_pending set(security_invoker=true);
alter view public.ob_psittaciformi_runtime_pending_v2 set(security_invoker=true);
alter view public.ob_psittaciformi_runtime_ready_rules set(security_invoker=true);
alter view public.ob_psittaciformi_runtime_ready_v2 set(security_invoker=true);
alter view public.ob_psittaciformi_runtime_summary set(security_invoker=true);
alter view public.ob_psittaciformi_species_catalog_state set(security_invoker=true);
alter view public.ob_psittaciformi_species_runtime_status set(security_invoker=true);
alter view public.ob_psittaciformi_species_runtime_status_v2 set(security_invoker=true);
alter view public.ob_subject_autosomal_factor_state set(security_invoker=true);
alter view public.ob_subject_catalog set(security_invoker=true);
alter view public.ob_subject_genetic_runtime_route set(security_invoker=true);
alter view public.ob_subject_genetic_state set(security_invoker=true);
alter view public.ob_subject_genetic_state_v2 set(security_invoker=true);
alter view public.ob_subject_latest_ai_evaluation set(security_invoker=true);
alter view public.ob_subject_latest_foi_evaluation set(security_invoker=true);
alter view public.ob_subject_pairing_profile set(security_invoker=true);
alter view public.ob_subject_zlinked_dominant_state set(security_invoker=true);
alter view public.ob_subject_zlinked_phase_state set(security_invoker=true);
alter view public.ob_subject_zlinked_recessive_state set(security_invoker=true);
CREATE OR REPLACE FUNCTION public.ob_recessive_cross_v1(male_genotype text, female_genotype text)
 RETURNS TABLE(visual numeric, carrier numeric, noncarrier numeric)
 LANGUAGE sql
 IMMUTABLE STRICT
 SET search_path TO ''
AS $function$ select m.a*f.a,m.a*(1-f.a)+(1-m.a)*f.a,(1-m.a)*(1-f.a) from (values ('AA',0::numeric),('Aa',0.5::numeric),('aa',1::numeric)) m(g,a) cross join (values ('AA',0::numeric),('Aa',0.5::numeric),('aa',1::numeric)) f(g,a) where m.g=male_genotype and f.g=female_genotype $function$
;
revoke all on function public.ob_recessive_cross_v1(text,text) from public,anon;
grant execute on function public.ob_recessive_cross_v1(text,text) to authenticated;
-- OrniAlleva development and production. Atomic reset; the caller's RLS policies remain in force.
create or replace function public.ob_reset_allevamento(p_allevamento_id uuid, p_modalita text)
returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_uid uuid := auth.uid();
  v_calendar_ids uuid[];
  v_calendar_keys text[];
  v_subjects bigint;
  v_pairs bigint;
  v_broods bigint;
  v_seasons bigint;
begin
  if v_uid is null then raise exception 'Accedi prima di eseguire il reset.'; end if;
  if p_modalita is null or p_modalita not in ('stagioni','completo') then
    raise exception 'Scegli reset stagioni oppure reset completo.';
  end if;
  perform 1 from public.allevamenti where id=p_allevamento_id and user_id=v_uid for update;
  if not found then raise exception 'Allevamento non disponibile per questo account.'; end if;

  select count(*) into v_subjects from public.soggetti where allevamento_id=p_allevamento_id;
  select count(*) into v_pairs from public.coppie where allevamento_id=p_allevamento_id;
  select count(*) into v_broods from public.riproduzione where allevamento_id=p_allevamento_id;
  select count(*) into v_seasons from public.stagioni_riproduttive where allevamento_id=p_allevamento_id;

  select coalesce(array_agg(c.id),'{}'::uuid[]),
    coalesce(array_agg('calendario|'||c.data::text||'|'||c.evento||'|'),'{}'::text[])
    into v_calendar_ids,v_calendar_keys
  from public.calendario c where c.allevamento_id=p_allevamento_id
    and (p_modalita='completo' or lower(btrim(c.categoria))='riproduzione'
      or c.coppia_id in (select id from public.coppie where allevamento_id=p_allevamento_id));
  delete from public.calendario where allevamento_id=p_allevamento_id and id=any(v_calendar_ids);
  delete from public.checklist_settimanale where allevamento_id=p_allevamento_id
    and (p_modalita='completo' or task_key like 'rip|%'
      or exists(select 1 from unnest(v_calendar_ids) c(id) where task_key like 'cal|'||c.id::text||'|%'));
  delete from public.notifiche_stato where allevamento_id=p_allevamento_id
    and (p_modalita='completo' or notifica_chiave like 'riproduzione|%'
      or exists(select 1 from unnest(v_calendar_keys) c(prefix) where starts_with(notifica_chiave,c.prefix)));

  if p_modalita='stagioni' then
    -- Keep cages and their subject assignments; unlink deleted breeding pairs.
    update public.gabbie g set coppia_soggetti=''
    where g.allevamento_id=p_allevamento_id and exists (
      select 1 from public.coppie c where c.allevamento_id=p_allevamento_id
      and nullif(lower(btrim(c.codice)),'')=lower(btrim(g.coppia_soggetti)));
    update public.gabbie set stagione_id=null where allevamento_id=p_allevamento_id and stagione_id is not null;
  end if;
  delete from public.riproduzione where allevamento_id=p_allevamento_id;
  delete from public.coppie where allevamento_id=p_allevamento_id;
  delete from public.stagioni_riproduttive where allevamento_id=p_allevamento_id;

  if p_modalita='completo' then
    delete from public.foi_valutazioni_dettagli where valutazione_id in
      (select id from public.foi_valutazioni where allevamento_id=p_allevamento_id);
    delete from public.foi_valutazioni where allevamento_id=p_allevamento_id;
    delete from public.schede_giudizio where allevamento_id=p_allevamento_id;
    delete from public.soggetti_foto where allevamento_id=p_allevamento_id;
    delete from public.genealogia where allevamento_id=p_allevamento_id;
    delete from public.alimentazione where allevamento_id=p_allevamento_id;
    delete from public.salute where allevamento_id=p_allevamento_id;
    delete from public.anellini where allevamento_id=p_allevamento_id;
    delete from public.contabilita where allevamento_id=p_allevamento_id;
    delete from public.contatti_allevatori where allevamento_id=p_allevamento_id;
    -- Subject evaluations, genetic states and cage links cascade through their FKs.
    delete from public.soggetti where allevamento_id=p_allevamento_id;
    delete from public.gabbie where allevamento_id=p_allevamento_id;
  end if;
  return jsonb_build_object('allevamento_id',p_allevamento_id,'modalita',p_modalita,
    'soggetti_conservati',case when p_modalita='stagioni' then v_subjects else 0 end,
    'coppie_eliminate',v_pairs,'covate_eliminate',v_broods,'stagioni_eliminate',v_seasons,
    'calendario_eliminato',to_jsonb(v_calendar_ids),'notifiche_calendario_eliminate',to_jsonb(v_calendar_keys));
end;
$$;
revoke all on function public.ob_reset_allevamento(uuid,text) from public, anon;
grant execute on function public.ob_reset_allevamento(uuid,text) to authenticated;

do $checks$ declare a bigint;e bigint;begin
select count(*),count(*) filter(where v.previsione_autorizzata) into a,e from public.ob_global_genetic_safety_v1 v join public.ob_mutations m on m.id=v.mutation_id where m.status<>'SUPERSEDED';
if a<>685 or e<>519 then raise exception 'Unexpected genetic catalog: active %, enabled %',a,e;end if;
if has_function_privilege('anon','public.ob_reset_allevamento(uuid,text)','execute') then raise exception 'Anonymous reset access';end if;
end $checks$;
-- The application role must be able to read every view after enforcing RLS.
set local role authenticated;
do $access$ declare t text;n bigint;begin
foreach t in array array['ob_autosomal_factor_safety_rules','ob_canarino_catalogo_selettore_v1','ob_canarino_catalogo_selettore_v2','ob_canarino_denominazioni_v1','ob_canarino_denominazioni_v2','ob_canarino_denominazioni_v3','ob_canarino_denominazioni_v4','ob_canary_color_search_index','ob_cardellino_forms_runtime','ob_fringillidi_genetic_master','ob_fringillidi_pairing_genetic_rules','ob_fringillidi_species_runtime_status','ob_genetic_rule_runtime_registry','ob_global_catalog_quality_v1','ob_global_genetic_research_pending','ob_global_genetic_runtime_router','ob_global_genetic_runtime_summary','ob_global_mutation_runtime_state','ob_global_taxon_genetic_coverage','ob_global_verified_genetic_rules','ob_judging_route_audit','ob_pairing_allelic_runtime','ob_pairing_autosomal_factor_runtime','ob_pairing_autosomal_factor_safe_runtime','ob_pairing_autosomal_recessive_runtime','ob_pairing_autosomal_recessive_v2','ob_pairing_candidates','ob_pairing_decision_runtime','ob_pairing_genetic_engine_v1','ob_pairing_genetic_runtime','ob_pairing_global_genetic_route','ob_pairing_kinship_runtime_v2','ob_pairing_zlinked_dominant_runtime','ob_pairing_zlinked_phase_runtime','ob_pairing_zlinked_recessive_runtime','ob_phase_combination_components','ob_psittaciformi_allelic_mutation_runtime','ob_psittaciformi_final_research_status','ob_psittaciformi_genetic_engine_router','ob_psittaciformi_genetic_master','ob_psittaciformi_genetic_research_queue','ob_psittaciformi_mutation_engine_router','ob_psittaciformi_pairing_genetic_rules','ob_psittaciformi_runtime_pending','ob_psittaciformi_runtime_pending_v2','ob_psittaciformi_runtime_ready_rules','ob_psittaciformi_runtime_ready_v2','ob_psittaciformi_runtime_summary','ob_psittaciformi_species_catalog_state','ob_psittaciformi_species_runtime_status','ob_psittaciformi_species_runtime_status_v2','ob_subject_autosomal_factor_state','ob_subject_catalog','ob_subject_genetic_runtime_route','ob_subject_genetic_state','ob_subject_genetic_state_v2','ob_subject_latest_ai_evaluation','ob_subject_latest_foi_evaluation','ob_subject_pairing_profile','ob_subject_zlinked_dominant_state','ob_subject_zlinked_phase_state','ob_subject_zlinked_recessive_state'] loop
execute format('select count(*) from public.%I',t) into n;
end loop;
if (select count(*) from public.ob_global_genetic_safety_v1 where previsione_autorizzata)<>519 then raise exception 'Authenticated catalog permissions mismatch';end if;
end $access$;
reset role;
drop schema ob_release_341840 cascade;
