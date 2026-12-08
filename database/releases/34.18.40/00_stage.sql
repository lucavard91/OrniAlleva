-- Private, temporary staging; no permissions granted to application roles.
create schema ob_release_341840;
revoke all on schema ob_release_341840 from public,anon,authenticated;
create table ob_release_341840.catalog_rows(table_name text not null,id text not null,payload jsonb not null,primary key(table_name,id));
revoke all on ob_release_341840.catalog_rows from public,anon,authenticated;
