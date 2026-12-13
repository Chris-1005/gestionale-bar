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
    -Reparto reparto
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
    +costoTotaleNetto() BigDecimal
    +costoTotaleIvato() BigDecimal
    +totaleValoreIva() BigDecimal
    +getRighe() List~RigaAcquisto~
    +aggiungiRiga(RigaAcquisto riga) void
    +rimuoviRiga(RigaAcquisto riga) void
}

%%unico metodo get esplicito perchè è molto importante

class RigaAcquisto{
    -int idRigaAcquisto
    -Reparto reparto
    -BigDecimal quantita
    -UnitaMisura unita
    -BigDecimal pesoConfezione
    -int aliquota
    -BigDecimal costoNettoConfezione
    -BigDecimal scartoPercentuale
    -BigDecimal prezzoKgDaFatturaNetto
    +RigaAcquisto(int idRigaAcquisto, Prodotto prodotto, Reparto reparto, ...)
    +RigaAcquisto(Prodotto prodotto, Reparto reparto, BigDecimal quantita, ...)
    +pesoTotale() BigDecimal
    +pesoNetto() BigDecimal
    +costoIvatoPerConfezione() BigDecimal
    +costoTotaleIvato() BigDecimal
    +costoTotaleNetto() BigDecimal
    +valoreIva() BigDecimal
    +totaleValoreIva() BigDecimal
    +prezzoKgDaFatturaIvato() BigDecimal
    +controlloPrezzoKgDaFatturaIvato() BigDecimal
    +controlloPrezzoKgDaFatturaNetto() BigDecimal
    +calcolaSconto() BigDecimal
    +costoReale(boolean ivato) BigDecimal
    +costoRealePerUnita(boolean ivato) BigDecimal
    +costoRealeAlKg(boolean ivato) BigDecimal
    +costoRealePerUnitaAlKg(boolean ivato) BigDecimal
    -scorporaIva(BigDecimal importoIvato, int aliquota)$ BigDecimal
    +costoNettoPerConfezione(BigDecimal costoIvatoConfezione, int aliquota)$ BigDecimal
    +prezzoKgDaFatturaNetto(BigDecimal prezzoKgDaFatturaIvato, int aliquota)$ BigDecimal
    +calcolaScartoPercentuale(BigDecimal pesoLordo, BigDecimal pesoNetto)$ BigDecimal
}

class Prodotto{
    -int idProdotto
    -String nomeProdotto
    -String produttore
    +Prodotto(int idProdotto, String nomeProdotto, String produttore)
    +Prodotto(String nomeProdotto, String produttore)
    -normalizzaTesto(String testo)$ String
    +toString() String
}

%%metodi getters e setters dati per scontato e decisione in fase di scrittura di codice in base alle necessità

class Reparto{
    <<enumeration>>
    BAR
    CUCINA
    ENTRAMBI
    -String descrizione
    +getDescrizione() String
    +daStringa(String valore)$ Reparto
    +toString() String
}

class UnitaMisura{
    <<enumeration>>
    KG
    G
    L
    ML
    PZ
    -String simbolo
    -BigDecimal fattoreVersoBase
    -boolean soloValoreIntero
    +getSimbolo() String
    +isConvertibile() boolean
    +isSoloValoreIntero() boolean
    +convertiInBase(BigDecimal valore) BigDecimal
    +daStringa(String valore)$ UnitaMisura
    +toString() String
}

Acquisto "0..*" o-- "1" Fornitore : fornitore

Acquisto "1" *-- "1..*" RigaAcquisto : righe

RigaAcquisto "0..*" o-- "1" Prodotto : prodotto

Fornitore --> "1" Reparto : reparto

RigaAcquisto --> "1" Reparto : reparto

RigaAcquisto --> "1" UnitaMisura : unita

```