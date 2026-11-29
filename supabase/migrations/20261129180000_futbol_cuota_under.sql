-- DECISIONES 80 (Fredy, 29 nov): guardar en cada alerta la cuota del Menos de (Under) de la misma línea,
-- de BetPlay/Rushbet, para medir fuera de muestra la hipótesis del lado contrario sin depender del respaldo
-- de cuotas_casa.mercados en Storage. Solo agrega columnas nulas: no toca datos existentes.
alter table futbol.alertas add column if not exists cuota_under_casas jsonb;
alter table futbol.lab_oportunidades add column if not exists cuota_under_casas jsonb;
comment on column futbol.alertas.cuota_under_casas is 'DECISIONES 80: {"BetPlay": 2.95, "Rushbet": 2.9} Menos de de la misma línea al momento de la alerta';
comment on column futbol.lab_oportunidades.cuota_under_casas is 'DECISIONES 80: {"BetPlay": 2.35, "Rushbet": 2.3} Menos de de la misma línea al momento de la alerta';
