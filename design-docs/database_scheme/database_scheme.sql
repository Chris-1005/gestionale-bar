PRAGMA foreign_keys = ON;

--1 FORNITORI

CREATE TABLE IF NOT EXISTS Fornitore(
id_f INTEGER PRIMARY KEY AUTOINCREMENT,
ragione_sociale TEXT NOT NULL UNIQUE,
p_iva TEXT NOT NULL UNIQUE,
indirizzo TEXT,
citta TEXT,
provincia TEXT,
cap TEXT,
paese TEXT DEFAULT 'Italia',
telefono_fisso TEXT,
telefono_mobile TEXT,
persona_riferimento TEXT,
agente TEXT,
mobile_agente TEXT,
corriere TEXT,
mobile_corriere TEXT,
mail TEXT,
note TEXT,
reparto TEXT NOT NULL DEFAULT 'ENTRAMBI'
		CHECK (reparto IN ('BAR', 'CUCINA', 'ENTRAMBI'))
);

--2 TESTATA FATTURA (ACQUISTO)
CREATE TABLE IF NOT EXISTS Acquisto(
id_a INTEGER PRIMARY KEY AUTOINCREMENT,
id_fornitore INTEGER NOT NULL,
numero_fattura TEXT NOT NULL,
data_acquisto TEXT NOT NULL, --formato YYYY-MM-DD
--chiave esterna id fornitore
FOREIGN KEY (id_fornitore) REFERENCES Fornitore(id_f) ON DELETE RESTRICT,
--controllo che non esista un acquisto che abbia già questi 3 campi 
UNIQUE (id_fornitore, numero_fattura, data_acquisto)
);

--3 ANAGRAFICA PRODOTTI
CREATE TABLE IF NOT EXISTS Prodotto(
id_p INTEGER PRIMARY KEY AUTOINCREMENT,
nome TEXT NOT NULL CHECK(LENGTH(TRIM(nome)) > 0),
produttore TEXT CHECK (produttore IS NULL OR LENGTH(TRIM(produttore)) > 0)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_prodotto_unico
ON Prodotto (LOWER(nome), LOWER(COALESCE(produttore, '')));

--4 RIGHE DI DETTAGLIO DELLA FATTURA(campi dell'acquisto)
CREATE TABLE IF NOT EXISTS RigaAcquisto(
id_ra INTEGER PRIMARY KEY AUTOINCREMENT,
id_acquisto INTEGER NOT NULL,
id_prodotto INTEGER NOT NULL,
reparto TEXT NOT NULL CHECK (reparto IN ('BAR', 'CUCINA', 'ENTRAMBI')),
quantita REAL NOT NULL CHECK (quantita > 0 ),
unita TEXT NOT NULL CHECK(unita IN('KG','G','L','ML','PZ')),
peso_confezione REAL NOT NULL CHECK(peso_confezione > 0),
aliquota INTEGER NOT NULL CHECK (aliquota IN (4,5,10,22)),
costo_netto_confezione REAL NOT NULL CHECK (costo_netto_confezione > 0),
scarto_percentuale REAL NOT NULL DEFAULT 0 CHECK (scarto_percentuale >= 0 AND scarto_percentuale < 100),
prezzo_kg_fattura_netto REAL CHECK (prezzo_kg_fattura_netto IS NULL OR prezzo_kg_fattura_netto > 0),
--chiave esterna testata fattura
FOREIGN KEY(id_acquisto) REFERENCES Acquisto(id_a) ON DELETE CASCADE,
--chiave esterna prodotto
FOREIGN KEY(id_prodotto) REFERENCES Prodotto(id_p) ON DELETE RESTRICT
);


