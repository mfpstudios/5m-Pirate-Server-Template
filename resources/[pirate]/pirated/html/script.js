window.addEventListener('message', function(event) {
    const data = event.data;
    
    if (data.action === "showNotification") {
        createNotification(data.message);
    }
    else if (data.action === "updateHud") {
        document.getElementById('hud').classList.remove('hidden');
        if (data.lastname) {
            document.getElementById('hud-lastname').innerText = data.lastname;
        }
        document.getElementById('hud-gold').innerText = data.gold;
    }
    else if (data.action === "updatePlayerCount") {
        document.getElementById('hud-players').innerText = data.count;
    }
    else if (data.action === "openInventory") {
        document.getElementById('inventory-container').classList.remove('hidden');
        renderInventory(data.inventory);
    }
    else if (data.action === "updateInventory") {
        renderInventory(data.inventory);
    }
});

// Close Inventory Event
document.getElementById('close-btn').addEventListener('click', function() {
    closeInventory();
});

// Close via ESC
window.addEventListener('keydown', function(e) {
    if (e.key === "Escape" || e.key === "i" || e.key === "I") {
        if (!document.getElementById('inventory-container').classList.contains('hidden')) {
            closeInventory();
        }
    }
});

function closeInventory() {
    document.getElementById('inventory-container').classList.add('hidden');
    fetch(`https://${GetParentResourceName()}/closeInventory`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({})
    });
}

function renderInventory(inventory) {
    const list = document.getElementById('inventory-list');
    list.innerHTML = '';
    
    if (!inventory || inventory.length === 0) {
        list.innerHTML = '<p style="color:#aaa; text-align:center; grid-column: 1 / -1;">Deine Truhe ist leer...</p>';
        return;
    }
    
    inventory.forEach(item => {
        let div = document.createElement('div');
        div.className = 'inv-item';
        div.innerHTML = `
            <div class="item-label">${item.label}</div>
            <div class="item-amount">x${item.amount}</div>
        `;
        div.onclick = function() {
            // Use Item
            fetch(`https://${GetParentResourceName()}/useItem`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ item: item.name })
            });
        };
        list.appendChild(div);
    });
}

function createNotification(message) {
    const container = document.getElementById('notification-container');
    
    // Create note element
    const note = document.createElement('div');
    note.classList.add('pirate-note');
    
    // Parse colors (basic FiveM color code support like ~r~, ~g~, ~y~)
    let formattedMsg = message
        .replace(/~r~/g, '<span style="color: #8b0000;">')
        .replace(/~g~/g, '<span style="color: #2e7d32;">')
        .replace(/~y~/g, '<span style="color: #b8860b;">')
        .replace(/~w~/g, '<span style="color: #3e2723;">')
        .replace(/~b~/g, '<span style="color: #1565c0;">');
        
    // Close all spans roughly
    let spanCount = (formattedMsg.match(/<span/g) || []).length;
    for(let i=0; i<spanCount; i++) {
        formattedMsg += "</span>";
    }

    note.innerHTML = formattedMsg;
    
    // Append to container
    container.appendChild(note);
    
    // Remove after 5 seconds
    setTimeout(() => {
        note.style.animation = 'slideOut 0.5s ease forwards';
        setTimeout(() => {
            note.remove();
        }, 500); // Wait for animation to finish
    }, 5000);
}
