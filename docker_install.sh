#!/bin/bash

# Das Skript beendet sich sofort, wenn ein Befehl fehlschlägt.
set -e

echo "--- Schritt 1: Docker-Repository wird eingerichtet ---"

echo ">> System wird aktualisiert und notwendige Pakete werden installiert..."
sudo apt-get update
sudo apt-get install -y ca-certificates curl

echo ">> Docker's offizieller GPG-Schlüssel wird hinzugefügt..."
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

echo ">> Das Repository wird zur apt-Konfiguration hinzugefügt..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
  
echo "--- Schritt 2: Docker Engine wird installiert ---"

echo ">> Paket-Index wird erneut aktualisiert..."
sudo apt-get update

echo ">> Docker-Pakete werden installiert..."
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "--- Schritt 3: Docker wird für den aktuellen Benutzer ohne 'sudo' konfiguriert ---"
sudo usermod -aG docker $USER

echo ""
echo "--- Installation abgeschlossen! ---"
echo "Ihr Benutzer wurde zur Gruppe 'docker' hinzugefügt."
echo "Damit Sie 'docker' ohne 'sudo' verwenden können, ist ein Neustart oder ein erneutes Anmelden erforderlich."
echo ""

read -p "Möchten Sie das System jetzt neu starten, um die Änderungen zu übernehmen? (j/N) " choice
case "$choice" in 
  j|J|y|Y )
    echo "System wird neu gestartet..."
    sudo reboot
    ;; 
  * )
    echo "Neustart übersprungen. Bitte denken Sie daran, sich neu anzumelden, um die Docker-Gruppenänderung zu aktivieren."
    ;; 
esac
