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
    +RigaAcquisto(int idRigaAcquisto, Prodotto prodotto, String reparto, ...)
    +RigaAcquisto(Prodotto prodotto, String reparto, double quantita, ...)
    +pesoTotale() double
    +pesoNetto() double
    +costoIvatoPerConfezione() double
    +costoTotaleIvato() double
    +costoTotaleNetto() double
    +valoreIva() double
    +totaleValoreIva() double
    +prezzoKgDaFatturaIvato() Double
    +controlloPrezzoKgDaFatturaIvato() double
    +controlloPrezzoKgDaFatturaNetto() double
    +calcolaSconto() Double
    +costoReale(boolean ivato) double
    +costoRealePerUnita(boolean ivato) double
    +costoRealeAlKg(boolean ivato) double
    +costoRealePerUnitaAlKg(boolean ivato) double
    -scorporaIva(double importoIvato, int aliquota)$ double
    +costoNettoPerConfezione(double costoIvatoConfezione, int aliquota)$ double
    +prezzoKgDaFatturaNetto(double prezzoKgDaFatturaIvato, int aliquota)$ double
    +calcolaScartoPercentuale(double pesoLordo, double pesoNetto)$ double
}

class Prodotto{
    -int idProdotto
    -String nomeProdotto
    -String produttore
    +Prodotto(int idProdotto, String nomeProdotto, String produttore)
    +Prodotto(String nomeProdotto, String produttore)
    +toString() String
}

Acquisto "0..*" o-- "1" Fornitore : fornitore

Acquisto "1" *-- "1..*" RigaAcquisto : righe

RigaAcquisto "0..*" o-- "1" Prodotto : prodotto