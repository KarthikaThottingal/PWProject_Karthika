Feature: Functional testing for Sofa.de

Scenario: New user registration successful
  Given user navigates to the Sofa.de homepage
  When user clicks on "Mein Konto"
  Then user should see the message "Du hast noch kein Kundenkonto?"
  When user clicks on "Jetzt Registrieren"
  Then user should be navigated to the "Neu registrieren" page
  When user selects a salutation (Herr/Frau/Divers)
  Then user enter values for Vorname, Nachname, E-Mail-Adresse, Passwort, Passwort wiederholen
  And user selects both radio buttons
  And user clicks on "Weiter"
  Then user should be successfully logged into the account
  When user clicks on "Mein Konto"
  Then user should see their account information
