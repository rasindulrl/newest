// Stepper Registration JavaScript

let currentStep = 1;
let selectedPackage = 'free';
let otpTimer;

// Initialize the stepper
document.addEventListener('DOMContentLoaded', function() {
    initializeStepper();
    setupOTPInputs();
    setupPackageSelection();
    setupFormValidation();
    setupPasswordVisibility();
});

function initializeStepper() {
    // Set initial step
    showStep(1);
    
    // Setup nationality change handler
    const nationalitySelect = document.getElementById('nationalitySelect');
    if (nationalitySelect) {
        nationalitySelect.addEventListener('change', handleNationalityChange);
    }
    
    // Setup ID type change handlers
    const nicRadio = document.getElementById('nic');
    const passportRadio = document.getElementById('passport');
    
    if (nicRadio) nicRadio.addEventListener('change', toggleIdFields);
    if (passportRadio) passportRadio.addEventListener('change', toggleIdFields);
    
    // Initial ID field setup
    toggleIdFields();
}

function goToStep(stepNumber) {
    if (validateCurrentStep()) {
        showStep(stepNumber);
    }
}

function showStep(stepNumber) {
    // Hide all steps
    document.querySelectorAll('.step-content').forEach(step => {
        step.classList.remove('active');
    });
    
    // Show the selected step
    const targetStep = document.getElementById(`step-${stepNumber}`);
    if (targetStep) {
        targetStep.classList.add('active');
    }
    
    // Update stepper visual state
    updateStepperVisual(stepNumber);
    
    // Update current step
    currentStep = stepNumber;
    
    // Handle step-specific logic
    if (stepNumber === 2) {
        startOTPTimer();
        updateMobileDisplay();
    } else if (stepNumber === 5) {
        updateSummary();
    }
}

function updateStepperVisual(activeStep) {
    document.querySelectorAll('.stepper-step').forEach((step, index) => {
        const stepNum = index + 1;
        step.classList.remove('active', 'completed');
        
        if (stepNum < activeStep) {
            step.classList.add('completed');
        } else if (stepNum === activeStep) {
            step.classList.add('active');
        }
    });
}

function validateCurrentStep() {
    switch (currentStep) {
        case 1:
            return validateStep1();
        case 2:
            return validateStep2();
        case 3:
            return validateStep3();
        case 4:
            return validateStep4();
        case 5:
            return validateStep5();
        default:
            return true;
    }
}

function validateStep1() {
    const mobileOrEmail = document.getElementById('mobileOrEmail').value.trim();
    
    if (!mobileOrEmail) {
        showError('mobileOrEmail', 'Please enter your mobile number');
        return false;
    }
    
    // Validate mobile number format (9 digits for Sri Lankan numbers)
    if (!/^\d{9}$/.test(mobileOrEmail)) {
        showError('mobileOrEmail', 'Please enter a valid 9-digit mobile number');
        return false;
    }
    
    clearError('mobileOrEmail');
    return true;
}

function validateStep2() {
    const otpInputs = document.querySelectorAll('.otp-input');
    let otp = '';
    
    otpInputs.forEach(input => {
        otp += input.value;
    });
    
    if (otp.length !== 6) {
        alert('Please enter the complete 6-digit OTP');
        return false;
    }
    
    // In real implementation, verify OTP with backend
    return true;
}

function validateStep3() {
    // Package selection is always valid as one is pre-selected
    return true;
}

function validateStep4() {
    const firstName = document.getElementById('firstNameInput').value.trim();
    const lastName = document.getElementById('lastNameInput').value.trim();
    const password = document.getElementById('passwordInput').value;
    const passwordConfirm = document.getElementById('passwordConfirmInput').value;
    
    let isValid = true;
    
    if (!firstName) {
        showError('firstNameInput', 'First name is required');
        isValid = false;
    } else {
        clearError('firstNameInput');
    }
    
    if (!lastName) {
        showError('lastNameInput', 'Last name is required');
        isValid = false;
    } else {
        clearError('lastNameInput');
    }
    
    if (!password) {
        showError('passwordInput', 'Password is required');
        isValid = false;
    } else if (password.length < 8) {
        showError('passwordInput', 'Password must be at least 8 characters');
        isValid = false;
    } else {
        clearError('passwordInput');
    }
    
    if (password !== passwordConfirm) {
        showError('passwordConfirmInput', 'Passwords do not match');
        isValid = false;
    } else {
        clearError('passwordConfirmInput');
    }
    
    // Validate ID number
    const isNicSelected = document.getElementById('nic').checked;
    if (isNicSelected) {
        const nicNumber = document.getElementById('nicNumber').value.trim();
        if (!nicNumber) {
            showError('nicNumber', 'NIC number is required');
            isValid = false;
        } else if (!validateNIC(nicNumber)) {
            showError('nicNumber', 'Please enter a valid NIC number');
            isValid = false;
        } else {
            clearError('nicNumber');
        }
    } else {
        const passportNumber = document.getElementById('passportNumber').value.trim();
        if (!passportNumber) {
            showError('passportNumber', 'Passport number is required');
            isValid = false;
        } else {
            clearError('passportNumber');
        }
    }
    
    return isValid;
}

function validateStep5() {
    const termsCheckbox = document.getElementById('termsCheckbox');
    if (!termsCheckbox.checked) {
        alert('Please agree to the terms and conditions');
        return false;
    }
    return true;
}

function validateNIC(nic) {
    // Validate Sri Lankan NIC format
    if (nic.length === 10) {
        return /^\d{9}[VXvx]$/.test(nic);
    } else if (nic.length === 12) {
        return /^\d{12}$/.test(nic);
    }
    return false;
}

function showError(fieldId, message) {
    const field = document.getElementById(fieldId);
    if (field) {
        // Remove existing error
        clearError(fieldId);
        
        // Add new error
        const errorSpan = document.createElement('span');
        errorSpan.id = `input-error-${fieldId}`;
        errorSpan.className = 'pf-c-form__helper-text pf-m-error required kc-feedback-text';
        errorSpan.setAttribute('aria-live', 'polite');
        errorSpan.textContent = message;
        
        field.parentNode.appendChild(errorSpan);
        field.style.borderColor = '#EF4444';
    }
}

function clearError(fieldId) {
    const errorElement = document.getElementById(`input-error-${fieldId}`);
    if (errorElement) {
        errorElement.remove();
    }
    
    const field = document.getElementById(fieldId);
    if (field) {
        field.style.borderColor = '';
    }
}

function setupOTPInputs() {
    document.querySelectorAll('.otp-input').forEach((input, index) => {
        input.addEventListener('input', function() {
            if (this.value.length === 1 && index < 5) {
                document.querySelectorAll('.otp-input')[index + 1].focus();
            }
            checkOTPComplete();
        });
        
        input.addEventListener('keydown', function(e) {
            if (e.key === 'Backspace' && this.value === '' && index > 0) {
                document.querySelectorAll('.otp-input')[index - 1].focus();
            }
        });
    });
}

function checkOTPComplete() {
    const otpInputs = document.querySelectorAll('.otp-input');
    let otp = '';
    
    otpInputs.forEach(input => {
        otp += input.value;
    });
    
    const nextBtn = document.getElementById('otp-next-btn');
    if (otp.length === 6) {
        nextBtn.disabled = false;
        nextBtn.classList.remove('disabled');
    } else {
        nextBtn.disabled = true;
        nextBtn.classList.add('disabled');
    }
}

function startOTPTimer() {
    let seconds = 116; // 1m 56s
    const timerElement = document.getElementById('otp-timer-text');
    
    clearInterval(otpTimer);
    otpTimer = setInterval(() => {
        const minutes = Math.floor(seconds / 60);
        const remainingSeconds = seconds % 60;
        timerElement.textContent = `OTP expires in ${minutes}m : ${remainingSeconds.toString().padStart(2, '0')}s`;
        
        seconds--;
        
        if (seconds < 0) {
            clearInterval(otpTimer);
            timerElement.textContent = 'OTP expired';
        }
    }, 1000);
}

function updateMobileDisplay() {
    const mobileNumber = document.getElementById('mobileOrEmail').value;
    const mobileDisplay = document.getElementById('mobile-display');
    if (mobileDisplay) {
        mobileDisplay.textContent = mobileNumber;
    }
}

function resendOTP() {
    // In real implementation, make API call to resend OTP
    console.log('Resending OTP...');
    startOTPTimer();
    
    // Clear OTP inputs
    document.querySelectorAll('.otp-input').forEach(input => {
        input.value = '';
    });
    
    // Focus first input
    document.querySelector('.otp-input').focus();
}

function setupPackageSelection() {
    document.querySelectorAll('.package-option').forEach(option => {
        option.addEventListener('click', function() {
            selectPackage(this.dataset.package);
        });
    });
    
    document.querySelectorAll('.package-select-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.stopPropagation();
            selectPackage(this.dataset.package);
        });
    });
}

function selectPackage(packageType) {
    selectedPackage = packageType;
    
    // Update visual selection
    document.querySelectorAll('.package-option').forEach(option => {
        option.classList.remove('selected');
    });
    
    document.querySelectorAll('.package-select-btn').forEach(btn => {
        btn.classList.remove('selected');
        btn.textContent = 'Select';
    });
    
    const selectedOption = document.querySelector(`[data-package="${packageType}"]`);
    if (selectedOption) {
        if (selectedOption.classList.contains('package-option')) {
            selectedOption.classList.add('selected');
        }
        
        const selectedBtn = selectedOption.querySelector('.package-select-btn') || 
                           document.querySelector(`.package-select-btn[data-package="${packageType}"]`);
        if (selectedBtn) {
            selectedBtn.classList.add('selected');
            selectedBtn.textContent = 'Selected';
        }
    }
}

function handleNationalityChange() {
    const nationality = document.getElementById('nationalitySelect').value;
    
    if (nationality === 'local') {
        document.getElementById('nic').checked = true;
        document.getElementById('passport').checked = false;
    } else {
        document.getElementById('passport').checked = true;
        document.getElementById('nic').checked = false;
    }
    
    toggleIdFields();
}

function toggleIdFields() {
    const isNicSelected = document.getElementById('nic').checked;
    const nicField = document.getElementById('nicField');
    const passportField = document.getElementById('passportField');
    
    if (isNicSelected) {
        nicField.style.display = 'block';
        passportField.style.display = 'none';
    } else {
        nicField.style.display = 'none';
        passportField.style.display = 'block';
    }
}

function setupFormValidation() {
    // Real-time validation for inputs
    const inputs = ['firstNameInput', 'lastNameInput', 'emailInput', 'mobileNumberInput', 'nicNumber', 'passportNumber'];
    
    inputs.forEach(inputId => {
        const input = document.getElementById(inputId);
        if (input) {
            input.addEventListener('blur', function() {
                validateField(inputId);
            });
        }
    });
}

function validateField(fieldId) {
    const field = document.getElementById(fieldId);
    if (!field) return;
    
    const value = field.value.trim();
    
    switch (fieldId) {
        case 'firstNameInput':
        case 'lastNameInput':
            if (!value) {
                showError(fieldId, `${fieldId.includes('first') ? 'First' : 'Last'} name is required`);
            } else {
                clearError(fieldId);
            }
            break;
        case 'emailInput':
            if (value && !isValidEmail(value)) {
                showError(fieldId, 'Please enter a valid email address');
            } else {
                clearError(fieldId);
            }
            break;
        case 'mobileNumberInput':
            if (!value) {
                showError(fieldId, 'Mobile number is required');
            } else if (!/^\d{9}$/.test(value)) {
                showError(fieldId, 'Please enter a valid 9-digit mobile number');
            } else {
                clearError(fieldId);
            }
            break;
        case 'nicNumber':
            if (!value) {
                showError(fieldId, 'NIC number is required');
            } else if (!validateNIC(value)) {
                showError(fieldId, 'Please enter a valid NIC number');
            } else {
                clearError(fieldId);
            }
            break;
        case 'passportNumber':
            if (!value) {
                showError(fieldId, 'Passport number is required');
            } else {
                clearError(fieldId);
            }
            break;
    }
}

function isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
}

function setupPasswordVisibility() {
    const visibilityIcon = document.getElementById('visibilityIcon');
    const visibilityIconConfirm = document.getElementById('visibilityIconConfirm');
    
    if (visibilityIcon) {
        visibilityIcon.addEventListener('click', function() {
            togglePasswordVisibility('passwordInput', this);
        });
    }
    
    if (visibilityIconConfirm) {
        visibilityIconConfirm.addEventListener('click', function() {
            togglePasswordVisibility('passwordConfirmInput', this);
        });
    }
}

function togglePasswordVisibility(inputId, icon) {
    const input = document.getElementById(inputId);
    if (input) {
        const type = input.getAttribute('type') === 'password' ? 'text' : 'password';
        input.setAttribute('type', type);
        icon.classList.toggle('fa-eye-slash');
    }
}

function updateSummary() {
    // Update summary with form values
    document.getElementById('summary-title').textContent = document.getElementById('titleSelect').value;
    document.getElementById('summary-firstname').textContent = document.getElementById('firstNameInput').value;
    document.getElementById('summary-lastname').textContent = document.getElementById('lastNameInput').value;
    document.getElementById('summary-mobile').textContent = document.getElementById('mobileOrEmail').value;
    document.getElementById('summary-email').textContent = document.getElementById('emailInput').value;
    
    // Update ID number
    const isNicSelected = document.getElementById('nic').checked;
    const idValue = isNicSelected ? 
        document.getElementById('nicNumber').value : 
        document.getElementById('passportNumber').value;
    document.getElementById('summary-nic').textContent = idValue;
    
    // Update membership type
    const membershipText = selectedPackage === 'free' ? 'FREE Member' : 'PREMIUM Member';
    document.querySelector('.membership-text').textContent = membershipText;
    
    // Update membership icon
    const membershipIcon = document.querySelector('.membership-icon i');
    if (selectedPackage === 'premium') {
        membershipIcon.className = 'fa fa-crown';
        membershipIcon.parentElement.style.backgroundColor = '#FEF3C7';
        membershipIcon.style.color = '#D97706';
    } else {
        membershipIcon.className = 'fa fa-user';
        membershipIcon.parentElement.style.backgroundColor = '#E0F2FE';
        membershipIcon.style.color = '#0284C7';
    }
}

function completeRegistration() {
    if (!validateCurrentStep()) {
        return;
    }
    
    // Copy values from visible inputs to hidden fields
    document.getElementById('firstName').value = document.getElementById('firstNameInput').value;
    document.getElementById('lastName').value = document.getElementById('lastNameInput').value;
    document.getElementById('email').value = document.getElementById('emailInput').value;
    document.getElementById('user.attributes.title').value = document.getElementById('titleSelect').value;
    document.getElementById('user.attributes.nationality').value = document.getElementById('nationalitySelect').value;
    document.getElementById('user.attributes.mobile_number').value = document.getElementById('mobileOrEmail').value;
    document.getElementById('password').value = document.getElementById('passwordInput').value;
    document.getElementById('password-confirm').value = document.getElementById('passwordConfirmInput').value;
    
    // Set ID type and number
    if (document.getElementById('nic').checked) {
        document.getElementById('user.attributes.nic_or_passport').value = 'nic';
        document.getElementById('user.attributes.nic_number').value = document.getElementById('nicNumber').value;
    } else {
        document.getElementById('user.attributes.nic_or_passport').value = 'passport';
        document.getElementById('user.attributes.passport_number').value = document.getElementById('passportNumber').value;
    }
    
    // Submit the form
    document.getElementById('kc-register-form').submit();
}

// Utility functions
function sendOTP() {
    if (validateStep1()) {
        // In real implementation, make API call to send OTP
        console.log('Sending OTP to:', document.getElementById('mobileOrEmail').value);
        goToStep(2);
    }
}

function verifyOTP() {
    if (validateStep2()) {
        goToStep(3);
    }
}