-- Laytime & Demurrage Claims Database
-- Queries on table port_calls (18 port calls, 2025 - 2026)
-- Amounts in USD. Positive hours_over_under = time on demurrage, negative = time saved.


-- 1. Overview: number of calls, demurrage and despatch totals, net result for Owners
SELECT
    COUNT(*)                                                         AS calls,
    SUM(CASE WHEN result_type = 'Demurrage' THEN 1 ELSE 0 END)       AS demurrage_calls,
    SUM(CASE WHEN result_type = 'Despatch'  THEN 1 ELSE 0 END)       AS despatch_calls,
    ROUND(SUM(CASE WHEN result_type = 'Demurrage' THEN amount_usd ELSE 0 END), 2) AS total_demurrage_usd,
    ROUND(SUM(CASE WHEN result_type = 'Despatch'  THEN amount_usd ELSE 0 END), 2) AS total_despatch_usd,
    ROUND(SUM(net_to_owners_usd), 2)                                 AS net_to_owners_usd
FROM port_calls;


-- 2. Which ports cause the most demurrage?
SELECT
    port,
    COUNT(*)                                     AS calls,
    ROUND(SUM(net_to_owners_usd), 2)             AS net_demurrage_usd,
    ROUND(AVG(hours_over_under), 1)              AS avg_hours_over_laytime,
    ROUND(SUM(net_to_owners_usd) * 100.0 /
          (SELECT SUM(net_to_owners_usd) FROM port_calls), 1) AS share_of_net_pct
FROM port_calls
GROUP BY port
ORDER BY net_demurrage_usd DESC;


-- 3. Which charterers cause the most demurrage?
SELECT
    charterer,
    COUNT(*)                                     AS calls,
    ROUND(SUM(net_to_owners_usd), 2)             AS net_demurrage_usd,
    ROUND(AVG(net_to_owners_usd), 2)             AS avg_per_call_usd,
    ROUND(AVG(hours_over_under), 1)              AS avg_hours_over_laytime
FROM port_calls
GROUP BY charterer
ORDER BY net_demurrage_usd DESC;


-- 4. Which cargoes cause the most demurrage?
SELECT
    cargo,
    COUNT(*)                                     AS calls,
    ROUND(SUM(net_to_owners_usd), 2)             AS net_demurrage_usd,
    ROUND(AVG(hours_over_under), 1)              AS avg_hours_over_laytime
FROM port_calls
GROUP BY cargo
ORDER BY net_demurrage_usd DESC;


-- 5. Load ports vs discharge ports
SELECT
    operation,
    COUNT(*)                                     AS calls,
    SUM(CASE WHEN result_type = 'Demurrage' THEN 1 ELSE 0 END) AS demurrage_calls,
    ROUND(SUM(net_to_owners_usd), 2)             AS net_demurrage_usd,
    ROUND(AVG(hours_over_under), 1)              AS avg_hours_over_laytime
FROM port_calls
GROUP BY operation
ORDER BY net_demurrage_usd DESC;


-- 6. Laytime terms: time over laytime as a percentage of laytime allowed
SELECT
    terms,
    COUNT(*)                                     AS calls,
    ROUND(SUM(net_to_owners_usd), 2)             AS net_demurrage_usd,
    ROUND(SUM(hours_over_under) * 100.0 / SUM(laytime_allowed_hrs), 1) AS overrun_pct_of_laytime
FROM port_calls
GROUP BY terms
ORDER BY overrun_pct_of_laytime DESC;


-- 7. Five most expensive port calls
SELECT
    call_id, completion_date, vessel, port, charterer, cargo,
    hours_over_under AS hours_on_demurrage,
    amount_usd
FROM port_calls
WHERE result_type = 'Demurrage'
ORDER BY amount_usd DESC
LIMIT 5;


-- 8. Ports with repeated demurrage (two or more demurrage calls)
SELECT
    port,
    COUNT(*)                                     AS demurrage_calls,
    ROUND(SUM(amount_usd), 2)                    AS demurrage_usd
FROM port_calls
WHERE result_type = 'Demurrage'
GROUP BY port
HAVING COUNT(*) >= 2
ORDER BY demurrage_usd DESC;
