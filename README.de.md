# SQL-Analyse: E-Commerce-Datenbank

[English](README.md) | **Deutsch**

## Über das Projekt
SQL-Analyseprojekt von Anfang bis Ende auf einer selbst entworfenen E-Commerce-Datenbank: Schemadesign, Aufbau der Datenbank, Einfügen der Daten und 15 Geschäftsabfragen von einfachen Aggregationen bis zu Window Functions.

## Technologien
- MySQL 8.0
- MySQL Workbench
- SQL (JOINs, GROUP BY, HAVING, Subqueries, CTEs, Window Functions)

## Wichtigste Erkenntnisse
Auf Basis der Beispieldaten (20 Kunden, 15 Produkte, 30 Bestellungen), ohne stornierte Bestellungen:
- Die 10 größten Kunden bringen 81 % des Bestellumsatzes
- Elektronik macht rund 90 % des Umsatzes der Bestellpositionen aus
- Die Smart Watch Series 5 erzielt den höchsten Umsatz (1.399,93 $), die Wireless Earbuds Pro die meisten verkauften Stück (8)
- 25 von allen 30 Bestellungen sind zugestellt

## Projektstruktur
```
├── schema.sql      ← Erstellt alle 5 Tabellen
├── seed_data.sql   ← Fügt Beispieldaten ein
├── queries.sql     ← Q1 bis Q15
└── README.md
```

## Ausführen
```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed_data.sql
mysql -u root -p < queries.sql
```

## Verwendete SQL-Konzepte
| Konzept | Abfragen |
|---|---|
| Einfaches SELECT, WHERE, ORDER BY | Q1, Q2, Q3 |
| GROUP BY, HAVING, Aggregationen | Q4, Q5, Q6 |
| JOINs (INNER, LEFT, RIGHT) | Q7, Q8 |
| Subqueries und CTEs | Q9, Q10 |
| Window Functions (RANK, LAG, NTILE) | Q11–Q15 |

---
**Autor:** Dhruv Galani | TU Chemnitz | [LinkedIn](https://www.linkedin.com/in/dhruvgalani)
