CREATE TABLE IF NOT EXISTS modele_uslug (
  id INTEGER PRIMARY KEY,
  model VARCHAR(20) NOT NULL,
  opis VARCHAR(200) NOT NULL,
  przyklad VARCHAR(200) NOT NULL
);
DELETE FROM modele_uslug;
INSERT INTO modele_uslug (id, model, opis, przyklad) VALUES
 (1, 'IaaS', 'Klient zarzadza systemem, runtime i aplikacja; dostawca sprzetem i wirtualizacja', 'Azure Virtual Machines, AWS EC2'),
 (2, 'PaaS', 'Dostawca zarzadza systemem i runtime; klient wdraza kod i dane', 'Azure App Service, Google App Engine'),
 (3, 'SaaS', 'Gotowa aplikacja; klient zarzadza tylko danymi i uzytkownikami', 'Microsoft 365, Google Workspace'),
 (4, 'Serverless', 'Kod uruchamiany zdarzeniami, rozliczenie za wywolania', 'Azure Functions, AWS Lambda');
