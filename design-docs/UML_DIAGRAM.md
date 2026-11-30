```mermaid
classDiagram

class Fornitore{
    -int idFornitore
    -String ragioneSociale
    -String pIva
    -String indirizzo
    -String citta
    -String provincia
    -String cap
    -String paese
    -String telefonoFisso
    -String telefonoMobile
    -String personaRiferimento
    -String agente
    -String mobileAgente
    -String corriere
    -String mobileCorriere
    -String mail
    -String note
    -String reparto
    +Fornitore(String ragioneSociale, ...)
    +Fornitore(int idF, String ragioneSociale, ...)
    +toString() String
}

class Acquisto{
    -int idAcquisto
    -String numeroFattura
    -LocalDate dataAcquisto
    +Acquisto(String numeroFattura, LocalDate dataAcquisto, Fornitore fornitore)
    +Acquisto(int idAcquisto, String numeroFattura, LocalDate dataAcquisto, Fornitore fornitore)
    +nettoTotale() Real
    +aggiungiRiga(RigaAcquisto riga) void
    +rimuoviRiga(RigaAcquisto riga) void
}

class RigaAcquisto{
    
}

Acquisto "0..*" o-- "1" Fornitore : fornitore
Acquisto "1" *-- "1..*" RigaAcquisto : righe