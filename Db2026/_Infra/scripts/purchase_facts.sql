DO $$
BEGIN
    BEGIN
        DROP TABLE IF EXISTS public.fact_purchases;
        DROP SEQUENCE IF EXISTS public.fact_purchases_seq;
    END;
    COMMIT;

    BEGIN
        CREATE SEQUENCE IF NOT EXISTS public.fact_purchases_seq;
        CREATE TABLE IF NOT EXISTS public.fact_purchases (
            id bigint PRIMARY KEY DEFAULT nextval('public.fact_purchases_seq'),
            product_id bigint NOT NULL,
            unit_id bigint NOT NULL,
            category_id bigint NOT NULL,
            vendor_id bigint NOT NULL,
            quantity numeric NOT NULL,
            amount numeric NOT NULL,
            date_add timestamp NOT NULL DEFAULT now(),
            time_id bigint NOT NULL
        );

        COMMENT ON TABLE public.fact_purchases IS 'Факты закупок';
        COMMENT ON COLUMN public.fact_purchases.id IS 'Код факта закупки';
        COMMENT ON COLUMN public.fact_purchases.product_id IS 'Код номенклатуры';
        COMMENT ON COLUMN public.fact_purchases.unit_id IS 'Код единицы измерения';
        COMMENT ON COLUMN public.fact_purchases.category_id IS 'Код группы номенклатуры';
        COMMENT ON COLUMN public.fact_purchases.vendor_id IS 'Код поставщика';
        COMMENT ON COLUMN public.fact_purchases.quantity IS 'Количество закупленного товара';
        COMMENT ON COLUMN public.fact_purchases.amount IS 'Сумма закупки';
        COMMENT ON COLUMN public.fact_purchases.date_add IS 'Дата и время вставки';
        COMMENT ON COLUMN public.fact_purchases.time_id IS 'Код месяца закупки';
    END;
    COMMIT;

    BEGIN
        ALTER TABLE public.fact_purchases
            ADD CONSTRAINT fk_fact_purchases_product
                FOREIGN KEY (product_id) REFERENCES public.dim_products (id),
            ADD CONSTRAINT fk_fact_purchases_unit
                FOREIGN KEY (unit_id) REFERENCES public.dim_base_units (id),
            ADD CONSTRAINT fk_fact_purchases_category
                FOREIGN KEY (category_id) REFERENCES public.dim_categories (id),
            ADD CONSTRAINT fk_fact_purchases_vendor
                FOREIGN KEY (vendor_id) REFERENCES public.dim_vendors (id),
            ADD CONSTRAINT fk_fact_purchases_time
                FOREIGN KEY (time_id) REFERENCES public.dim_time (time_id);
    END;
    COMMIT;
END;
$$;
