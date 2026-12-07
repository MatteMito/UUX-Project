# Appunti di progettazione e scelte di design

## Perimetro e prime scelte

- Abbiamo progettato il portale web principalmente per chi lo usa da PC. L'ipotesi iniziale su mobile prevedeva un codice SMS a ogni accesso. Riproponeva la difficoltà emersa con SPID, perché anche chi prenotava da PC doveva passare al telefono. Sul computer abituale abbiamo quindi previsto l'accesso con PIN dopo la prima autenticazione con SPID o CIE. L'uso da smartphone resta secondario.
- Abbiamo concentrato gli scenari su prenotazione, gestione degli appuntamenti e supporto familiare. Consultazione semplice e modifica anagrafica sono rimaste fuori dagli scenari principali perché meno rappresentative del problema di prenotazione. Il pagamento è rimasto un passaggio collegato alla visita.
- Per il cast ci servivano quattro situazioni diverse. Pina e Renato ci hanno fatto confrontare due livelli di autonomia. Elena e Amina hanno portato due modi di assistere, a distanza e in presenza. Abbiamo lasciato fuori una figura sanitaria o di farmacia, esterna ai segmenti intervistati, e un profilo di dipendenza totale, per cui avevamo poche evidenze. Un secondo caregiver simile a Elena avrebbe ripetuto le stesse esigenze progettuali.

## Dalle personas alle schermate

- **Pina.** Dalla home portiamo in primo piano la prossima visita e l’avvio della prenotazione. Nel percorso guidato lasciamo visibili i passaggi e il riepilogo prima della conferma. Con il Co-pilota Elena può indicare dove guardare, mentre Pina mantiene il controllo dei comandi. [Home](wireframes/wf-02.png) · [Co-pilota](wireframes/wf-07.png)
- **Elena.** Per le operazioni autorizzate per conto del familiare abbiamo previsto un percorso in delega. Il profilo attivo resta riconoscibile anche quando la caregiver agisce in fretta. Prima della disdetta mostriamo la visita che sta per annullare. Dopo la conferma lasciamo dieci minuti per ripensarci. [Deleghe](wireframes/wf-15.png) · [Conferma della disdetta](wireframes/wf-13.png) · [Ripensamento](wireframes/wf-14.png)
- **Renato.** Abbiamo affiancato servizio pubblico e libera professione per rendere visibili costi ed esenzioni prima di scegliere sede e orario. Le istruzioni essenziali restano nella schermata, con gli approfondimenti disponibili su richiesta. Così chi conosce già il percorso può proseguire senza perdere il confronto a colpo d’occhio. [Confronto dei costi](wireframes/wf-04.png)
- **Amina.** Se deve interrompere una prenotazione, Amina può salvare la pratica da «Serve aiuto?» e riprenderla dal punto raggiunto. Il promemoria condivisibile permette di coordinarsi in famiglia e ridurre il rischio di prenotazioni doppie. [Pannello di aiuto](wireframes/wf-19.png) · [Promemoria](wireframes/wf-10.png)

## Verifica e scelte rinviate

- Nel pilot abbiamo esteso il primo compito alla consultazione guidata del bollettino pagoPA. Volevamo osservare se chi prenota riesce a trovare sull’avviso i dati richiesti. La guida visiva e il recupero della ricevuta sono due passaggi distinti nel flusso. [Pagamento assistito](wireframes/wf-17.png) · [Ricevute](wireframes/wf-18.png)
- Le criticità sotto la soglia di priorità della Fase A (ID-03, ID-04, ID-06, ID-07, ID-11) erano classificate «Prossima release». Il redesign interviene comunque sull’impaginazione (ID-03), sul lessico e sul confronto tra i regimi (ID-04) e sul recupero del punto raggiunto (ID-11). Abbiamo rinviato la compatibilità con le tecnologie assistive (ID-06) e l’uso della cronologia e della gestione degli appuntamenti su schermo piccolo (ID-07).
- Dopo i test abbiamo annotato tre correzioni per le schermate: distinguere l’etichetta di prossimità dai pulsanti, indicare quando parte l’SMS di disdetta e rendere la disdetta più facile da trovare nella scheda della visita. La vista compatta delle deleghe è rimasta tra gli sviluppi futuri per chi assiste più familiari.

Riferimenti nel report PDF: cast e scenari (Fase B), scheda di progettazione e confronto prima/dopo (Fase C), pilot, rilievi e raccomandazioni (Fase D).
