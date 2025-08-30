document.addEventListener('DOMContentLoaded', function() {
    const changePasswordBtn = document.getElementById('changePasswordBtn');
    const passwordForm = document.getElementById('passwordForm');
    const cancelBtn = document.getElementById('cancelBtn');

    if (!passwordForm || !changePasswordBtn || !cancelBtn) {
        console.error('One or more password change elements not found.');
        return;
    }
    
    // Ensure the form is hidden initially
    passwordForm.style.display = 'none';
    
    // When "Change Password" button is clicked, show the form and hide the button
    changePasswordBtn.addEventListener('click', function() {
        passwordForm.style.display = 'block';
        changePasswordBtn.style.display = 'none';
    });
    
    // When "Cancel" is clicked, hide the form and show the button again
    cancelBtn.addEventListener('click', function() {
        passwordForm.style.display = 'none';
        changePasswordBtn.style.display = 'inline-block';
    });
});