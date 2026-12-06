# Laytime & Demurrage Calculator + Claims Database

Excel laytime calculator applying GENCON 94 rules, a SQLite database of 18 dry bulk port calls, SQL analysis of demurrage by port, charterer and cargo, a demurrage claim letter and a commercial summary.

![Cover](images/1%20Cover.jpg)

## 1. Laytime calculation: MV Adriatic Dawn, Paranaguá

Discharge of 50,000 mt urea in bulk, 4,000 mt per WWD SHEX, demurrage USD 20,000/day pro rata, GENCON 1994.

| Item | Value |
|---|---|
| NOR tendered (WIBON) | 03 Mar 2026 08:30 |
| Laytime commenced | 03 Mar 2026 13:00 |
| Laytime allowed | 12 days 12 hrs 00 min (300 hrs) |
| Laytime expired | 18 Mar 2026 14:30 |
| Discharge completed | 25 Mar 2026 16:00 |
| Time on demurrage | 6 days 22 hrs 30 min (166.5 hrs) |
| **Demurrage due to Owners** | **USD 138,750.00** |

Rules applied:
- NOR tendered up to 12:00: laytime starts at 13:00 the same day. After 12:00: at 06:00 the next working day (GENCON 94 cl. 6).
- Waiting at anchorage counts as laytime (WIBON). Shifting to berth does not.
- Sundays, holidays and rain stoppages do not count until laytime expires.
- Once on demurrage, always on demurrage: Sundays and rain count in full.
- No demurrage for time lost through breakdown of the ship's gear.
- Despatch at half the demurrage rate on working time saved.

## 2. Database

Table `port_calls` in `demurrage_claims.db` (SQLite), 18 port calls from 2025 to 2026. Table definition in `create_table.sql`, raw data in `port_calls.csv`.

## 3. SQL analysis (`demurrage_queries.sql`)

**Overview**

| Calls | Demurrage calls | Despatch calls | Total demurrage (USD) | Total despatch (USD) | Net to Owners (USD) |
|---|---|---|---|---|---|
| 18 | 13 | 5 | 557,895.83 | 28,385.42 | 529,510.41 |

**Net demurrage by port**

| Port | Calls | Net demurrage (USD) | Avg hrs over laytime | Share of net |
|---|---|---|---|---|
| Paranaguá | 3 | 278,687.50 | 118.5 | 52.6% |
| Alexandria | 3 | 164,250.00 | 79.3 | 31.0% |
| Damietta | 2 | 61,625.00 | 42.0 | 11.6% |
| Constanța | 3 | 18,791.66 | 8.0 | 3.5% |
| Santos | 2 | 9,625.00 | 0.0 | 1.8% |
| Ravenna | 2 | 3,052.08 | -0.5 | 0.6% |
| Rouen | 3 | -6,520.83 | -9.7 | -1.2% |

**Net demurrage by charterer**

| Charterer | Calls | Net demurrage (USD) | Avg per call (USD) |
|---|---|---|---|
| Talmora Commodities SA | 4 | 257,562.50 | 64,390.63 |
| Corvara Grain Trading | 8 | 185,687.50 | 23,210.94 |
| Varnholt Fertilisers AS | 2 | 94,000.00 | 47,000.00 |
| Esteral Feed Srl | 3 | 135.41 | 45.14 |
| Valdena Agro SA | 1 | -7,875.00 | -7,875.00 |

**Load vs discharge**

| Operation | Calls | Demurrage calls | Net demurrage (USD) |
|---|---|---|---|
| Discharge | 11 | 10 | 525,114.58 |
| Load | 7 | 3 | 4,395.83 |

## 4. Key findings

- Two discharge ports, Paranaguá and Alexandria, account for 83.7% of net demurrage.
- 10 of 11 discharge calls ran into demurrage. Load ports were close to balance.
- Talmora Commodities SA averaged USD 64,390.63 per call, 2.8 times Corvara Grain Trading.
- Urea had the longest overrun of any cargo: 126.8 hours over laytime on average.

## Files

| File | Content |
|---|---|
| `Laytime_Demurrage_Calculator.xlsx` | Calculator: CP terms, SOF, time sheet, laytime statement, port calls register |
| `demurrage_claims.db` | SQLite database |
| `create_table.sql` | Table definition |
| `demurrage_queries.sql` | 8 analysis queries |
| `port_calls.csv` | Port calls data |
| `Demurrage_Claim_Letter_MV_Adriatic_Dawn_Paranagua.pdf` | Claim letter |
| `Demurrage_Analysis_Summary.pdf` | One-page summary and recommendations |
| `Laytime_Demurrage_Project.pdf` | All key pages in one file |

Vessels, owners, charterers and port call data are illustrative.

## References

1. BIMCO, [GENCON 1994 Uniform General Charter](https://www.bimco.org/contractual-affairs/bimco-contracts/contracts/gencon-1994/): clause 6 (laytime), clause 7 (demurrage)
2. BIMCO, Baltic Exchange, CMI, FONASBA, [Laytime Definitions for Charter Parties 2013](https://bimco.org/media/qy2neqim/laytime-definitions-for-charter-parties-2013-v2.pdf)
3. Brazil, Ministry of Management and Innovation, [Portaria MGI no. 11.460/2025: national holidays 2026](https://www.gov.br/gestao/pt-br/assuntos/noticias/2025/dezembro/confira-o-calendario-oficial-de-feriados-nacionais-e-pontos-facultativos-em-2026)
4. Brazil, [Law no. 14.759 of 21 December 2023](https://www2.camara.leg.br/legin/fed/lei/2023/lei-14759-21-dezembro-2023-795091-publicacaooriginal-170522-pl.html): 20 November national holiday

---
Marija Cekmariova · ICS Shipping Business & Dry Cargo Chartering
