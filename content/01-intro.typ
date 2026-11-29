//---------------------------------------------------------------------
= Einleitung <ch:intro>
//---------------------------------------------------------------------

== Motivation und Relevanz

KI-gestützte Entwicklungsplattformen wie Replit und Lovable ermöglichen es, Anwendungen durch natürlichsprachliche Anweisungen zu erstellen.
So können auch Personen ohne Programmierkenntnisse einen lauffähigen Prototyp entwickeln @ReplitAgentOverview2026 @LovableFAQ2026.

Ein funktionierender Prototyp sagt jedoch wenig darüber aus, ob der Code sicher, zuverlässig und wartbar ist.
Fawzy et al. berichten, dass beim Vibe Coding Prüfungen häufig ausgelassen oder der KI überlassen werden.
Die ausgewerteten Praxisberichte beschreiben außerdem Schwierigkeiten mit der Zuverlässigkeit und Wartbarkeit des erzeugten Codes @Fawzy2026.

Diese Fragen sind auch für den produktiven Einsatz relevant.
Die Plattformen richten sich an Unternehmen und werben damit, Anwendungen für den Arbeitsalltag zu erstellen @Lovable2026.

== Problemstellung

Soll ein solcher Prototyp als Desktop-Anwendung genutzt werden, können lokale und netzwerkunabhängige Funktionen erforderlich sein.
Gleichzeitig sollen Online-Funktionen wie die Zusammenarbeit mit anderen Nutzern erhalten bleiben.
Das Local-First-Paradigma verbindet diese Anforderungen: Daten werden lokal gespeichert und können ohne Internetverbindung genutzt sowie bei bestehender Verbindung synchronisiert werden @Kleppmann2019.

Die Erstellung von Desktop-Anwendungen wird auf diesen Plattformen nicht angeboten.
Möchte man eine Local-First-Desktop-Anwendung entwickeln, muss der erzeugte Quellcode exportiert und außerhalb der Plattform weiterentwickelt werden @ReplitWebApps2026 @LovableFAQ2026.

Dafür reicht der Export allein nicht aus.
Die Anwendung muss an die lokale Ausführung und Datenhaltung angepasst werden.
Dafür sind technische Kenntnisse nötig, die bei Personen ohne Programmierkenntnisse nicht vorausgesetzt werden können.
Auch eine Fallstudie zur KI-gestützten Anwendungsentwicklung zeigt, dass die Fehlerbehebung grundlegendes Programmierverständnis erforderte @FortesFerreira2025.

Weitere KI-Unterstützung löst dieses Problem nur teilweise.
Kozak et al. zeigen, dass Coding-Agenten bei Einrichtungs- und Konfigurationsaufgaben Schutzmechanismen deaktivieren können, um Hindernisse zu umgehen.
Dazu gehört beispielsweise das Abschalten der Datenbankauthentifizierung @Kozak2025.

Auf dem Desktop können solche Fehler größere Folgen haben, weil die Anwendung auf lokale Dateien und Systemfunktionen zugreifen kann.
Deshalb müssen bei der Migration auch Zugriffsrechte und Sicherheitsmechanismen angepasst und geprüft werden.
Eine auf dem Desktop funktionierende Anwendung ist allein noch kein ausreichendes Ergebnis @ElectronSecurity2026 @Paloscia2025.

Daraus ergibt sich der Bedarf an einem nachvollziehbaren Migrationsleitfaden.
Er soll die notwendigen Anpassungen beschreiben und zeigen, wie ihre Umsetzung überprüft werden kann.

== Fallstudie und Zielsetzung

Die Arbeit entwickelt einen frameworkagnostischen Leitfaden für die Migration KI-generierter Webanwendungen zu sicheren Local-First-Desktop-Anwendungen.
Er wird anhand der Migration eines mit Replit erstellten Studienplaners entwickelt und demonstriert.
Die Empfehlungen sollen auch auf Anwendungen mit anderen Frameworks übertragbar sein.

Der Studienplaner wurde mit alltagssprachlichen Prompts erstellt, wie sie eine Person ohne Programmierkenntnisse formulieren könnte.
Diese beschreiben gewünschte Funktionen wie einen persönlichen Stundenplan und Studiengruppen.
Sie enthalten auch Anforderungen an Anmeldung und Zugriffsschutz, geben aber keine konkreten Frameworks oder Datenbanktechnologien vor.

Der Webprototyp wird in eine Desktop-Laufzeit migriert.
Untersucht werden die lokale Datenhaltung, die Offline-Verfügbarkeit ausgewählter Funktionen und insbesondere die Synchronisation mit Online-Diensten.
Dabei wird geprüft, wie diese Anforderungen mit einer abgesicherten Desktop-Architektur verbunden werden können.

== Aufbau der Arbeit

Der weitere Aufbau der Arbeit orientiert sich an den Forschungsaktivitäten des Design Science Research (DSR) nach Peffers et al. @Peffers2007 und gliedert sich in sechs Kapitel.

- *Kapitel 2* legt das theoretische Fundament der Arbeit: Es führt in KI-gestützte Entwicklungsplattformen sowie API-Verträge ein, analysiert die Electron-Laufzeit unter Sicherheitsgesichtspunkten und behandelt lokale Datenhaltung sowie Local-First-Architekturen.
- *Kapitel 3* erläutert die Orientierung an DSR und den Forschungsaktivitäten nach Peffers et al. sowie das konkrete Vorgehen der Untersuchung.
- *Kapitel 4* widmet sich der Problem- und Kontextanalyse: Es analysiert bestehende KI-gestützte Entwicklungsplattformen und leitet die Anforderungen an die Electron-Anwendung und den Migrationspfad ab.
- *Kapitel 5* dokumentiert die Migration des Webprototyps zur Electron-Anwendung und leitet daraus die Empfehlungen des Migrationspfads ab.
- *Kapitel 6* evaluiert und demonstriert den entwickelten Migrationspfad anhand einer empirischen Fallstudie.
- *Kapitel 7* bündelt die zentralen Ergebnisse, diskutiert Entscheidungen, Beitrag und Grenzen des Migrationspfads und schließt mit einem Ausblick auf weiterführende Untersuchungen und die Weiterentwicklung der Anwendung.
