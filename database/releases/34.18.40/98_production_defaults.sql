-- Preserve the stricter production defaults when development reference rows contain nulls.
update ob_release_341840.catalog_rows set payload=jsonb_set(payload,'{metadata}','{}'::jsonb) where table_name='ob_sources' and payload->'metadata'='null'::jsonb;
update ob_release_341840.catalog_rows set payload=jsonb_set(payload,'{aliases}','[]'::jsonb) where table_name='ob_mutations' and payload->'aliases'='null'::jsonb;
update ob_release_341840.catalog_rows set payload=jsonb_set(payload,'{created_at}',to_jsonb(now())) where table_name='ob_allelic_loci' and payload->'created_at'='null'::jsonb;
