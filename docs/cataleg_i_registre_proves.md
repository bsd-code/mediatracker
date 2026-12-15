# Catàleg de Casos de Prova i Registre d'Execució de Proves Unitàries

**Projecte:** MediaTracker (Gestió de pel·lícules i sèries en Flutter)  
**Mòdul / RAs:** RA8 - Proves Unitàries (MediaContent & MediaContentDto)  
**Data d'execució:** 2026-12-01  
**Eina de proves:** `flutter_test`  

---

## 1. Catàleg de Casos de Prova

| ID | Classe | Element | Cas de prova | Dades i condicions | Resultat esperat | Tipus de cas |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **MC-01** | `MediaContent` | `Constructor` | Acceptar pel·lícula vàlida | `code=1, title='Inception', durationMinutes=148, seasons=null, episodes=null` | Es crea `MediaContent` sense excepcions; `type=movie` | Vàlid |
| **MC-02** | `MediaContent` | `Constructor` | Acceptar sèrie vàlida | `code=2, title='Chernobyl', seasons=1, episodes=5, durationMinutes=null` | Es crea `MediaContent` sense excepcions; `type=series` | Vàlid |
| **MC-03** | `MediaContent` | `Constructor` | Rebutjar codi no positiu | `code=0` ; `code=-5` | `ArgumentError ('Code must be greater than zero.')` | Incorrecte |
| **MC-04** | `MediaContent` | `Constructor` | Rebutjar títol buit o amb espais | `title=''` ; `title='   '` | `ArgumentError ('Title cannot be empty.')` | Incorrecte |
| **MC-05** | `MediaContent` | `Constructor` | Rebutjar director buit | `director=''` | `ArgumentError ('Director cannot be empty.')` | Incorrecte |
| **MC-06** | `MediaContent` | `Constructor` | Rebutjar gènere buit | `genre='   '` | `ArgumentError ('Genre cannot be empty.')` | Incorrecte |
| **MC-07** | `MediaContent` | `Constructor` | Rebutjar plataforma buida | `platform=''` | `ArgumentError ('Platform cannot be empty.')` | Incorrecte |
| **MC-08** | `MediaContent` | `Constructor` | Rebutjar data anterior a 1888 | `releaseDate=1887-12-31` | `ArgumentError ('Release date cannot be before 1888.')` | Incorrecte |
| **MC-09** | `MediaContent` | `Constructor` | Rebutjar durada nul·la o <= 0 en pel·lícula | `type=movie, durationMinutes=null` ; `durationMinutes=0` | `ArgumentError ('Movies must have a valid duration in minutes.')` | Incorrecte |
| **MC-10** | `MediaContent` | `Constructor` | Rebutjar temporades o episodis en pel·lícula | `type=movie, durationMinutes=120, seasons=1` | `ArgumentError ('Movies should not have seasons or episodes.')` | Incorrecte |
| **MC-11** | `MediaContent` | `Constructor` | Rebutjar temporades nul·les o <= 0 en sèrie | `type=series, seasons=null` ; `seasons=0` | `ArgumentError ('Series must have a valid number of seasons.')` | Incorrecte |
| **MC-12** | `MediaContent` | `Constructor` | Rebutjar episodis nuls o <= 0 en sèrie | `type=series, seasons=1, episodes=null` ; `episodes=0` | `ArgumentError ('Series must have a valid number of episodes.')` | Incorrecte |
| **MC-13** | `MediaContent` | `Constructor` | Rebutjar durada no nul·la en sèrie | `type=series, durationMinutes=60` | `ArgumentError ('Series should not have a duration in minutes.')` | Incorrecte |
| **DTO-01** | `MediaContentDto` | `fromJson` | Mapejar JSON de pel·lícula | Map JSON amb `type='P'`, `durationMinutes=148` | `MediaContentDto` creat correctament | Vàlid |
| **DTO-02** | `MediaContentDto` | `fromJson` | Mapejar JSON de sèrie | Map JSON amb `type='S'`, `seasons=1, episodes=5` | `MediaContentDto` creat correctament | Vàlid |
| **DTO-03** | `MediaContentDto` | `toEntity` | Transformar DTO de pel·lícula a entitat | DTO `type='P'`, `releaseDate='2010-07-16'` | Retorna `MediaContent` amb `type=movie` i `DateTime(2010,7,16)` | Vàlid |
| **DTO-04** | `MediaContentDto` | `toEntity` | Transformar DTO de sèrie a entitat | DTO `type='S'`, `releaseDate='2019-05-06'` | Retorna `MediaContent` amb `type=series` i `DateTime(2019,5,6)` | Vàlid |
| **DTO-05** | `MediaContentDto` | `toEntity` | Rebutjar codi de tipus desconegut | DTO `type='X'` | `ArgumentError ('Unknown media type code: X')` | Incorrecte |
| **DTO-06** | `MediaContentDto` | `toEntity` | Rebutjar format de data no vàlid | DTO `releaseDate='invalid-date'` | `ArgumentError ('Invalid release date format: invalid-date')` | Incorrecte |
| **DTO-07** | `MediaContentDto` | `toEntity` | Propagació de validacions del domini | DTO `code=-1, type='P'` | `ArgumentError ('Code must be greater than zero.')` | Incorrecte |

---

## 2. Registre d'Execució de Resultats

| ID | Classe | Cas de prova | Data execució | Resultat obtingut | Estat | Incidències / observacions |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **MC-01** | `MediaContent` | Acceptar pel·lícula vàlida | 2026-12-01 | `MediaContent` creat amb èxit | Superada | Cap |
| **MC-02** | `MediaContent` | Acceptar sèrie vàlida | 2026-12-01 | `MediaContent` creat amb èxit | Superada | Cap |
| **MC-03** | `MediaContent` | Rebutjar codi no positiu | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-04** | `MediaContent` | Rebutjar títol buit o amb espais | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-05** | `MediaContent` | Rebutjar director buit | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-06** | `MediaContent` | Rebutjar gènere buit | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-07** | `MediaContent` | Rebutjar plataforma buida | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-08** | `MediaContent` | Rebutjar data anterior a 1888 | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-09** | `MediaContent` | Rebutjar durada nul·la o <= 0 en pel·lícula | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-10** | `MediaContent` | Rebutjar temporades o episodis en pel·lícula | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-11** | `MediaContent` | Rebutjar temporades nul·les o <= 0 en sèrie | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-12** | `MediaContent` | Rebutjar episodis nuls o <= 0 en sèrie | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **MC-13** | `MediaContent` | Rebutjar durada no nul·la en sèrie | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **DTO-01** | `MediaContentDto` | Mapejar JSON de pel·lícula | 2026-12-01 | `MediaContentDto` creat amb dades d'Inception | Superada | Cap |
| **DTO-02** | `MediaContentDto` | Mapejar JSON de sèrie | 2026-12-01 | `MediaContentDto` creat amb dades de Chernobyl | Superada | Cap |
| **DTO-03** | `MediaContentDto` | Transformar DTO de pel·lícula a entitat | 2026-12-01 | `MediaContent` creat amb `type=movie` i `DateTime` | Superada | Cap |
| **DTO-04** | `MediaContentDto` | Transformar DTO de sèrie a entitat | 2026-12-01 | `MediaContent` creat amb `type=series` i `DateTime` | Superada | Cap |
| **DTO-05** | `MediaContentDto` | Rebutjar codi de tipus desconegut | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **DTO-06** | `MediaContentDto` | Rebutjar format de data no vàlid | 2026-12-01 | `ArgumentError` capturat correctament | Superada | Cap |
| **DTO-07** | `MediaContentDto` | Propagació de validacions del domini | 2026-12-01 | `ArgumentError` de `MediaContent` propagat | Superada | Cap |

---

## 3. Resum d'Execució

- **Total casos previstos:** 20  
- **Superades:** 20  
- **No superades:** 0  
- **Bloquejades:** 0  
- **No executades:** 0  
- **Percentatge superat:** 100%
