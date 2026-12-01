# Retail Sales Analytics

## Projektübersicht

Dieses Projekt analysiert Transaktionsdaten eines internationalen Online-Händlers mit dem Ziel, zentrale Geschäftskennzahlen (KPIs) zu identifizieren, Umsatztreiber zu analysieren und Kunden- sowie Produktverhalten zu untersuchen.

Der Fokus lag auf dem typischen Workflow eines Data Analysts:

Business Question → Data Cleaning → SQL Analysis → Dashboarding → Business Insights

---

## Projektziele

- Umsatzentwicklung verstehen
- Umsatzstärkste Produkte identifizieren
- Verkaufte Mengen analysieren
- Wertvollste Kunden bestimmen
- Umsatztreibende Länder identifizieren
- Wichtige KPIs für das Management visualisieren

---

## Verwendete Technologien

- Python
- Pandas
- PostgreSQL
- SQL
- Power BI
- Git / GitHub

---

## Datenquelle

Online Retail Dataset

Die Daten enthalten internationale E-Commerce-Transaktionen, darunter:

- Rechnungsnummern
- Produkte
- Mengen
- Preise
- Kundennummern
- Länder
- Bestellzeitpunkte

---

## Data Cleaning

Die Daten wurden zunächst in Python analysiert und bereinigt.

Durchgeführte Bereinigungsschritte:

- Entfernung von Duplikaten
- Entfernung von Transaktionen mit Quantity ≤ 0 (Retouren/Stornierungen)
- Entfernung von Datensätzen mit UnitPrice ≤ 0
- Fehlende CustomerIDs wurden beibehalten, da diese Transaktionen weiterhin für Umsatz- und Produktanalysen relevant sind
- Erstellung einer Revenue-Spalte

```python
Revenue = Quantity * UnitPrice
```

Die bereinigten Daten wurden anschließend als CSV gespeichert und in PostgreSQL geladen.

---

## SQL-Analysen

Folgende Business-Fragen wurden mithilfe von SQL beantwortet:

### Umsatzanalyse

- Gesamtumsatz des Unternehmens
- Umsatzentwicklung über die Zeit
- Umsatzstärkste Monate

### Länderanalyse

- Welche Länder generieren den höchsten Umsatz?
- Welchen Anteil tragen einzelne Länder zum Gesamtumsatz bei?

### Produktanalyse

- Welche Produkte generieren den höchsten Umsatz?
- Welche Produkte werden am häufigsten verkauft?

### Kundenanalyse

- Wer sind die umsatzstärksten Kunden?
- Wie hoch ist der durchschnittliche Umsatz pro Kunde?

---

## Dashboard (Power BI)

Das Dashboard besteht aus drei Bereichen.

### 1. Executive Overview

Zentrale Management-Kennzahlen:

- Gesamtumsatz
- Anzahl Kunden
- Anzahl Bestellungen
- Anzahl Produkte

Visualisierungen:

- Umsatztrend über die Zeit
- Umsatz nach Ländern

---

### 2. Product Analysis

Visualisierungen:

- Top 10 Produkte nach Umsatz
- Top 10 Produkte nach Verkaufsmenge

Ziel:

- Identifikation der wichtigsten Umsatztreiber
- Vergleich zwischen Umsatzstärke und Verkaufsvolumen

---

### 3. Customer Analysis

Visualisierungen:

- Umsatzstärkste Kunden

Ziel:

- Analyse wertvoller Kunden

---

## Wichtige Erkenntnisse

### Umsatzentwicklung

Der Umsatz zeigte einen deutlichen Anstieg im Verlauf des Jahres und erreichte seinen Höchstwert im November. Deutet auf Einkauf vor Weihnachten hin

### Länderanalyse

Der überwiegende Teil des Umsatzes wurde im Vereinigten Königreich erzielt.

Dies deutet auf eine starke Abhängigkeit von einem einzelnen Markt hin.

### Produktanalyse

Die umsatzstärksten Produkte unterscheiden sich teilweise von den meistverkauften Produkten.

Dies zeigt, dass hohe Verkaufszahlen nicht zwangsläufig zu den höchsten Umsätzen führen.

### Kundenanalyse

Ein kleiner Teil der Kunden trägt einen überproportional hohen Anteil zum Gesamtumsatz bei.

Dies entspricht dem häufig beobachteten Pareto-Prinzip im E-Commerce.

---

## Fähigkeiten, die in diesem Projekt demonstriert werden

### Python

- Data Cleaning
- Datenvalidierung
- Datenaufbereitung

### SQL

- Aggregationen
- GROUP BY
- HAVING
- Subqueries
- Window Functions
- Business Analytics

### PostgreSQL

- Datenmodellierung
- Datenimport
- Analytische Abfragen

### Power BI

- KPI-Dashboard
- Zeitreihenanalyse
- Produktanalyse
- Kundenanalyse
- Business Reporting

---

## Fazit

Dieses Projekt demonstriert einen vollständigen Data-Analytics-Workflow von der Datenbereinigung über die Speicherung in PostgreSQL bis zur Entwicklung interaktiver Dashboards in Power BI.

Der Fokus lag dabei nicht auf Machine Learning, sondern auf den Kernaufgaben eines Data Analysts: Daten verstehen, Geschäftsfragen beantworten und Erkenntnisse für Entscheidungen bereitstellen.