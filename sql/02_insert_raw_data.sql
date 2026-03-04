COPY raw_account FROM '/data_files/account.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_client FROM '/data_files/client.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_disp FROM '/data_files/disp.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_order FROM '/data_files/order.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_trans FROM '/data_files/trans.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_loan FROM '/data_files/loan.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_card FROM '/data_files/card.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');

COPY raw_district FROM '/data_files/district.asc'
    WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE, QUOTE '"', NULL '');
