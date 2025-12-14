// html/script.js
let playerData = {
    claimedDays: [],
    currentDay: 0,
    isSeason: false
};

// Listen for NUI messages
window.addEventListener('message', function(event) {
    const data = event.data;
    
    if (data.type === 'openCalendar') {
        playerData = data.playerData;
        updateCalendar();
        document.body.style.display = 'block';
    } else if (data.type === 'updateCalendar') {
        playerData = data.playerData;
        updateCalendar();
    } else if (data.type === 'closeCalendar') {
        document.body.style.display = 'none';
    }
});

// Close calendar on ESC key
document.addEventListener('keyup', function(event) {
    if (event.key === 'Escape') {
        closeCalendar();
    }
});

function closeCalendar() {
    fetch(`https://${GetParentResourceName()}/closeCalendar`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({})
    });
}

function updateCalendar() {
    const calendarGrid = document.getElementById('calendarGrid');
    calendarGrid.innerHTML = '';
    
    for (let day = 1; day <= 24; day++) {
        const dayElement = createDayElement(day);
        calendarGrid.appendChild(dayElement);
    }
}

function createDayElement(day) {
    const div = document.createElement('div');
    div.className = 'calendar-day';
    div.id = `day-${day}`;
    
    const dayNumber = document.createElement('div');
    dayNumber.className = 'day-number';
    dayNumber.textContent = day;
    
    const dayReward = document.createElement('div');
    dayReward.className = 'day-reward';
    
    // Determine day state and apply appropriate styling
    if (day === playerData.currentDay && playerData.isSeason) {
        div.classList.add('day-current');
        dayReward.textContent = 'Claim Today!';
        div.addEventListener('click', () => claimReward(day));
    } else if (playerData.claimedDays.includes(day)) {
        div.classList.add('day-claimed');
        dayReward.textContent = 'Claimed';
    } else if (day < playerData.currentDay && playerData.isSeason) {
        div.classList.add('day-available');
        dayReward.textContent = 'Available';
        div.addEventListener('click', () => claimReward(day));
    } else {
        div.classList.add('day-locked');
        dayReward.textContent = 'Locked';
    }
    
    div.appendChild(dayNumber);
    div.appendChild(dayReward);
    
    return div;
}

function claimReward(day) {
    fetch(`https://${GetParentResourceName()}/claimReward`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({ day: day })
    });
}

// Initialize calendar when page loads
document.addEventListener('DOMContentLoaded', function() {
    document.body.style.display = 'none';
});
