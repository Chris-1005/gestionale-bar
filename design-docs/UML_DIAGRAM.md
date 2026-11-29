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
    -String Agente
    -String MobileAgente
    -String corriere
    -String mobileCorriere
    -String mail
    -String note
    -String reparto
    +Fornitore(String ragioneSociale, ...)
    +Fornitore(int idF, String ragioneSociale, ...)
    +toString() String
}