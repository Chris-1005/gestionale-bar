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
nella schermata inserimento prodotti ci sarà anche qui una doppia scelta che sarà:
- **INSERIMENTO PRODOTTI CON FATTURE DIVERSE**
- **INSERIMENTO PRODOTTI CON STESSA FATTURA**

