create table inventory (
    product_id  serial primary key,
    proudct_name varchar(100),
    quantity int
);

insert into inventory(proudct_name, quantity) values
    ('SP1', 120),
    ('SP2', 199),
    ('SP3', 131);

create or replace procedure check_stock(
    p_id int,
    p_qty int
) language plpgsql
AS $$
    DECLARE current_qty INT;
    BEGIN
        select quantity INTO current_qty
        from inventory
        where product_id = p_id AND quantity > p_qty;

        IF current_qty >= p_qty THEN
            raise notice 'Đủ hàng: %', current_qty;
        ELSE
            raise notice 'Không đủ hàng: %', current_qty;
        end if;
end;
$$;

do $$
    BEGIN
        call check_stock(1,100);
    end;
$$;

do $$
    BEGIN
        call check_stock(1,200);
    end;
$$;