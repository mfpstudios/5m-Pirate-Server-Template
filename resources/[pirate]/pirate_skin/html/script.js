let selectedGender = 'm';

// Handle gender selection
document.querySelectorAll('.gender-btn').forEach(btn => {
    btn.addEventListener('click', function() {
        document.querySelectorAll('.gender-btn').forEach(b => b.classList.remove('active'));
        this.classList.add('active');
        selectedGender = this.getAttribute('data-gender');
    });
});

// Handle NUI messages from Lua
window.addEventListener('message', function(event) {
    if (event.data.action === "openCharCreator") {
        document.getElementById('char-creator').classList.remove('hidden');
        if (event.data.firstname) {
            document.getElementById('firstname').value = event.data.firstname;
            document.getElementById('lastname').value = event.data.lastname;
            
            // Set existing gender
            document.querySelectorAll('.gender-btn').forEach(b => b.classList.remove('active'));
            document.querySelector(`.gender-btn[data-gender="${event.data.gender}"]`).classList.add('active');
            selectedGender = event.data.gender;
        }
    }
});

// Handle submit
document.getElementById('submit-btn').addEventListener('click', function() {
    let firstname = document.getElementById('firstname').value.trim();
    let lastname = document.getElementById('lastname').value.trim();
    
    if (firstname.length < 2 || lastname.length < 2) {
        // Just return, or visual error. Alert doesn't work well in NUI always
        return;
    }
    
    // Send data back to Lua
    fetch(`https://${GetParentResourceName()}/registerCharacter`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json; charset=UTF-8' },
        body: JSON.stringify({
            firstname: firstname,
            lastname: lastname,
            gender: selectedGender
        })
    }).then(resp => resp.json()).then(resp => {
        if(resp.ok) {
            document.getElementById('char-creator').classList.add('hidden');
        }
    });
});
