window.addEventListener('message', function(event) {
    let data = event.data
    if(data.type == 'toggleHud') {
        let hud = document.getElementById("container")
        if(data.action == 'show') {
            hud.style.display = "block",
            console.log('show')
        }else if(data.action == 'hide') {
            hud.style.display = "none",
            console.log('hide')
        }
    }
});

window.addEventListener('message', function(event) {
    let data = event.data
    if(data.type == 'setAmmo') {
        let String = document.getElementById(data.ammoType + 'String')
        String.textContent = data.value
    }
});

window.addEventListener('message', function(event) {
    if (event.data.type === "createDivs") {
        const container = document.getElementById("container");
        container.innerHTML = ""; // Vorherige Einträge löschen

        const ammos = event.data.ammoTable
        console.debug(JSON.stringify(ammos))

        ammos.forEach((ammo) => {
            const iconContainer = document.createElement('div');
            iconContainer.classList.add('icon-container');

            // Erstellen der Box für das Bild
            const iconBox = document.createElement('div');
            iconBox.classList.add('icon-box');

            // Erstellen des Bildes
            const img = document.createElement('img');
            img.src = ammo.imgSrc;  // Setze den Bildpfad
            img.classList.add('icon'); // Füge die Klasse für das Bild hinzu

            // Füge das Bild der Box hinzu
            iconBox.appendChild(img);

            // Erstellen des Texts
            const textSpan = document.createElement('span');
            textSpan.classList.add('text');
            textSpan.id = ammo.id + 'String'; // Setze eine eindeutige ID für den Text
            textSpan.textContent = `X`;

            // Füge die Box und den Text dem Container hinzu
            iconContainer.appendChild(iconBox);
            iconContainer.appendChild(textSpan);

            // Füge das fertige Element zum Haupt-Container hinzu
            container.appendChild(iconContainer);
        });
    }
});