do $$
begin
    drop table if exists public."факт_закупки";

    create table public."факт_закупки" (
        "код" bigint,
        "код_номенклатуры" bigint,
        "код_единицы_измерения" bigint,
        "код_группы_номенклатуры" bigint,
        "код_поставщика" bigint,
        "количество" numeric,
        "сумма" numeric,
        "дата_вставки" timestamp default now(),
        "код_временного_отрезка" bigint
    );

    -- Связи с таблицами
    alter table public."факт_закупки" add foreign key ("код_номенклатуры") references public.dim_product(code);
    alter table public."факт_закупки" add foreign key ("код_единицы_измерения") references public.dim_ranges(code);
    alter table public."факт_закупки" add foreign key ("код_группы_номенклатуры") references public.dim_category(code);
    alter table public."факт_закупки" add foreign key ("код_поставщика") references public.dim_vendors(code);
    alter table public."факт_закупки" add foreign key ("код_временного_отрезка") references public.dim_time(code);
end $$;

-- Проверка таблицы
select * from public."факт_закупки";