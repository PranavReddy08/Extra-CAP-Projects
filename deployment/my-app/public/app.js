// Counter functionality
let counter = 0;
const counterDisplay = document.getElementById('counter');
const incrementBtn = document.getElementById('increment-btn');
const decrementBtn = document.getElementById('decrement-btn');
const resetBtn = document.getElementById('reset-btn');

function updateCounter() {
    counterDisplay.textContent = counter;
}

incrementBtn.addEventListener('click', () => {
    counter++;
    updateCounter();
});

decrementBtn.addEventListener('click', () => {
    counter--;
    updateCounter();
});

resetBtn.addEventListener('click', () => {
    counter = 0;
    updateCounter();
});

// Fetch application info
async function fetchAppInfo() {
    const appInfoDiv = document.getElementById('app-info');
    try {
        const response = await fetch('/api/info');
        const data = await response.json();
        
        let html = `
            <p><strong>Message:</strong> ${data.message}</p>
            <p><strong>Timestamp:</strong> ${data.timestamp}</p>
            <p><strong>Environment:</strong> ${data.environment}</p>
        `;
        
        if (data.vcap_application) {
            html += `
                <p><strong>Application Name:</strong> ${data.vcap_application.application_name || 'N/A'}</p>
                <p><strong>Instance ID:</strong> ${data.vcap_application.instance_id || 'N/A'}</p>
                <p><strong>Space Name:</strong> ${data.vcap_application.space_name || 'N/A'}</p>
            `;
        }
        
        appInfoDiv.innerHTML = html;
    } catch (error) {
        appInfoDiv.innerHTML = `<p style="color: red;">Error fetching app info: ${error.message}</p>`;
    }
}

// Refresh button
document.getElementById('refresh-btn').addEventListener('click', fetchAppInfo);

// Load app info on page load
fetchAppInfo();

// Form handling
const demoForm = document.getElementById('demo-form');
const formOutput = document.getElementById('form-output');

demoForm.addEventListener('submit', (e) => {
    e.preventDefault();
    
    const username = document.getElementById('username').value;
    const message = document.getElementById('message').value;
    
    formOutput.innerHTML = `
        <h3>Form Submitted!</h3>
        <p><strong>Username:</strong> ${username}</p>
        <p><strong>Message:</strong> ${message}</p>
    `;
    formOutput.classList.add('show');
    
    demoForm.reset();
});