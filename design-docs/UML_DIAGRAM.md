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
    +Fornitore(int idFornitore, String ragioneSociale, ...)
    +toString() String
}

class Acquisto{
    -int idAcquisto
    -String numeroFattura
    -LocalDate dataAcquisto
    +Acquisto(String numeroFattura, LocalDate dataAcquisto, Fornitore fornitore)
    +Acquisto(int idAcquisto, String numeroFattura, LocalDate dataAcquisto, Fornitore fornitore)
    +nettoTotale() double
    +aggiungiRiga(RigaAcquisto riga) void
    +rimuoviRiga(RigaAcquisto riga) void
}

class RigaAcquisto{
    -int idRigaAcquisto
    -String reparto
    -double quantita
    -String unita
    -double pesoConfezione
    -int aliquota
    -double costoNettoConfezione
    -double scartoPercentuale
    -Double prezzoKgDaFatturaNetto
    +RigaAcquisto(int idRigaAcquisto, String reparto ... )
    +RigaAcquisto(String reparto, double quantita ... )
}

class Prodotto{
    -int idProdotto
    -String nomeProdotto
    -String produttore
    +Prodotto(int idProdotto, String nomeProdotto, String Produttore)
    +Prodotto(String nomeProdotto, String Produttore)
    +toString() String
}

Acquisto "0..*" o-- "1" Fornitore : fornitore

Acquisto "1" *-- "1..*" RigaAcquisto : righe

RigaAcquisto "0..*" o-- "1" Prodotto : prodotto