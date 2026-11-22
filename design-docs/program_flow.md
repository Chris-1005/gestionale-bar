# FLUSSO DEL PROGRAMMA
## SCHEDA HOME
la scheda home è quella di apertura del programma ed è composta da una barra laterale con tutti quante le funzionalità e al centro BAR o CUCINA. All'inizio si seleziona bar o cucina e poi quello che si desidera fare. Dopo aver selezionato si apre la barra laterale del programma e si seleziona ciò che si desidera fare, intanto in alto c'è evidenziato dove si sta operando. E' possibile effettuare uno switch di dove si sta operando cliccandoci sopra. Ovviamente lo switch implica dei controlli come il fatto che si può cambiare senza problemi al di fuori di una schermata aperta mentre ci sarà un messaggio di avviso se si vuole cambiare a inserimento in corso perchè ciò comporterà il cambiamento di tutti i campi reparto che di base erano impostati sull'altro reparto. Nel database ci saranno tre voci per reparto e saranno
- **BAR**
- **CUCINA**
- **ENTRAMBI** 

così facendo possiamo gestire ad esempio i fornitori che sono per entrambi oppure in futuro prodotti come sale, zucchero ecc. che si utilizzano in entrambi i reparti.

![MOCKUP DOPPIO COMPORTAMENTO SCHERMATA PRINCIPALE](mockup/Principale_giusta.jpg)

## GESTIONE FORNITORI
un fornitore viene identificato univocamente tramite la sua partita iva **P.IVA**. All'interno della schermata fornitori ci saranno i campi:
- **Ragione sociale società**
- **P.IVA**
- **Indirizzo**
- **Città**
- **Provincia**
- **Cap**
- **Paese**
- **Telefono fisso**
- **Telefono mobile**
- **Persona di riferimento**
- **Agente**
- **Mobile Agente**
- **Corriere**
- **Mobile Corriere**
- **Mail**
- **Note**

ci saranno 2 pulsanti:
- **salva**
- **annulla**

### CONTROLLI SU INSERIMENTI CAMPI
ci sono vari controlli da fare in questi campi, partiamo da quelli di base e poi ci concentriamo sui controlli per fornitori già esistenti.
- **P.IVA** = controllare che siano tutti numeri e esattamente 11 cifre ma in caso di partita Iva già esistente bisogna segnalarlo e gestirlo.
- **Città** = solo lettere e spazi, niente numeri.
- **Provincia** = giusto 2 lettere, verranno portare in maiuscolo in automatico.
- **Cap** = giusto 5 numeri.
- **Paese** = Italia impostato di base. solo lettere e spazi niente numeri
- **Telefono fisso** = bisogna controllare che ci siano min 8 , max 15 numeri. controllo che siano solo numeri.
- **Telefono mobile** = bisogna controllare che ci siano min 8 , max 15 numeri. controllo che siano solo numeri.
- **Mobile Agente** = bisogna controllare che ci siano min 8 , max 15 numeri. controllo che siano solo numeri.
- **Mobile Corriere** = bisogna controllare che ci siano min 8 , max 15 numeri. controllo che siano solo numeri.
- **Mail** = bisogna controllare che ci sia obbligatoriamente una @ e un .

### COMPORTAMENTO IN CASO DI FORNITORE GIA' ESISTENTE
in caso venga individuata una partita iva già inserita nel database uscirà un messaggio dove verrà avvisato l'utente che il fornitore è già esistente e se si vuole modificare i parametri oppure no. Verrà bloccato l'inserimento in caso non si vogliano modificare i parametri dato che bisogna bloccare l'utente dall'inserimento di una doppia partita Iva uguale.

### RICERCA E MODIFICA FORNITORE
verrà implementata una scheda dove è possibile selezionare tra la semplice ricerca del fornitore per visionarne i dati e la modifica dei dati inerenti ad un fornitore. La ricerca di un fornitore sarà effettuata o tramite partita Iva oppure tramite ragione sociale. Verrà utilizzata una grid per riuscire a visionare bene tutti i fornitori per poi selezionarne uno e caricarsi tutti i dati. Nella sola visualizzazione non ci saranno controlli mentre nella ricerca con modifica ci saranno controlli su:
- **P.IVA** = se nella modifica si inserisce una partita iva già esistente allora l'utente verrà avvisato e verrà mostrato il messaggio precedente su modifica del fornitore oppure non fare nulla e ovviamente verrà bloccata la modifica
- **Ragione sociale società** = se nella modifica viene inserito il nome di un' altra società l'utente verrà bloccato e dovrà reinserire il campo.

Negli ultimi due casi il controllo andrà fatto su tutti quanti i fornitori escluso quello che è stato selezionato come da modificare.

### CAMPI NULLI
è possibile avere dei campi nulli nell'inserimento di un fornitore e questi campi sono:
- **Indirizzo**
- **Città**
- **Provincia**
- **Cap**
- **Paese**
- **Telefono fisso**
- **Telefono mobile**
- **Persona di riferimento**
- **Agente**
- **Mobile Agente**
- **Corriere**
- **Mobile Corriere**
- **Mail**
- **Note**

### CAMPI NON NULLI OBBLIGATORI
i campi non nulli obbligatori sono:
- **Ragione sociale società**
- **P.IVA**

### DATABASE
nel database ci saranno tutti i campi più un ulteriore campo reparto che per ora sarà fisso su entrambi sempre. In caso di necessità sarà facilmente inseribile anche la box dove si inserisce il reparto del fornitore dove opera. Per comodità è meglio lasciarlo su entrambi dato che un fornitore può operare senza problemi in più campi.

![MOCKUP SCHERMATA FORNITORI GENERALE](mockup/Fornitore_giusta.jpg)


## GESTIONE INSERIMENTO PRODOTTI
nella schermata inserimento prodotti ci sarà una sezione univoca per più prodotti stessa fattura o una sola fattura. la prima cosa che bisogna fare è selezionare in modo obbligatorio
- **fornitore**
- **fattura**
- **data**
- **nome prodotto**
- **reparto**

Poi da li si potrà operare effettivamente su gli altri campi che sono
- **Produttore**
- **Quantità**
- **Unità**
- **Peso Confezione**
- **Peso Totale**
- **Aliquota**
- **Seleziona: Costo Ivato / Costo Netto**
- **Costo Ivato Per Confezione**
- **Costo Netto Per Confezione**
- **Valore Iva**
- **Costo Totale Ivato**
- **Costo Totale Netto**
- **Totale Valore Iva**
- **Seleziona: Nessuno / Calcolato / Auto**
- **Peso Lordo**
- **Peso Netto**
- **Scarto %**
- **Seleziona: Prezzo Ivato / Prezzo Netto**
- **Prezzo al kg da fattura ivato**
- **Prezzo al kg da fattura netto**
- **Controllo Prezzo al kg da fattura ivato**
- **Controllo Prezzo al kg da fattura netto**
- **Costo Reale**
- **Costo Reale Al Kg**
- **Costo Reale Per Unità**
- **Costo Reale Per Unità Al Kg**
- **Sconto**

ci saranno poi 5 pulsanti:
- **AGGIUNGI ALLA FATTURA** = si occupa di salvare temporaneamente i dati in una lista in basso in caso ci siano più prodotti
- **SALVA FATTURA** = salva contemporaneamente tutti i dati inseriti in precedenza di tutti i prodotti in un acquisto unico
- **MODIFICA RIGA** = una volta selezionata la riga della tabella si attiva questo pulsante che ti permette di modificare i valori della riga in caso di refuso
- **ELIMINA RIGA** = una volta selezionata la riga della tabella si attiva questo pulsante che ti permette di eliminare un prodotto dalla lista
- **ANNULLA** = ti fa eliminare tutto quello che hai fatto fino a quel momento di non salvato ancora. Ciò non comporta annullamento di prodotti già salvati. 

### CONTROLLI SUI CAMPI
ci sono dei controlli da fare su vari campi anche contemporaneamente:
- **fattura + fornitore + data** = questi 3 campi insieme mi defininiscono un acquisto quindi in tal caso vengano inseriti questi 3 campi già esistenti di un acquisto allora dovrà comparire un messaggio dove l'utente può selezionare se caricare tutti i prodotti di quell'acquisto per fare una modifica oppure semplicemente annullare l'operazione
- **data** = bisogna effettuare un controllo sulla data e le date possibili sono tutte tranne quelle non esistenti oppure future. All'apertura della scheda la data viene inserita in automatico poi in caso voglia essere cambiata dall'utente sarà possibile farlo
- **reparto** = sarà compilato in automatico dalla selezione fatta in precedenza all'inizio oppure semplicemente cambiando dalla riga in alto. In caso voglia essere cambiato sarà fatto un controllo esplicito quindi un messaggio di avviso. Il controllo lo rendo meno forte se ci sono 2 o più prodotti dato che è possibile che una fattura può avere più prodotti con più "destinazioni"
- **quantità** = la quantità deve essere obbligatoriamente maggiore di 0 in tal caso verrà dato errore e bisognerà inserirla di nuovo
- **unità** = ci sono delle unità di misura prefissate da selezionare
- **peso confezione** = deve essere obbligatoriamente maggiore di 0 e in caso venga selezionata come unità il "pz" allora dovrà essere per forza un numero intero
- **peso totale** = sarà un campo bloccato di sola visualizzazione e verrà calcolato in automatico
- **aliquota** = dovrà essere selezionabile da una lista di 4 possibilità (4%,5%,10%,22%)
- **seleziona: Costo Ivato\Costo Netto** = verrà selezionato dall'utente che sa di cosa è in possesso e quindi se dovesse avere il costo netto allora seleziona netto e verrà bloccata la cella ivato e successivamente all'inserimento del valore del costo netto verrà calcolato in automatico l'ivato(anche il viceversa è possibile). E' possibile anche cambiare e quindi si blocca il netto e si sblocca l'ivato rendendo così possibile il ricalcolo in caso di un errore di battitura
- **Costo Netto\Costo Ivato per confezione** = dovrà essere necessariamente maggiore di 0
- **Seleziona nessuno\calcolato\ auto** = questo serve per il calcolo dello scarto e in base alla selezione ci sono 3 comportamenti diversi:
    - **NESSUNO** = scarto non presente quindi nessun campo verrà toccato
    - **CALCOLATO** = bisogna inserire i campi peso lordo e peso netto e verrà calcolato in automatico
    - **AUTOMATICO** = lo scarto viene inserito manualmente dall'utente
- **Peso Lordo** = il campo deve essere maggiore di 0 e non deve essere minore del peso netto al calcolo dello scarto
- **Peso Netto** = il campo deve essere maggiore di 0 e non deve essere maggiore del peso lordo al calcolo dello scarto
- **Scarto** = deve essere necessariamente una percentuale e non può essere il 100%
- **seleziona: Prezzo Ivato\Prezzo Netto** = stesso comportamento precedente

### CAMPI CON VALORI DECIMALI
tutti i campi che hanno valori decimali devono essere necessariamente a 4 cifre decimali(richiesto esplicitamente da chi vuole il programma) e bisogna sempre convertire virgole in punti per facilitare il database e calcoli interni.

### DATABASE
vediamo ora come gestire il database per l'inserimento dei vari campi
- **fornitore** = deve essere non nullo obbligatoriamente
- **fattura** = deve essere non nullo obbligatoriamente
- **data** = deve essere non nullo obbligatoriamente
- **nome prodotto** = deve essere non nullo obbligatoriamente
- **produttore** = potrebbe essere nullo in caso non si conosca
- **reparto** = deve essere non nullo obbligatoriamente
- **Quantità** = deve essere non nullo obbligatoriamente
- **Unità** = deve essere non nullo obbligatoriamente
- **Peso Confezione** = deve essere non nullo obbligatoriamente
- **Peso Totale** = non c'è nel database, viene ricavato ogni volta da quantità e peso confezione
- **Aliquota** = deve essere non nullo obbligatoriamente
- **Costo Ivato Per Confezione** = non c'è nel database e viene ricavato ogni volta dal costo netto
- **Costo Netto Per Confezione** = deve essere non nullo obbligatoriamente
- **Valore Iva** = non c'è nel database e viene ricavato ogni volta
- **Costo Totale Ivato** = non c'è nel database e viene ricavato ogni volta
- **Costo Totale Netto** = non c'è nel database e viene ricavato ogni volta
- **Totale Valore Iva** = non c'è nel database e viene ricavato ogni volta
- **Peso Lordo** = non c'è nel database
- **Peso Netto** = non c'è nel database 
- **Scarto %** = deve essere non nullo obbligatoriamente, al massimo può essere 0
- **Prezzo al kg da fattura ivato** = non c'è nel database e viene ricavato ogni volta
- **Prezzo al kg da fattura netto** = potrebbe essere nullo in caso non si conosca dato che si parla di pezzi o altro
- **Controllo Prezzo al kg da fattura ivato** = non c'è nel database e viene ricavato ogni volta 
- **Controllo Prezzo al kg da fattura netto** = non c'è nel database e viene ricavato ogni volta
- **Costo Reale** = non c'è nel database e viene ricavato ogni volta
- **Costo Reale Al Kg** = non c'è nel database e viene ricavato ogni volta
- **Costo Reale Per Unità** = non c'è nel database e viene ricavato ogni volta
- **Costo Reale Per Unità Al Kg** = non c'è nel database e viene ricavato ogni volta
- **Sconto** = non c'è nel database e viene ricavato ogni volta

### GESTIONE DEL RICHIAMO ULTIMO ACQUISTO
se all'inserimento di fornitore, produttore, prodotto viene riconosciuta una ricorrenza, quindi è già stato inserito almeno una volta quel prodotto con quel produttore e con quel fornitore, allora verranno richiamati tutti i campi tranne **quantità** e verrà scritto in alto che è stata richiamato l'ultimo acquisto e la data dell'ultimo acquisto. Questo processo velocizza di molto gli acquisti ricorrenti.

![MOCKUP INSERIMENTO PRODOTTI](mockup/Acquisti%20prodotto.jpg)

### RICERCA E MODIFICA ACQUISTO
questa parte ha 2 tipi di utilizzo, la prima è una semplice visualizzazione invece l'altra ti permette di lavorare sul database e modificare eventuali errori. la scheda in generale sarà composta da un campo di ricerca dove possiamo inserire 3 tipi di parametri di ricerca
- **fornitore**
- **fattura**
- **prodotto** (filtrerà gli acquisti con quel prodotto all'interno)
oltre a questi 3 parametri si potrà filtrare ancor di più grazie all'inserimento di 2 date che corrisponderanno a data di inizio e di fine quindi le due date tra cui cercare e poi l'ultimo campo è quello del reparto quindi cucina bar o entrambi. Una volta selezionato uno di questi 3 parametri(basta uno solo per iniziare a filtrare) sarà possibile selezionare l'acquisto che ci interessa che sarà disposto dall'ultimo al primo e da li verranno caricati i dati in una seconda tabella come anteprima. Da li poi si potranno utilizzare 2 pulsanti:
- **Dettagli** = farà aprire la schermata con tutti i dettagli dei vari prodotti con sola visualizzazione quindi riutilizzando la vecchia schermata di inserimento ma rendendo tutto a sola lettura
- **Modifica** = farà aprire la schermata di inserimento però stavolta al posto di inserire nel database semplicemente faremo un UPDATE quindi un aggiornamento. Sarà possibile modificare tutto del prodotto, a partire dal fornitore fino alla stessa fattura  

l'altro pulsante aggiuntivo è **Elimina** che ti permette di eliminare un acquisto per intero.
### TRASFORMAZIONI DEI MOCKUP TRAMITE IA
ho fatto sviluppare all'IA le parti grafiche sviluppate e più o meno il risultato finale sarà del tipo:
![MOCKUP IA HOME](mockup/home.jpeg)
![MOCKUP IA INSERIMENTO FORNITORI](mockup/Inserimento_fornitori.jpeg)
![MOCKUP IA INSERIMENTO PRODOTTI](mockup/Inserimento_prodotti.jpeg)
![MOCKUP IA RICERCA E MODIFICA FORNITORI](mockup/ricerca_modifica_prodotti.jpeg)

è una simulazione quindi alcuni dati all'interno delle schermate sono mancanti. Tutti i dati reali sono scritti sopra.

## BACKUP E SALVATAGGIO DATI
per il backup e salvataggio dati ci saranno un pulsante per esportare il db e quindi fare un backup manuale mentre in automatico verrà fatto un backup ad ogni chiusura del programma e verranno salvati solo gli ultimi 5/6 backup, tutti gli altri poi cancellati. In caso di necessità è possibile inserire anche un backup automatico ogni n minuti. I pulsanti in totale saranno 3:
- **ESPORTA** = ti permette di fare un backup manuale
- **RIPRISTINA ULTIMO BACKUP** = ti permette di ripristinare i dati all'ultimo backup effettuato in caso di errore. Sarà richiesto un doppio controllo in tal caso dato che si tratta di un'operazione abbastanza rischiosa dove vengono trattati i dati.

backup automatici e quelli alla chiusura invece vengono fatti in background.







