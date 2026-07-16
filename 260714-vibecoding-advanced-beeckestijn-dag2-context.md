# Vibe Coding Advanced — De backend: database, auth & security

Datum: 15 juli 2026 · Niveau: Gevorderd · AI-tools: Claude (Desktop) & Codex · Onderwerp: Van prototype naar live applicatie

> Contextbestand gegenereerd vanuit de TwoFeetUp Workshop Hub. Plak dit in een AI-chat om met de inhoud van deze trainingsdag verder te werken.

## Over deze training

Welkom bij Vibe Coding Advanced. Hier vind je per dag de opdrachten, kopieer-prompts en de slides. Veel bouwplezier.

## Opdrachten

### 1. Bouw een gastenboek (nog zonder database)

Je eerste stap: een simpel gastenboek dat je zo kunt uitproberen. Er zit nog géén database onder — dat voel je zo. Maak een nieuwe map, zet er git onder (zoals gisteren), en laat de AI de pagina bouwen.

**Test het.** Typ een paar berichten → ververs de pagina → ze zijn weg. Dat is het probleem: je pagina heeft geen geheugen. Dat lossen we in de volgende stap op.

**Prompt — Statisch gastenboek**

```
Maak in deze map een gastenboek als één webpagina: een formulier met een naam en een bericht,
en daaronder de lijst met geplaatste berichten. Nog géén database — de berichten hoeven alleen
te verschijnen zolang de pagina open is. Geef nette, moderne opmaak en leg kort uit hoe ik de
pagina open.
```

### 2. Hang er een lokale database achter

Nu geef je hetzelfde gastenboek een echt geheugen met een lokale database (SQLite: één bestandje op je computer). Je zult merken hoe snel dit met de AI gaat.

> Let op de sprong: opdracht 1 open je nog door te dubbelklikken; vanaf nu draait je app via een klein servertje (`localhost`). Je harnas (Claude Desktop / Codex) start 'm meestal zelf - laat de AI het draaien en meekijken.

**Test het.** Typ een bericht → ververs → het staat er nog. Sluit alles, start opnieuw → nog steeds daar. Dát is persistentie: je data leeft los van de pagina.

**Prompt — Lokale database erachter**

```
Geef mijn gastenboek een lokale database zodat berichten bewaard blijven, ook na verversen.
Gebruik SQLite (één bestandsdatabase). Ga ervan uit dat ik geen ervaring heb met de terminal:
- controleer eerst of Node al op mijn computer staat, en help me het installeren als dat niet zo is
- gebruik alleen wat standaard in Node zit - geen extra installaties, geen experimentele vlaggen
- start de app voor me en leg uit dat ik de pagina vanaf nu via het webadres (localhost) open,
  niet meer door te dubbelklikken
- vertel me ook hoe ik de app weer stop, en wat ik doe als de poort al bezet is
Laat me daarna zien dat een bericht er na herstart nog steeds is, en waar het databasebestand staat.
```

### 3. Zet je gastenboek in de cloud (Supabase + MCP)

Je lokale database werkt, maar leeft alleen op jouw computer. Nu verhuis je 'm naar Supabase — een database in de cloud — zodat je app er morgen live mee kan. Drie stappen: eerst een gratis Supabase-project, dan de Supabase-MCP koppelen, dan je gastenboek laten verhuizen.

**Stap 1 — Maak een gratis Supabase-project**

1. Ga naar supabase.com en klik op **Start your project**
2. Klik **Continue with GitHub** en daarna **Authorize Supabase**
3. Klik **Create organization** (kies de gratis tier)
4. Geef je project een **naam**, genereer een **wachtwoord** en **sla dat wachtwoord veilig op**
5. Kies een **regio dichtbij** en klik **Create new project** (even wachten tot 'ie klaar is)

> Let op: zet straks **Row Level Security (RLS)** aan op elke tabel. Tabellen die de AI via de MCP aanmaakt, krijgen dat niet vanzelf — en dát is de fout waardoor de meeste vibe-coded apps data lekken. De prompt in stap 3 vraagt de AI dit meteen goed te doen.

**Stap 2 — Koppel de Supabase-MCP aan je harnas**

De MCP is de brug tussen je AI en je Supabase-account. Supabase geeft je hiervoor een kant-en-klare setup-prompt — je hoeft niks zelf te knutselen:

1. Klik rechtsboven in je Supabase-project op **Connect**
2. Kies het tabblad **MCP**
3. Kies bij **Client** je harnas (Claude Code / Claude Desktop / Codex)
4. Laat **Read-only** voorlopig **uit** (je gaat straks een tabel aanmaken)
5. Klik **Copy prompt** en **plak die in je harnas** → de AI voegt de MCP-server toe

**Op het Claude Code-spoor** moet je 'm daarna nog even activeren:

6. Sluit je sessie: typ **`exit`** (of Ctrl-D) en start opnieuw met **`claude --resume`** — zo herlaadt Claude Code de nieuwe MCP-config en pak je je gesprek weer op
7. Typ **`/mcp`** → kies de **Supabase**-server → **Authenticate**; er opent een browser-login, keur de toegang goed
8. Check: vraag *"welke Supabase-projecten zie je via de MCP?"* → een antwoord = het werkt

> **Claude Desktop / Codex:** daar pikt de app de MCP meestal op na een gewone herstart van het programma; de losse `exit`/`claude --resume`- en `/mcp`-stappen hierboven zijn dan niet nodig.

> **Veilig omgaan met deze koppeling.** De MCP krijgt toegang tot je Supabase-account en mag (met Read-only uit) tabellen aanmaken én data verwijderen. Voor een oefenproject is dat prima. Regels: deel de setup-prompt/sleutel nooit in een gedeelde chat of screenshot, push 'm niet naar GitHub, en **zet de koppeling weer uit** (of draai de sleutel) na de training. Gebruik dit nooit met een account waar echte klantdata in staat. Wil je alleen kijken, zet dan **Read-only aan**.

**Stap 3 — Laat de AI je gastenboek verhuizen naar Supabase** (prompt hieronder).

> Waar vind je die twee waarden? Supabase → **Connect** (of **Project Settings → API**): je **Project URL** en je **publishable key** (`sb_publishable_...`). Die twee mogen in je frontend; de **secret key** (`sb_secret_...`) nooit.

**Check.** Typ een bericht in je app en kijk in de **Table Editor** of je rij verschijnt. Nu staat je data in de cloud — precies wat je morgen live nodig hebt. App en database zijn twee dingen; de Table Editor is je venster op de database.

> Loop je vast op *"new row violates row-level security policy"*? Dan staat RLS aan zonder een insert-policy. Vraag de AI: *"voeg een policy toe zodat iedereen (anon) een bericht mag toevoegen en lezen — dit is een openbaar gastenboek zonder login."*

**Extra — voeg zelf een rij toe (Table Editor).** Even vertrouwd raken met je database:

1. Open in Supabase de **Table Editor** en klik je berichten-tabel aan
2. Klik **Insert → Insert row**, vul een naam en bericht in, en klik **Save**
3. **Ververs je app** → jouw handmatig toegevoegde rij staat er ook in

Zo voel je het verschil: je app en je database zijn twee dingen. Wat jij rechtstreeks in de database zet, leest je app gewoon mee.

**Prompt — Verhuis mijn gastenboek naar Supabase**

```
Mijn gastenboek gebruikt nu een lokale SQLite-database. Verhuis de opslag naar mijn
Supabase-project (in de cloud). Doe dit:
- maak via de Supabase-MCP een tabel voor de berichten aan
- zet Row Level Security (RLS) AAN, met policies die passen bij een openbaar gastenboek:
  iedereen mag berichten lezen en toevoegen (we voegen pas in een latere stap logins toe)
- pas mijn app-code aan zodat berichten voortaan naar Supabase worden geschreven en gelezen,
  in plaats van naar SQLite. Gebruik hiervoor mijn project-URL en de publishable key
  (sb_publishable_...) - vraag me die op als je ze nodig hebt. Zet nooit een geheime (secret) key
  in de frontend.
Werk stap voor stap, leg uit welke tabel en velden je maakt, en vertel me hoe ik in de Supabase
Table Editor kan controleren dat een nieuw bericht echt wordt opgeslagen.
```

### 4. Logins, rechten & een security-check

Voeg logins toe aan je app via Supabase. Bouw nóóit je eigen wachtwoord-opslag — gebruik wat er al is. Stel daarna rechten op rij-niveau in (elke gebruiker ziet alleen zijn eigen data) en controleer je beveiliging vóór je iets deelt.

De eerste security-prompt loopt de zes security-basisregels van vandaag langs (secrets, injection, autorisatie, HTTPS, dependencies, keys). De tweede is scherper op toegang tot andermans data — precies waar vibe-coded apps lekken.

> **Ingebouwd op het Claude Code-spoor:** typ gewoon **`/security-review`** — een ingebouwd commando (geen plugin) dat je code nakijkt op o.a. injection, XSS, auth-fouten en dependency-kwetsbaarheden, en fixes voorstelt. Claude Code zit ook in de Claude Desktop-app, dus dit werkt daar net zo. Zit je op het Codex-spoor (of wil je het los)? Gebruik dan de twee security-prompts hieronder — die werken overal.

**Extra — zet de security-basis in je geheugenbestand.** De zes basisregels van vandaag zijn tijdloos. Zet ze in je geheugenbestand (`CLAUDE.md` voor Claude, `AGENTS.md` voor Codex — zie Dag 1, opdracht 3), dan past je AI ze automatisch toe bij álles wat je bouwt. Dat is preventie vooraf; de twee prompts hieronder en `/security-review` blijven je controle achteraf.

Kopieer dit in je geheugenbestand (of vraag je AI: *"zet dit in mijn CLAUDE.md"*):

```
# Security-basis (altijd toepassen)
Pas deze regels standaard toe bij alles wat je bouwt en wijs me actief op overtredingen.

- Secrets nooit in code of git-historie. Keys/wachtwoorden in een .env (die in .gitignore staat);
  nooit een geheime sleutel in de frontend.
- Vertrouw geen gebruikersinvoer: verwerk 'm veilig (injection) en escape alles wat je toont (XSS).
- Ingelogd zijn is geen toestemming. Check bij elke actie of dit MAG, niet alleen óf iemand is
  ingelogd. Zet Row Level Security aan op elke tabel - de database dwingt af, niet het scherm.
- Bouw geen eigen auth of wachtwoord-opslag; gebruik een beproefde oplossing (bijv. Supabase Auth).
- Alles over HTTPS, nooit gevoelige data over http.
- Dependencies: alleen wat nodig is, versies vastzetten, geen libraries met bekende lekken.
- API-keys: aparte key per project, geen productie-keys lokaal, en een spending limit.
```

> Goed om te weten (geen harde regel): Sjoerds werkwijze is **één feature per sessie** — maak het werkend, test het, en commit het vóór je verder gaat. Kleine, afgeronde stappen houden je code veilig én overzichtelijk. We dwingen dit niet af via je geheugenbestand; het is een gewoonte om je eigen te maken.

**Prompt — Basis-authenticatie**

```
Voeg basis-authenticatie toe (e-mail + wachtwoord) via Supabase, zodat gebruikers alleen hun
eigen data zien. Doe het op de veilige, gangbare manier — bouw geen eigen wachtwoord-opslag.
Stel ook rechten in op rij-niveau: een gebruiker mag alleen zijn eigen data wijzigen of
verwijderen. Leg uit wat je instelt.
```

**Prompt — Security-check op de zes basisregels**

```
Doe een security-check van mijn app langs de zes basisregels. Werk als kritische
reviewer, niet als bouwer: zoek problemen, fix nog niks.

1. Secrets — staat er een API-key, secret/service_role-key of wachtwoord in mijn
   code, een comment, of ergens in mijn git-historie? Secrets horen in een .env
   (en .env in .gitignore), nooit in de frontend.
2. Invoer (injection/XSS) — vertrouw niks wat een gebruiker intypt. Wordt invoer
   veilig verwerkt, en escape ik alles wat ik weer op het scherm toon?
3. Autorisatie ≠ ingelogd zijn — checkt mijn code overal of ik dit MÁG zien, niet
   alleen óf ik ben ingelogd? Staat Row Level Security aan op elke tabel?
4. HTTPS — draait alles over https, nergens per ongeluk http waar data overheen gaat?
5. Dependencies — draaien er libraries met bekende kwetsbaarheden mee? Staan de
   versies vast (niet blind auto-latest)?
6. API-keys — aparte keys per project, geen prod-keys lokaal, en een spending limit
   ingesteld?

Geef per punt: wat je vindt, hoe erg het is, en een concrete fix in gewone taal.
Rangschik van meest naar minst kritiek. Fix niets zonder mijn akkoord.
```

**Prompt — Security-review (denk als een aanvaller)**

```
Doe een security-review van mijn app vóór ik 'm deel. Werk als een aanvaller die
binnen probeert te komen, niet als bouwer: zoek gaten, fix nog niks.

Test elk van deze punten óók als NIET-ingelogde gebruiker:
1. Open endpoints — geeft een pagina of endpoint data terug zonder dat je hoeft
   in te loggen?
2. Ander-ID-truc (IDOR) — kan ik data van iemand anders zien of wijzigen door een
   id in de URL of het verzoek aan te passen?
3. Login weghalen — als ik de inlog-header/token weglaat, doet de backend het
   verzoek dan tóch?
4. Rechten op rij-niveau — staat RLS aan op elke tabel, zodat de database (niet
   het scherm) afdwingt dat je alleen bij je eigen data kan?
5. Secrets & injection — geen geheime sleutels in de frontend of git-historie, en
   gebruikersinvoer veilig verwerkt (injection/XSS)?

Geef per bevinding: (a) wat er mis is in gewone taal, (b) hoe erg het is, (c) een
concrete fix. Rangschik van meest naar minst kritiek. Fix niets zonder mijn akkoord.
```

### 5. Loop je vast? Maak van de fout een prompt

Kapotte verbinding, auth die niet werkt, rechten die te streng staan — dat hoort erbij. Plak de foutmelding terug en vraag eerst om begrip, niet om een fix: **lokaliseer → reproduceer → prompt → fix → controleer**.

> Tip: bij een grote fix eerst **plan mode** — laat de AI zijn aanpak voorstellen vóór hij tien bestanden aanpast.

**Debug-superkracht — laat Claude in je browser kijken (Chrome DevTools-MCP).** In plaats van een foutmelding terugplakken, geef je de AI directe ogen op je browser: hij leest zelf de console-fouten en het netwerkverkeer, en kan klikken en testen. Zet 'm op zoals de Supabase-MCP (tweede prompt hieronder).

> Claude Code-spoor: `claude mcp add chrome-devtools npx chrome-devtools-mcp@latest`, dan `exit` → `claude --resume` → `/mcp` om te activeren. (Claude Desktop / Codex: toevoegen zoals de Supabase-MCP.)

**Prompt — Debug-sjabloon**

```
Hier is een foutmelding uit mijn app:

[plak hier de volledige foutmelding / stacktrace]

Wat betekent deze fout, en wat zijn de waarschijnlijke oorzaken — van meest naar minst
waarschijnlijk? Leg het uit voordat je iets aanpast. Stel een fix voor en leg uit waaróm die
werkt.
```

**Prompt — Chrome DevTools-MCP opzetten**

```
Zet de Chrome DevTools-MCP op zodat je mijn app in de browser kunt bekijken en de console-fouten
en het netwerkverkeer kunt lezen. Leg stap voor stap uit wat ik moet doen, en controleer daarna
dat de koppeling werkt.
```

### 6. Vind je edge cases

Draait je database mét logins? Maak 'm robuust.

**Prompt — Welke edge cases mis ik?**

```
Kijk naar [bestand of functie]. Welke edge cases en rare gebruikersinvoer mis ik nu? Denk aan
lege velden, onzin-invoer en onverwacht klikgedrag. Noem de klassiekers en stel per geval voor
hoe ik het netjes opvang.
```

## Recap van de dag

## Wat we vandaag deden

Dag 2 draaide om de achterkant: we gaven jullie apps een geheugen. We begonnen met het HTML-gastenboek van gisteren, zagen waarom een pagina zonder database alles "vergeet" zodra je ververst, en losten dat stap voor stap op — eerst met een lokale database, daarna met een echte cloud-database via Supabase. Onderweg leerden we hoe databases werken, wat MCP is, hoe je veilig vibecodet en hoe je debugt. De rode draad: je hoeft de techniek niet zelf te bouwen, maar je moet wél begrijpen wat er onder de motorkap gebeurt — juist omdat je met "advanced" ook verantwoordelijkheid krijgt over data en veiligheid.

## Van gastenboek naar een echte database: data persistency

We startten met opdracht 1: bouw een gastenboek. Dat werd een simpele HTML-pagina — een front-end. Je kon er een naam en bericht in typen, maar zodra je de pagina ververste, was alles weg. Dat is precies het probleem: een front-end onthoudt niks van zichzelf, hij krijgt bij elke refresh een schone lei.

Een database lost dat op. Het onthouden en beheren van data noemen we **data persistency**. Zonder dat kun je eigenlijk geen serieuze webapplicatie bouwen. De database staat los van de front-end en slaat op wat moet blijven: gebruikers, producten, e-mailadressen, berichten.

Even opgefrist vanuit dag 1: de front-end is wat de gebruiker ziet, de back-end is de achterkant waar het werk gebeurt, en een API lijmt ze aan elkaar. Een back-end en een database zijn niet hetzelfde: de back-end is de hele achterkant (met logica, API-keys, routing), en de database is daarbinnen het stuk software dat data opslaat, beheert en beveiligt. Het beheerstuk daaromheen heet een *database management system*.

## De soorten databases

Er zijn veel typen databases. Je hoeft ze niet uit je hoofd te kennen, maar het helpt om te weten dat de keuze bestaat:

- **Relationeel (SQL)** — de hoofdmoot. Slaat alles op in tabellen met kolommen (datatypes zoals naam, e-mail) en rijen (de echte data). Via ID's koppel je tabellen aan elkaar (gebruikers, producten, winkelmandje). De taal om zo'n database te bevragen heet **SQL**; Claude schrijft die voor je onder de motorkap. Bekende motoren: SQLite, PocketBase en de zware powerhouse **Postgres**.
- **Documentdatabases** — voor niet-tabulaire data (Word, Excel, PDF, foto's). Voorbeeld: MongoDB.
- **Key-value** — een sleutel met een waarde, supersnel. Voorbeeld: Redis, vaak gebruikt voor caching (tijdelijk data opslaan).
- **Graph** — voortgekomen uit de tekorten van relationele databases. In plaats van tabellen te koppelen, zoekt hij via een graaf zelf zijn data. Ideaal voor netwerken (denk aan connecties-van-connecties op LinkedIn of Facebook).
- **Time series** — voor heel veel meetpunten over tijd (denk aan koersgrafieken bij een handelsplatform).
- **Vector** — de nieuwe categorie, ontstaan door AI. Zie de volgende sectie.

Veel van deze software is gratis en open source: grote bedrijven ontwikkelen het en zetten het op een publieke GitHub-repo zodat iedereen het kan gebruiken. Handig detail: **Postgres** is zo'n allrounder dat hij ook documenten, caching én vectoren aankan — je kunt hem dus ook als vector-database inzetten.

## Vector-databases, embeddings en semantisch zoeken

Een AI geeft **semantische waarde** aan woorden. Neem "bank": dat kan geld, een zitbank of een zandbank betekenen — de betekenis hangt af van de context. Je kunt het je voorstellen als een enorme meerdimensionale ruimte waarin "bank" dicht bij "geld" én dicht bij "comfort" ligt, afhankelijk van hoe het gebruikt wordt.

Een **vector-database** maakt van een document, foto of ander object een *vector* — een pijl die ergens naartoe wijst in die ruimte. Dat noemen we een **embedding**: een soort semantische vingerafdruk. Zoek je dan naar "speelgoed voor een avontuurlijk kind", dan duwt je vraag de zoekactie richting de plek waar bijvoorbeeld een skelter is opgeslagen. Een compleet andere manier van zoeken dan exact-op-tekst, waar AI heel prettig mee werkt.

Om dit te laten werken moet je al je documenten **indexeren** (er embeddings van maken). Dat kan een samenspel zijn van AI (die zelf betekenis toekent) en goede **metadata** — data die iets zegt over de data. Vandaar de les: als je met AI start, is de kwaliteit én het labelen van je data cruciaal.

## Wanneer wel, en wanneer niet: vector-database of RAG

Belangrijke nuance: meestal heb je géén vector-database nodig. Vroeger waren **context windows** klein, en dan was het fijn om alleen de relevante stukjes uit een vector-database op te halen. Tegenwoordig zijn context windows zo groot dat je documenten vaak gewoon mee kunt geven.

Vuistregel: **past het in de context, dan kun je het simpelweg in je repository zetten** (bijvoorbeeld als markdown-bestanden). Pas als de hoeveelheid data te groot wordt om in het context window te passen — en je écht gaat schalen naar honderden gebruikers — wordt een vector-database of RAG interessant. Laat je hierin door AI adviseren en implementeer niet meer complexiteit dan nodig.

## Tokens, context windows en RAG

Om dit te begrijpen: een AI-model hakt tekst in **tokens** (stukjes woord). Bij het genereren voorspelt het model steeds het meest waarschijnlijke volgende token — het rekent een kansverdeling uit en kiest daaruit. Daarom is een LLM niet deterministisch: je krijgt niet elke keer exact hetzelfde antwoord.

Elk model heeft een maximaal **context window** (vroeger ~100.000 tokens, tegenwoordig tot een miljoen). Loopt dat window vol, dan gaat de kwaliteit omlaag: het model gooit oudere tokens weg, "vergeet" je instructies en gaat rare dingen doen. In corporate ChatGPT-omgevingen wordt dit soms hard begrensd (bijvoorbeeld 25.000 tokens per gebruiker) om kosten te beheersen.

**RAG** staat voor *Retrieval Augmented Generation*. Een model is getraind tot een bepaalde datum (voor de modellen die we gebruiken: rond januari 2026) en weet niks van wat daarna gebeurde, en ook niks van jouw interne, gevoelige bedrijfsdata. Met RAG haal je die ontbrekende context erbij — uit een database, van internet, of gewoon uit een paar markdown-bestanden — en verrijk je daarmee het antwoord. RAG is dus vooral een *methodiek* (data ophalen om context toe te voegen), niet per se een specifiek soort database. Zelfs een webzoekopdracht valt eronder.

Verwant tipje: een foto of scan omzetten naar tekst (**OCR**, Optical Character Recognition) en die tekst opslaan is vaak veel goedkoper dan telkens het hele plaatje te laten interpreteren — het kost minder tokens.

## Lokaal versus de cloud: van localhost naar Backend-as-a-Service

Nadat we een database aan het gastenboek koppelden, draaide die eerst **lokaal** — op `localhost`, je eigen computer. Even over hoe het internet werkt: elke computer heeft een adres (een **IP-adres**), en een domein (zoals google.nl) wijst naar zo'n IP-adres. `localhost` verwijst naar je eigen machine.

Een lokale database is een probleem zodra anderen erbij moeten: valt je laptop uit, dan is je database weg. Je wilt hem dus in de cloud, waar hij altijd beschikbaar is. Je eigen database-server huren en beheren (updates, back-ups, uptime, poorten) is echter een vak apart — en als het misgaat, gaat het goed mis (geen back-up = alles kwijt).

Daarom bestaat **Backend-as-a-Service (BaaS)**: net als Software-as-a-Service nemen deze bedrijven je hele back-end-infrastructuur uit handen. Er hangt een prijskaartje aan, maar dat is het meestal waard. Wij werkten met **Supabase**, dat een gratis tier heeft.

## Supabase in de praktijk

Supabase is een open-source alternatief voor Firebase, gebouwd bovenop **Postgres** (de powerhouse). Zij hebben er een schil omheen gebouwd die de deployment, het hosten en de beveiliging regelt. Wat we lieten zien:

- Je maakt een account (handig: authenticeren met je GitHub-account, dan is je repository meteen gekoppeld). Supabase-accounts staan los van je Claude-account.
- Via de **table editor** zie je alle rijen in je database — je kunt data zelfs direct in de tabel toevoegen of wijzigen en dat verschijnt daarna in de app. Zo werd concreet dat de data echt in de cloud beheerd wordt.
- Met de Supabase-**MCP** kan je AI de database (en zelfs logins) grotendeels zelf inrichten. De MCP is handig, maar niet strikt nodig — het kan ook zonder, via een prompt met instructies.

We merkten in de zaal dat gedeelde/organisatie-accounts soms limieten hebben (aantal projecten, rechten die door bedrijfs-IT worden beheerd). Een goede reflex bij teamgebruik: regel dit centraal in plaats van overal losse accounts te koppelen. Wie al met Google Cloud of Firebase werkt, kan de database net zo goed daar als apart project onderbrengen — let dan wel op **vendor lock-in** (Firebase is een Google-product).

## MCP: de tolk tussen je AI en de buitenwereld

**MCP** staat voor *Model Context Protocol*: een gestandaardiseerde manier waarop je AI met de buitenwereld praat. Ontleed: *model* = de LLM, *context* = zoals in "context window", *protocol* = een set afspraken over hoe je communiceert. Het is door **Anthropic** bedacht en inmiddels een brede standaard — ieder bedrijf kan een MCP bouwen voor zijn eigen product.

Het verschil met een API, dat vaak verwarring geeft:

- Een **API** is de schil om een back-end waarmee systemen praten (met de standaard-acties get, post, put, delete — de CRUD-operaties — via het HTTP-protocol).
- Een **MCP** is een extra laagje dáár weer omheen, speciaal gemaakt zodat een LLM die API's makkelijk kan "consumeren". Kort gezegd: een MCP standaardiseert hoe een AI met verschillende API's omgaat. Je geeft je AI eigenlijk een gereedschapskist met read-, write- en delete-tools per applicatie.
- Een **webhook** verschilt weer: die wacht op een trigger ("er wordt aangebeld → ik onderneem actie"), terwijl een MCP een doorlopende verbinding onderhoudt.

Concreet zag je dit in Claude Desktop onder *connectors*: Gmail, Google Calendar, Google Drive en meer draaien allemaal via MCP. Een MCP heeft vaak een sleutel (authenticatie-token) nodig om ergens bij te mogen.

## Debuggen: reproduceren, isoleren, fixen

Debuggen is het proces van fouten in je applicatie oplossen. (De term komt letterlijk van insecten die vroeger in grote computerkasten kropen.) Als er iets misgaat, komt er vaak een foutcode met een lap tekst — en juist die tekst bevat meestal al de oplossing. De belangrijkste vaardigheid die relevant blijft: **lezen**. We zijn geneigd AI-output snel weg te scrollen, maar leg de fout terug bij je AI en lees mee.

De aanpak als je echt vastzit:

1. **Reproduceren** — zorg dat je de fout op commando kunt oproepen; in de voorspelbaarheid zit vaak de oplossing.
2. **Isoleren** — hak het probleem in stukken tot je één ding overhoudt dat niet klopt.
3. **Fixen** — laat je AI het oplossen, maar geef context: een screenshot, of laat een verse agent met een schoon context-venster ernaar kijken.

Fouten kunnen overal zitten: front-end, back-end, API-laag, configuratie — of in je eigen prompt (dan doet de AI precies wat je vroeg, maar was je instructie fout). Komt een bug steeds terug, dan is er waarschijnlijk op een diepere laag iets niet gefixt: vraag Claude om een grondige revisie in plaats van pleisters te plakken, en gebruik daarvoor een slimmer model zoals Opus.

Handig hulpmiddel: laat je AI meekijken in je browser. De **Chrome DevTools MCP** geeft Claude toegang tot je front-end, zodat hij netwerkverkeer en console-errors direct kan aflezen — geen kopiëren-plakken meer. Let op: dit is iets anders dan de gewone "Claude for Chrome"-browserextensie. Er zijn ook alternatieven zoals agent-browser en Playwright die de browser kunnen overnemen. Vraag desnoods aan Claude welke oplossing het beste past bij jouw systeem.

## Veilig vibecoden: de principes

Een groot blok, want juist bij AI-gegenereerde code sluipen er kwetsbaarheden in. Onderzoek onderstreept dat: Veracode vond dat AI-gegenereerde code in circa **45%** van de gevallen een bekende kwetsbaarheid introduceert, en Wiz vond dat **1 op de 5** organisaties die op vibe-coding-platforms bouwen zichzelf onbedoeld blootstelt (client-side auth, hardcoded secrets, open data-access). Veiligheid zit op meerdere lagen; deze principes downloadde je als context, zodat je Claude er een **security review** mee kan doen (er is zelfs een ingebouwd `/security-review`-commando).

- **Secrets nooit in je code.** API-keys en wachtwoorden horen in een **`.env`-bestand** (env = environment). Zet ze ook niet in een comment. Alles wat je commit blijft voor altijd in je Git-history — verwijderen betekent niet dat het weg is. Houd `.env` buiten je repository met een **`.gitignore`**. Twijfel je? Vraag Claude of er secrets in je code of history staan.
- **Vertrouw nooit wat een gebruiker invoert.** Via invoervelden kunnen kwaadwillenden code binnensmokkelen (**SQL injection**, en met AI ook **prompt injection**). Ruim invoer daarom op — dat heet **sanitizen** — voordat je het doorstuurt naar je back-end of AI. Dit is vaak harde code: filter bijvoorbeeld op tekens die niet in een normaal veld thuishoren.
- **Authenticatie ≠ autorisatie.** Authenticatie = *wie ben je* (inloggen, met wachtwoord, SSO/single-sign-on, magic link of two-factor). Autorisatie = *wat mag je*. Een veelgemaakte vibecoding-fout: zodra iemand is ingelogd, mag hij ineens alles. Regel autorisatie goed in met **RBAC** (role based access control) en **RLS** (row level security): check bij elke database-actie (elke CRUD-operatie) opnieuw of de gebruiker die rij mag zien of wijzigen.
- **HTTPS.** De S staat voor security: het versleutelt het verkeer tussen browser en server, zodat niemand kan meelezen of berichten kan aanpassen. Diensten als Vercel, Netlify, Railway en Supabase regelen dit al voor je.
- **Dependencies en supply chain.** Je bouwt op softwarepakketten die anderen delen op GitHub — heel gezond, maar als zo'n pakketje gehackt wordt en er kwaadaardige code in sluipt, is iedereen die het gebruikt besmet. Dat heet een **supply chain attack**, en het gebeurt steeds vaker. Tip: **pin je versies** (leg een vast versienummer vast) zodat je niet automatisch een net-geïnjecteerde nieuwe versie binnenhaalt, wacht met updaten tot een versie even "uitgehard" is, en laat Claude periodiek checken of er bekende kwetsbaarheden in je pakketten zitten. Hoe vaak je onderhoudt hangt af van hoe kritisch je software is — draait het en zitten er geen kwetsbaarheden in, dan hoeft updaten niet per se.
- **Bescherm je API-keys.** Zet ze in je `.env`, geef ze **scopes** (alleen toegang tot wat nodig is — need-to-know), een **houdbaarheidsdatum**, en **limieten** (op tokens of geld). Lekt er dan één sleutel, dan is de schade beperkt. Voor productie: genereer keys in je productieomgeving (Railway/Vercel/Firebase), niet lokaal.
- **Gebruik wat al bestaat.** Bouw gevaarlijke basics niet zelf. Betalingen? Gebruik Stripe of Mollie. Login? Gebruik een auth-provider (Google, Firebase, Supabase). Die partijen hebben al enorm veel in veiligheid geïnvesteerd.

Ter illustratie noemden we bekende incidenten: een vibecoded dienst waar door verkeerd ingestelde rechten tienduizenden e-mails lekten, een grote datadiefstal die eigenlijk via te ruim opengezette scopes in een CRM-systeem liep, en historische supply-chain-drama's waarbij één klein, wereldwijd gebruikt pakketje enorme gevolgen had. De les is steeds dezelfde: verklein de rechten en scopes tot wat echt nodig is.

## De vibecoding-mindset

Los van de techniek, een paar houdingsregels die de dag samenvatten:

- **Deel het doel, niet de taak.** Bepaal wat je wilt bouwen en wat het moet doen — laat het "hoe" aan de AI (aansluitend op het strategiedocument van dag 1).
- **Vertrouw niks by default.** Kijk goed na wat de AI genereert, en wees ook kritisch op je eigen instructies.
- **Eén feature per sessie.** In plaats van één groot plan met tientallen agents tegelijk: bak het per feature op (een login, een Excel-download). Dat voorkomt wildgroei en houdt je stuurbaar. Software bouwen is iteratief: bouwen, testen, controleren, dan door.
- **Geef het terug aan het model.** Krijg je een wedervraag ("zal ik dit voor je doen?"), zeg dan gewoon: doe het zelf. En weet je iets niet? Vraag het aan AI en laat het stapsgewijs uitleggen — je hebt een soort senior developer voor je zitten.
- **KISS — Keep It Simple.** Een deelnemer bouwde een hele kennislaag onder zijn app, om te ontdekken dat het model op basis van zijn training bijna dezelfde output gaf. Alles wat niet nodig is, haal je weg.

## Handige tips en tools

- **`/security-review`** — een ingebouwd Claude Code-commando dat je project op beveiliging nakijkt. Meerdere deelnemers vonden hiermee echte risico's (bijvoorbeeld gevaarlijke hyperlinks in reviews die via een API binnenkwamen).
- **CLAUDE.md met security-context** — de security-principes van vandaag komen als bestand in de companion app; zet dat in je repositories, dan houdt Claude er automatisch rekening mee.
- **Limieten managen met `/loop` en sessie-herstel** — er komen twee trucjes in de companion app voor als je tokenlimiet (bijna) op is. `/loop` is een ingebouwd Claude Code-commando dat een prompt op een interval herhaalt (bijvoorbeeld `/loop 5m ...`) en zo doorwerkt zodra er weer budget is; een eerdere sessie hervat je met `claude --continue` of `claude --resume`. Zie de Q&A voor de precieze werkwijze.
- **Blur gevoelige screenshots** — plak je een screenshot in Claude, maak dan ID's, tokens en andere gevoelige gegevens onleesbaar. Claude heeft die meestal helemaal niet nodig.
- **Whisper Flow** — spraak-naar-tekst om tegen je documenten en prompts te praten (kwam ook op dag 1 langs).
- **GEO in plaats van SEO** — waar je vroeger je site optimaliseerde voor zoekmachines (search engine optimization), draait het nu ook om *generative engine optimization*: je data zó op internet zetten dat AI het makkelijk vindt (denk aan kleine, leesbare bestanden en schema's als routekaart voor AI).

## Waar we morgen op verder gaan

Dag 3 is de laatste dag en draait om **live gaan**. In de ochtend lichten we deployment toe en zetten we de gastenboek-app live; daarna kun je aan de slag met je eigen omgeving (voor wie dat heeft: GitHub Enterprise, Google Cloud). We kijken naar hosting-opties zoals Netlify en GitHub Pages. Daarna laat je je app aan iemand anders zien in een korte **UX-test** — die feedback gebruik je om je app te verbeteren — en we sluiten af met een kleine demo-/pitchronde over wat je hebt gebouwd.

## Terugblik: wat de groep meenam

Uit de check-out aan het eind van de dag:

- De theorie achter databases en security werd gewaardeerd: "fijn dat je weet hoe het ongeveer werkt, in plaats van het blind aan AI over te laten." Juist dat begrip helpt om veelvoorkomende fouten er vooraf uit te filteren.
- Security bleek een eye-opener — iets waar je zonder deze dag "gewoon huppakee doorheen gaat en live zet". De ingebouwde security review leverde meteen concrete risico's op in eigen projecten.
- Een terugkerend inzicht: **geef dingen terug aan het model** ("doe het zelf"), blijf lezen, en pak door de rust van deze drie dagen echt de tijd om na te denken — iets wat tussen de e-mails en belletjes door op kantoor niet lukt.
- Meerdere teams vonden een manier om hun tools **intern en in één omgeving** te houden (eigen Google Cloud), in plaats van overal losse accounts.
- Een deelnemer kreeg zijn app zelfs zelfstandig live op Google Cloud, puur door stap voor stap met Claude door de interface te lopen.
- En de blijvende drive: veel kleine projecten gaan maken, alles direct toepassen, en het actueel houden door ermee te blijven werken.

## Vragen & antwoorden

**V: Wat is data persistency en waarom heb ik een database nodig?**

A: Een front-end (zoals een HTML-pagina) onthoudt niks van zichzelf: ververs je de pagina, dan is alle ingevoerde data weg. Data persistency is het blijvend opslaan en beheren van data. Een database doet dat — hij bewaart gebruikers, berichten, producten enzovoort, los van de front-end. Zonder persistente opslag kun je geen serieuze webapplicatie bouwen.

**V: Wat is het verschil tussen een back-end en een database?**

A: Een back-end is de hele achterkant van je app: daar zit de businesslogica, routing, API-keys en meestal ook een database. De database is daarbinnen het specifieke stuk software dat data opslaat, beheert en beveiligt. Het beheerstuk eromheen heet een database management system. Kortom: elke database zit in een back-end, maar een back-end is meer dan alleen de database.

**V: Welke soorten databases zijn er?**

A: De hoofdmoot is relationeel (SQL): data in tabellen met kolommen en rijen, aan elkaar gekoppeld via ID's — motoren zoals SQLite, PocketBase en de allrounder Postgres. Daarnaast: documentdatabases (niet-tabulaire data zoals Word/PDF/foto's, bv. MongoDB), key-value stores (sleutel+waarde, supersnel, bv. Redis, vaak voor caching), graph databases (netwerken/connecties, bv. sociale netwerken), time series (veel meetpunten over tijd, bv. koersgrafieken) en vector databases (voor AI/semantisch zoeken). Je hoeft ze niet uit je hoofd te kennen; laat je door AI adviseren welke past.

**V: Wat is SQL?**

A: SQL is de programmeertaal om relationele databases te bevragen en te bewerken. Je hoeft die zelf niet te schrijven — Claude doet dat onder de motorkap voor je. Fijn om te weten dat de term bestaat, want je komt hem vaak tegen.

**V: Wat is een vector database en een embedding?**

A: Een AI kent semantische (betekenis-)waarde toe aan woorden en objecten. Een vector database maakt van een document, foto of tekst een vector — een punt/pijl in een grote betekenis-ruimte. Dat noemen we een embedding: een semantische vingerafdruk. Zoek je dan op betekenis ('speelgoed voor een avontuurlijk kind'), dan vindt hij verwante items (bijvoorbeeld een skelter) zonder alle documenten letterlijk door te lezen. Daarvoor moet je je data eerst indexeren.

**V: Wanneer heb ik een vector database of RAG nodig — en wanneer niet?**

A: Meestal niet. Vroeger waren context windows klein, dus haalde je alleen relevante stukjes uit een vector database. Nu zijn context windows zo groot dat je documenten vaak gewoon kunt meegeven. Vuistregel: past het in de context, zet het dan simpelweg als (markdown-)bestanden in je repository. Pas als je data te groot wordt voor het context window én je echt gaat schalen (honderden gebruikers), wordt een vector database of RAG interessant.

**V: Gebeurt het indexeren van foto's door een AI, of moet ik zelf de beschrijvingen aanleveren?**

A: Het is een samenspel. Een AI kan zelf semantische waarde aan een foto toekennen (zoals hij nu ook beelden analyseert), maar je kunt dat sterk verbeteren met goede metadata — data die iets zegt over de data, bijvoorbeeld beschrijvende labels bij foto's. Daarom is datakwaliteit én labeling cruciaal als je met AI start.

**V: Wat zijn tokens en een context window?**

A: Een model hakt tekst in tokens (stukjes woord) en voorspelt steeds het meest waarschijnlijke volgende token — daarom is een LLM niet deterministisch. Het context window is de maximale hoeveelheid tokens die een model tegelijk aankan (vroeger ~100.000, nu tot een miljoen). Loopt het window vol, dan gooit het model oudere tokens weg, vergeet het je instructies en daalt de kwaliteit. Vandaar: werk in kleine sessies en sla tussentijds op in bestanden.

**V: Wat is RAG (Retrieval Augmented Generation)?**

A: Een model is getraind tot een bepaalde datum en kent niks van wat daarna gebeurde, en ook niks van jouw interne/gevoelige data. RAG is de methodiek om die ontbrekende context erbij te halen — uit een database, van internet, of uit een paar markdown-bestanden — en daarmee het antwoord te verrijken. RAG is dus vooral een aanpak, niet per se een specifiek soort database. Zelfs een webzoekopdracht valt eronder.

**V: Tot welke datum zijn de modellen getraind?**

A: Elk model heeft een eigen trainings-afkapdatum en dat verschilt per model (Sonnet vs. Opus vs. Fable). Voor de modellen die we in de training gebruiken ligt dat rond januari 2026. Je kunt het model er zelf naar vragen. Alles wat daarna is gebeurd kent het model alleen als het via web-search of RAG externe data mag ophalen.

**V: Wat is het verschil tussen een API en een MCP?**

A: Een API is de schil om een back-end waarmee systemen praten (met de standaardacties get/post/put/delete via HTTP). Een MCP (Model Context Protocol) is een extra laagje daar weer omheen, speciaal gemaakt zodat een LLM die API's makkelijk kan gebruiken — het standaardiseert hoe een AI met verschillende API's omgaat. Heel plat: een MCP is 'een API voor je AI'. MCP is door Anthropic bedacht en inmiddels een brede standaard.

**V: Wat is het verschil tussen een MCP en een webhook?**

A: Een webhook wacht op een trigger: 'er wordt aangebeld → ik onderneem actie' (een gebeurtenis stuurt een seintje). Een MCP onderhoudt een doorlopende verbinding met de tool en wacht niet op een trigger; je AI kan er op elk moment gereedschap uit gebruiken (lezen, schrijven, verwijderen). Ze lossen dus verschillende dingen op.

**V: Wat is Backend-as-a-Service (BaaS) en wat is Supabase?**

A: Je eigen database-server beheren (updates, back-ups, uptime, poorten) is een vak apart en foutgevoelig. Bij Backend-as-a-Service neemt een bedrijf die hele back-end-infrastructuur uit handen — net zoals Software-as-a-Service. Supabase is zo'n BaaS: een open-source alternatief voor Firebase, gebouwd op Postgres, met deployment, hosting en beveiliging inbegrepen en een gratis tier. Via de Supabase-MCP kan je AI de database grotendeels zelf inrichten.

**V: Wat betekent localhost, en waarom wil ik mijn database in de cloud?**

A: localhost verwijst naar je eigen computer. Een lokaal draaiende database is alleen bereikbaar op jouw machine — valt je laptop uit, dan is de database weg, en anderen kunnen er niet bij. Elk apparaat op internet heeft een IP-adres, en een domein (zoals google.nl) wijst daarnaar. Voor stabiliteit en gedeeld gebruik zet je je database daarom in de cloud, waar hij altijd beschikbaar is.

**V: Kan Postgres ook als vector database dienen?**

A: Ja. Postgres is zo'n allrounder dat hij naast SQL ook documenten kan opslaan, caching heeft en documenten kan embedden. Je kunt hem dus ook als vector database inzetten. Dat is meteen waarom Postgres (en Supabase, dat erop gebouwd is) zo populair is.

**V: Firebase of Supabase — en wat is vendor lock-in?**

A: Beide zijn prima BaaS-opties. Supabase is open source en gebouwd op Postgres; Firebase is een Google-product en integreert makkelijk als je al in Google Cloud werkt. Let bij Firebase op vendor lock-in: je zit sterker vast aan één leverancier/technologie. Als je organisatie al Google Cloud gebruikt, kan het logisch zijn de databases daar als aparte projecten onder te brengen; wil je iemand juist laten leren en experimenteren, dan is Supabase heel toegankelijk.

**V: Hoe kan ik een gevoelige Excel samenvatten zonder de data in de cloud/AI te gooien?**

A: Een paar opties: (1) laat AI eerst een nieuwe, overzichtelijke Excel-structuur/template maken en vul die pas daarna met de gevoelige data. (2) Gebruik dummy-data om Claude een script te laten schrijven dat de samenvatting genereert, geef mee dat het om gevoelige informatie gaat, en draai het script daarna lokaal op de echte data. Zo verwerkt de AI de structuur, maar niet de gevoelige inhoud zelf.

**V: Hoe pak ik debuggen aan als ik echt vastzit?**

A: Volgorde: (1) Reproduceren — zorg dat je de fout op commando kunt oproepen; in de voorspelbaarheid zit vaak de oplossing. (2) Isoleren — hak het probleem in stukken tot je één ding overhoudt dat niet klopt. (3) Fixen — laat je AI het oplossen, maar geef context (een screenshot, of laat een verse agent met schoon context-venster meekijken). En belangrijk: lees de foutcode die de AI teruggeeft — daarin staat vaak al wat je moet doen.

**V: Waarom blijft dezelfde bug steeds terugkomen, en wat doe ik eraan?**

A: Als een bug telkens terugkeert (en de AI blijft 'pleisters plakken'), zit er waarschijnlijk op een diepere laag iets fundamenteel niet goed. Vraag Claude expliciet om een grondige revisie: 'deze bug komt vaker terug, doe een hele revisie en onderzoek de dieperliggende oorzaak.' Gebruik daarvoor een slimmer model (bijvoorbeeld Opus), dat onderweg beter alternatieve oplossingen vindt.

**V: Wat is de Chrome DevTools MCP en hoe verschilt die van de Claude for Chrome-extensie?**

A: Twee verschillende dingen. De Chrome DevTools MCP is een open-source MCP-server (gemaakt door het Chrome DevTools-team) die je AI toegang geeft tot een live browser om te debuggen: netwerkverkeer, console-errors, performance en screenshots — bedoeld voor developers. Claude for Chrome is een browserextensie van Anthropic waarmee Claude zélf door de browser navigeert, klikt en formulieren invult namens jou. Let op: de Chrome DevTools MCP werkt officieel alleen op Google Chrome (en 'Chrome for Testing'); andere Chromium-browsers zoals Edge/Brave worden niet gegarandeerd. Alternatieven om je AI in de browser te laten meekijken zijn agent-browser en Playwright. (Aanvulling na afloop, geverifieerd.)

**V: Waar zet ik API-keys en secrets veilig neer?**

A: Nooit in je code, en ook niet in een comment. Secrets horen in een .env-bestand (env = environment) en dat houd je met .gitignore buiten je repository. Alles wat je commit blijft namelijk voor altijd in je Git-history — verwijderen betekent niet dat het weg is. Twijfel je of er secrets in je code of history staan? Vraag Claude om het te checken.

**V: Waarom mag ik nooit vertrouwen wat een gebruiker invoert (SQL injection, prompt injection)?**

A: Via invoervelden kunnen kwaadwillenden code binnensmokkelen. Bij SQL injection zet iemand via bijvoorbeeld een naam- of e-mailveld stiekem SQL-code in om data te stelen of te wissen. Met AI komt daar prompt injection bij: via een invoerveld (bv. een chat) probeert iemand je AI ongewenste acties te laten uitvoeren. Oplossing: ruim invoer eerst op — dat heet sanitizen — voordat je het doorstuurt naar je back-end of AI. Dat is vaak harde code, bijvoorbeeld filteren op tekens die niet in een normaal veld thuishoren.

**V: Wat is het verschil tussen authenticatie en autorisatie (en RBAC en RLS)?**

A: Authenticatie = wie ben je (inloggen: wachtwoord, SSO/single sign-on, magic link, two-factor). Autorisatie = wat mag je. Een veelgemaakte vibecoding-fout is dat iemand die ingelogd is meteen alles mag. Regel autorisatie goed in met RBAC (role based access control: rechten op basis van rol) en RLS (row level security: check bij elke database-actie/CRUD-operatie opnieuw of deze gebruiker deze specifieke rij mag zien of wijzigen).

**V: Wat is HTTPS en waarom is het belangrijk?**

A: HTTP is het protocol waarmee systemen op internet communiceren; de S in HTTPS staat voor security. Het versleutelt het verkeer tussen browser en server, zodat niemand kan meelezen of berichten ongemerkt kan aanpassen. Zonder HTTPS zouden anderen op hetzelfde (onbeveiligde) netwerk kunnen meekijken. Diensten als Vercel, Netlify, Railway en Supabase regelen HTTPS al voor je.

**V: Wat is een supply chain attack en hoe bescherm ik me ermee (dependencies pinnen)?**

A: Je bouwt op softwarepakketten (dependencies) die anderen delen op GitHub. Wordt zo'n pakketje gehackt en er sluipt kwaadaardige code in, dan is iedereen die het gebruikt besmet — dat heet een supply chain attack. Bescherming: pin je versies (leg een vast versienummer vast) zodat je niet automatisch een net-geïnjecteerde nieuwe versie binnenhaalt; wacht met updaten tot een versie even 'uitgehard' is (supply-chain-aanvallen worden vaak in de eerste uren/dagen ontdekt); en laat Claude periodiek checken of er bekende kwetsbaarheden in je pakketten zitten.

**V: Als ik versies pin, mis ik dan geen belangrijke security-updates?**

A: Dat is de balans. Pinnen beschermt tegen net-geinjecteerde kwaadaardige versies, maar updates bevatten ook fixes voor kwetsbaarheden. De aanpak: pin je versies, maar laat Claude regelmatig checken of er bekende kwetsbaarheden in je (gepinde) pakketten zitten, en update dan gericht naar een versie zonder die kwetsbaarheden. Hoe streng je dit doet hangt af van hoe kritisch je software is — draait het en zitten er geen kwetsbaarheden in, dan hoef je niet per se te updaten.

**V: Hoe beveilig ik mijn API-keys verder (scoping, limieten, verloop)?**

A: Geef een key alleen de rechten en het bereik dat hij nodig heeft (scoping, need-to-know) — bijvoorbeeld toegang tot één repository, niet tot alles. Geef keys een houdbaarheidsdatum, zodat ze automatisch verlopen en oude keys niet misbruikt kunnen worden. En zet limieten op tokens of geld. Lekt er dan één sleutel, dan is de schade beperkt. Voor productie: genereer keys in je productieomgeving (Railway/Vercel/Firebase), niet lokaal.

**V: Hoe vaak moet ik een vibecoded app onderhouden/updaten?**

A: Dat hangt af van hoe kritisch de software is. Voor de meeste vibecoded projectjes geldt: als het draait en er zitten geen bekende kwetsbaarheden in, hoef je niet per se te updaten. Laat je desnoods door Claude adviseren. Besef wel: de laatste 20% (robuust, veilig en onderhoudbaar maken) kost 80% van de moeite — op dat punt ben je feitelijk een softwareontwikkelpartij geworden, en dat is vaak het moment om het aan een IT-afdeling over te dragen.

**V: Hoe kan ik automatisch doorwerken als mijn tokenlimiet (bijna) op is?**

A: Gebruik het ingebouwde Claude Code-commando /loop: dat herhaalt een prompt op een interval (bijvoorbeeld '/loop 5m ga verder'), zodat het werk vanzelf oppakt zodra er weer budget beschikbaar is na een reset. Een eerdere sessie hervat je met 'claude --continue' (meest recente sessie) of 'claude --resume' (kies een sessie). Er is geen aparte 'wacht tot de 5-uurslimiet reset'-knop; /loop of een geplande taak pollt gewoon tot het budget er weer is. Voor werk dat écht los van je machine moet doorlopen bestaan Routines (cloud), Desktop scheduled tasks of GitHub Actions. (Aanvulling na afloop, geverifieerd.)

**V: Wat was die wereldwijde uitval 'een jaar geleden' door een klein bestandje — was dat een hack?**

A: Nee, dat was geen hack maar een foutieve software-update: de CrowdStrike-uitval van 19 juli 2024. Een defecte configuratie-update voor CrowdStrikes beveiligingssoftware crashte wereldwijd zo'n 8,5 miljoen Windows-systemen (luchtvaart, banken, ziekenhuizen), vaak omschreven als de grootste IT-uitval ooit. 'Eén bestandje' klopt qua schaal, maar het was een kwaliteitsfout in een reguliere update, geen aanval. (Aanvulling na afloop, geverifieerd.)

**V: En dat verhaal van een developer die zijn pakketje verwijderde waardoor alles omviel?**

A: Dat is het left-pad-incident (npm, 2016). Een ontwikkelaar verwijderde na een naamconflict al zijn npm-pakketten, waaronder left-pad — een minipakket van 11 regels dat tekst opvulde tot een bepaalde lengte. Duizenden projecten (waaronder Babel en React) hingen er transitief van af en konden niet meer builden tot npm het handmatig terugzette. Sindsdien kun je een pakket waar anderen van afhangen niet meer zomaar verwijderen. Het illustreert hoe kwetsbaar de keten van kleine, gestapelde bouwblokjes is. (Aanvulling na afloop, geverifieerd.)

**V: Klopt het dat de Odido-datadiefstal eigenlijk via Salesforce liep?**

A: In de kern ja, maar preciezer: in 2025 liep er een campagne van datadiefstal via Salesforce, uitgevoerd door dreigingsactor UNC6040. De toegang kwam niet door 'standaard open instellingen', maar door vishing (telefonische social engineering): aanvallers deden zich voor als IT-support en lieten medewerkers een kwaadaardige, hernoemde versie van Salesforce's Data Loader via OAuth autoriseren. Daarna volgde afpersing onder de naam ShinyHunters. Odido (NL) wordt publiek genoemd als slachtoffer (circa 6,5 miljoen klantaccounts), net als o.a. Wynn Resorts en Grubhub. Les blijft: verklein scopes en rechten, en train mensen tegen social engineering. (Aanvulling na afloop, geverifieerd.)

**V: Hoeveel AI-/vibe-coded apps hebben eigenlijk beveiligingsproblemen?**

A: Twee onderzoeken, van twee bedrijven: Veracode (2025 GenAI Code Security Report) vond dat AI-gegenereerde code in circa 45% van de gevallen een bekende kwetsbaarheid introduceert — bijna 3x vaker dan mensgeschreven code. Wiz Research vond dat 1 op de 5 (20%) organisaties die op vibe-coding-platforms bouwen zichzelf onbedoeld blootstelt (client-side auth, hardcoded secrets, open data-access). Dus 45% = Veracode, 20% = Wiz. (Aanvulling na afloop, geverifieerd.)

**V: Hoe lang houden we toegang tot de companion app?**

A: Daar staat formeel nog niks vast, maar minimaal een maand is toegezegd en wat de trainer betreft blijft de app gewoon staan. Handig: de slides én de recap/samenvatting per dag komen erin, dus als je die downloadt heb je de volledige context van de training als naslag.

**V: Wat is OCR en wanneer gebruik ik het?**

A: OCR (Optical Character Recognition) zet tekst op een foto of scan om naar echte tekst. Dat is vaak veel goedkoper dan telkens het hele plaatje door de AI te laten interpreteren, omdat tekst veel minder tokens kost. Wil je een bestand als download aanbieden, houd het dan in het originele formaat; heb je de inhoud als context voor je AI nodig, zet het dan via OCR om naar bijvoorbeeld een markdown-bestand.

**V: Wat is GEO (en hoe verhoudt het zich tot SEO)?**

A: Waar SEO (search engine optimization) je site optimaliseert om door zoekmachines gevonden te worden, draait GEO (generative engine optimization) erom dat AI-systemen je data makkelijk vinden en gebruiken. Veel klassieke principes blijven gelden (kwalitatief sterke content), maar aanvullend helpt het om kleine, goed leesbare bestanden en schema's aan te bieden — een soort routekaart waarmee AI je website kan 'consumeren' zonder alles te hoeven doorlopen.

**V: Wat betekent CRUD?**

A: CRUD vat de vier basisacties van een database samen: Create (iets nieuws toevoegen), Read (data ophalen), Update (data wijzigen) en Delete (data verwijderen). Vrijwel alles wat een database doet is terug te brengen tot deze vier. Bij veilige apps wil je bij elke CRUD-actie opnieuw checken of de gebruiker daartoe geautoriseerd is (row level security).

## Bronnen

- [Supabase](https://supabase.com) — De cloud-database (Postgres) + auth van vandaag; gratis tier voor je gastenboek.
- [PostgreSQL](https://www.postgresql.org) — De relationele database onder Supabase; de standaard voor gestructureerde data.
- [MongoDB](https://www.mongodb.com) — Document-database: alternatief model voor minder gestructureerde data.
- [Redis](https://redis.io) — Supersnelle in-memory store voor caching en tijdelijke data.
- [Model Context Protocol (MCP)](https://modelcontextprotocol.io) — De open standaard achter de MCP-koppelingen (Supabase, Chrome DevTools) van vandaag.
- [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp) — Officiele MCP-server van het Chrome-team: geef je AI ogen op console en netwerkverkeer (debug-superkracht, opdracht 5).
- [Claude for Chrome](https://claude.com/claude-for-chrome) — Anthropic-browserextensie: Claude kijkt en klikt mee in je browser.
- [Vercel](https://vercel.com) — Deploy-platform voor frontends; van lokaal naar live in een paar minuten.
- [Netlify](https://www.netlify.com) — Deploy-platform met gratis tier; hiermee zet je morgen je app live.
- [Railway](https://railway.com) — Hosting voor full-stack apps en databases (draait ook deze workshop-hub).
- [Stripe](https://stripe.com) — Betalingen in je app: de internationale standaard.
- [Mollie](https://www.mollie.com) — Nederlandse betaalprovider (iDEAL) als alternatief voor Stripe.
- [Wispr Flow](https://ref.wisprflow.ai/two-feet-up) — Voice-to-text-AI: dicteer je prompts, zo'n 4x sneller dan typen.
- [/security-review (Claude Code)](https://github.com/anthropics/claude-code-security-review) — Achtergrond en broncode van het ingebouwde /security-review-commando (opdracht 4).
- [Slash-commando's incl. /loop (Claude Code docs)](https://code.claude.com/docs/en/slash-commands) — Officiele documentatie van de Claude Code-commando's, waaronder /loop (credit-tricks, dag 1).
