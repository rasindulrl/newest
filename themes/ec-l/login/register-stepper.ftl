<#import "template.ftl" as layout>

<style>
@media (min-width:768px){
    body {
        margin: 0;
    }

    html, body, .left-side-area, .right-side-area {
        height: 100%;
    }

    .left-side-area{
        width:33%!important;       
        position: fixed;
        left: 0;
        top: 0;
    }

    .right-side-area{
        width:67%!important;
        overflow:auto;
        margin:0!important
    }
}

/* Stepper Styles */
.stepper-container {
    width: 100%;
    margin: 20px 0;
}

.stepper {
    display: flex;
    justify-content: space-between;
    position: relative;
    margin-bottom: 30px;
}

.stepper::before {
    content: "";
    position: absolute;
    top: 12px;
    left: 0;
    width: 100%;
    height: 2px;
    background-color: #e0e0e0;
    z-index: 1;
}

.stepper-step {
    position: relative;
    z-index: 2;
    text-align: center;
    flex: 1;
}

.stepper-step:not(:last-child) {
    margin-right: 10px;
}

.stepper-step.active::before {
    background-color: #2C60DC;
}

.stepper-step.completed::before {
    background-color: #4CB847;
}

.stepper-step::before {
    content: "";
    position: absolute;
    top: 0;
    left: 50%;
    transform: translateX(-50%);
    width: 24px;
    height: 24px;
    background-color: #e0e0e0;
    border-radius: 50%;
    border: 2px solid #e0e0e0;
}

.stepper-step.active::before {
    background-color: #fff;
    border-color: #2C60DC;
}

.stepper-step.completed::before {
    background-color: #4CB847;
    border-color: #4CB847;
    content: "✓";
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 14px;
}

.stepper-step-label {
    margin-top: 10px;
    font-size: 14px;
    color: #999;
}

.stepper-step.active .stepper-step-label {
    color: #2C60DC;
    font-weight: bold;
}

.stepper-step.completed .stepper-step-label {
    color: #4CB847;
}

.step-content {
    display: none;
}

.step-content.active {
    display: block;
}

.otp-input-group {
    display: flex;
    justify-content: center;
    gap: 10px;
    margin: 20px 0;
}

.otp-input {
    width: 50px;
    height: 50px;
    text-align: center;
    font-size: 20px;
    border: 2px solid #0057A4;
    border-radius: 5px;
}

.otp-input:focus {
    outline: none;
    border-color: #2C60DC;
}

.resend-otp {
    text-align: center;
    margin-top: 20px;
}

.resend-otp a {
    color: #2C60DC;
    text-decoration: none;
    font-weight: bold;
}

.resend-otp a:hover {
    text-decoration: underline;
}

.timer {
    color: #0057A4;
    font-weight: bold;
}

.congratulations-message {
    text-align: center;
    padding: 30px;
    background-color: #f0f8ff;
    border-radius: 10px;
    margin: 20px 0;
}

.congratulations-message h2 {
    color: #4CB847;
    margin-bottom: 20px;
}

.congratulations-message p {
    color: #3B647E;
    font-size: 16px;
}

/* Hide original form elements */
#kc-register-form .form-group:not(.stepper-container) {
    display: none;
}

/* Mobile responsiveness */
@media (max-width: 767px) {
    .stepper-step-label {
        font-size: 12px;
    }
    
    .otp-input {
        width: 40px;
        height: 40px;
        font-size: 16px;
    }
    
    .stepper::before {
        top: 10px;
    }
    
    .stepper-step::before {
        width: 20px;
        height: 20px;
    }
}

@media (max-width: 480px) {
    .otp-input-group {
        gap: 5px;
    }
    
    .otp-input {
        width: 35px;
        height: 35px;
        font-size: 14px;
    }
}
</style>

<@layout.registrationLayout displayMessage=!messagesPerField.existsError('firstName','lastName','email','username','password','password-confirm'); section>
    <#if section = "header">
        ${msg("loginAccountTitle")}
        <p id="login-page-sub-title">Already have an account?<a href="${url.loginUrl}" class="signup-url">sign in</a></p>
    <#elseif section = "form">
        <form id="kc-register-form" class="${properties.kcFormClass!}" action="${url.registrationAction}" method="post">
            <!-- Hidden fields to preserve original form data -->
            <input type="hidden" id="firstName" name="firstName" value="${(register.formData.firstName!'')}">
            <input type="hidden" id="lastName" name="lastName" value="${(register.formData.lastName!'')}">
            <input type="hidden" id="email" name="email" value="${(register.formData.email!'')}">
            <input type="hidden" id="user.attributes.title" name="user.attributes.title" value="${(register.formData['user.attributes.title']!'')}">
            <input type="hidden" id="user.attributes.nationality" name="user.attributes.nationality" value="${(register.formData['user.attributes.nationality']!'')}">
            <input type="hidden" id="user.attributes.mobile_number" name="user.attributes.mobile_number" value="${(register.formData['user.attributes.mobile_number']!'')}">
            <input type="hidden" id="user.attributes.nic_or_passport" name="user.attributes.nic_or_passport" value="${(register.formData['user.attributes.nic_or_passport']!'')}">
            <input type="hidden" id="user.attributes.nic_number" name="user.attributes.nic_number" value="${(register.formData['user.attributes.nic_number']!'')}">
            <input type="hidden" id="user.attributes.passport_number" name="user.attributes.passport_number" value="${(register.formData['user.attributes.passport_number']!'')}">
            <input type="hidden" id="password" name="password">
            <input type="hidden" id="password-confirm" name="password-confirm">
            
            <!-- Stepper Navigation -->
            <div class="stepper-container">
                <div class="stepper">
                    <div class="stepper-step active" data-step="1">
                        <div class="stepper-step-label">Mobile/Email</div>
                    </div>
                    <div class="stepper-step" data-step="2">
                        <div class="stepper-step-label">OTP Verification</div>
                    </div>
                    <div class="stepper-step" data-step="3">
                        <div class="stepper-step-label">Complete Registration</div>
                    </div>
                </div>
            </div>
            
            <!-- Step 1: Mobile Number or Email -->
            <div id="step-1" class="step-content active">
                <div class="form-group">
                    <label for="mobileOrEmail" class="form-label">Mobile Number or Email <span style="color: red">*</span></label>
                    <input type="text" id="mobileOrEmail" class="form-control input-fields" placeholder="Enter your mobile number or email" 
                           value="${(register.formData.email!'')}${(register.formData['user.attributes.mobile_number']!'')}" 
                           aria-invalid="<#if messagesPerField.existsError('email') || messagesPerField.existsError('user.attributes.mobile_number')>true</#if>"/>
                    
                    <#if messagesPerField.existsError('email') || messagesPerField.existsError('user.attributes.mobile_number')>
                        <span id="input-error-mobile-email" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.getFirstError('email', 'user.attributes.mobile_number'))?no_esc}
                        </span>
                    </#if>
                </div>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} registerBtn" 
                           type="button" value="Send OTP" onclick="sendOTP()"/>
                </div>
            </div>
            
            <!-- Step 2: OTP Verification -->
            <div id="step-2" class="step-content">
                <div class="form-group">
                    <label class="form-label">Enter OTP sent to your mobile/email</label>
                    <div class="otp-input-group">
                        <input type="text" class="otp-input" maxlength="1" data-index="0">
                        <input type="text" class="otp-input" maxlength="1" data-index="1">
                        <input type="text" class="otp-input" maxlength="1" data-index="2">
                        <input type="text" class="otp-input" maxlength="1" data-index="3">
                        <input type="text" class="otp-input" maxlength="1" data-index="4">
                        <input type="text" class="otp-input" maxlength="1" data-index="5">
                    </div>
                    <input type="hidden" id="otpValue" name="otpValue">
                </div>
                
                <div class="resend-otp">
                    <p>Didn't receive OTP? <a href="#" onclick="resendOTP()">Resend OTP</a> <span class="timer" id="timer"></span></p>
                </div>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} registerBtn" 
                           type="button" value="Verify OTP" onclick="verifyOTP()"/>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" 
                           type="button" value="Back" onclick="showStep(1)" style="margin-top: 10px;"/>
                </div>
            </div>
            
            <!-- Step 3: Complete Registration -->
            <div id="step-3" class="step-content">
                <div class="congratulations-message">
                    <h2>Congratulations!</h2>
                    <p>Your mobile number/email has been verified successfully.</p>
                    <p>Please complete your registration by filling in the remaining details.</p>
                </div>
                
                <!-- Original registration form fields -->
                <div class="form-group title-select">
                    <label class="form-label" for="formGroupTitle">Title</label>
                    <select id="titleSelect" class="form-select" name="user.attributes.title">
                        <option value="Mr" <#if (register.formData['user.attributes.title']!'') == 'Mr'>selected</#if>>Mr</option>
                        <option value="Mrs" <#if (register.formData['user.attributes.title']!'') == 'Mrs'>selected</#if>>Mrs</option>
                        <option value="Mast" <#if (register.formData['user.attributes.title']!'') == 'Mast'>selected</#if>>Mast</option>
                        <option value="Miss" <#if (register.formData['user.attributes.title']!'') == 'Miss'>selected</#if>>Miss</option>
                        <option value="Dr" <#if (register.formData['user.attributes.title']!'') == 'Dr'>selected</#if>>Dr</option>
                        <option value="Dr(Mrs)" <#if (register.formData['user.attributes.title']!'') == 'Dr(Mrs)'>selected</#if>>Dr(Mrs)</option>
                        <option value="Dr(Ms)" <#if (register.formData['user.attributes.title']!'') == 'Dr(Ms)'>selected</#if>>Dr(Ms)</option>
                        <option value="Prof" <#if (register.formData['user.attributes.title']!'') == 'Prof'>selected</#if>>Prof</option>
                        <option value="Prof(Mrs)" <#if (register.formData['user.attributes.title']!'') == 'Prof(Mrs)'>selected</#if>>Prof(Mrs)</option>
                        <option value="Prof(Ms)" <#if (register.formData['user.attributes.title']!'') == 'Prof(Ms)'>selected</#if>>Prof(Ms)</option>
                        <option value="Rev" <#if (register.formData['user.attributes.title']!'') == 'Rev'>selected</#if>>Rev</option>
                        <option value="Sis" <#if (register.formData['user.attributes.title']!'') == 'Sis'>selected</#if>>Sis</option>
                        <option value="Hon" <#if (register.formData['user.attributes.title']!'') == 'Hon'>selected</#if>>Hon</option>
                        <option value="Ms" <#if (register.formData['user.attributes.title']!'') == 'Ms'>selected</#if>>Ms</option>
                    </select>
                </div>
                
                <div class="form-group register-firstname-lastname">
                    <div class="form-group col-lg-5 col-md-12 col-12 firstnameCol">
                        <label for="firstNameInput" class="form-label">First Name <span style="color: red">*</span></label>
                        <input placeholder="Enter First Name" type="text" id="firstNameInput" class="form-control input-fields" 
                               value="${(register.formData.firstName!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('firstName')>true</#if>"/>
                        <#if messagesPerField.existsError('firstName')>
                            <span id="input-error-firstName" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('firstName'))?no_esc}
                            </span>
                        </#if>
                    </div>
                    
                    <div class="form-group col-lg-5 col-md-6 col-12 lastnameCol">
                        <label for="lastNameInput" class="form-label">${msg("lastName")} <span style="color: red">*</span></label>
                        <input placeholder="Enter Last Name" type="text" id="lastNameInput" class="form-control input-fields" 
                               value="${(register.formData.lastName!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('lastName')>true</#if>"/>
                        <#if messagesPerField.existsError('lastName')>
                            <span id="input-error-lastname" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('lastName'))?no_esc}
                            </span>
                        </#if>
                    </div>
                </div>
                
                <div class="form-group emailMobile">
                    <div class="form-group col-lg-6 col-md-12 col-12 firstemailCol">
                        <div class="form-group nationality-select">
                            <label class="form-label" for="nationalitySelect">Nationality</label>
                            <select id="nationalitySelect" class="form-select" name="user.attributes.nationality">
                                <option value="local" <#if (register.formData['user.attributes.nationality']!'') == '' || (register.formData['user.attributes.nationality']!'') == 'local'>selected</#if>>Sri Lankan</option>
                                <option value="foreign" <#if (register.formData['user.attributes.nationality']!'') == 'foreign'>selected</#if>>Other</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-group col-lg-6 col-md-12 col-12 lastmobCol" id="mobileFieldContainer">
                        <label for="mobileNumberInput" class="form-label">Mobile Number <span style="color: red">*</span></label>
                        <div class="row" style="margin:0;padding:0;--bs-gutter-x: 0;">
                            <div class="col-3" id="mobileTypeColumn">
                                <select name="mobileType" id="localMobileCode" class="form-control input-fields">
                                    <option value="LNum">+94</option>
                                </select>
                            </div>
                            <div class="col-9">
                                <input type="text" class="form-control input-fields" id="mobileNumberInput" 
                                       value="${(register.formData['user.attributes.mobile_number']!'')}" 
                                       aria-invalid="<#if messagesPerField.existsError('user.attributes.mobile_number')>true</#if>"/>
                            </div>
                        </div>
                        <#if messagesPerField.existsError('user.attributes.mobile_number')>
                            <span id="input-error-mobile_number" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('user.attributes.mobile_number'))?no_esc}
                            </span>
                        </#if>
                    </div>
                </div>
                
                <div class="form-group email-field">
                    <label for="emailInput" class="form-label">${msg("email")} <span style="color: red">*</span></label>
                    <input placeholder="Enter Email" type="text" id="emailInput" class="form-control input-fields" 
                           value="${(register.formData.email!'')}" 
                           aria-invalid="<#if messagesPerField.existsError('email')>true</#if>"/>
                    <#if messagesPerField.existsError('email')>
                        <span id="input-error-email" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('email'))?no_esc}
                        </span>
                    </#if>
                </div>
                
                <div class="form-group row nic-passport"> 
                    <div class="col nic-passport-col" id="nicPassportCol">  
                        <div class="form-check form-check-inline hrRadio">
                            <div id="nicRadioCol">
                                <input class="form-check-input" type="radio" id="nic" name="user.attributes.nic_or_passport" value="nic" 
                                       <#if (register.formData['user.attributes.nic_or_passport']!'') == '' || (register.formData['user.attributes.nic_or_passport']!'') == 'nic'>checked</#if>>
                                <label class="form-check-label" id='nicLabel' for="nic">NIC</label>
                            </div>
                        </div>
                        <div id="passportRadioCol" class="form-check form-check-inline hrRadio">
                            <input class="form-check-input" type="radio" id="passport" name="user.attributes.nic_or_passport" value="passport" 
                                   <#if (register.formData['user.attributes.nic_or_passport']!'') == 'passport'>checked</#if>>
                            <label class="form-check-label" for="passport">Passport</label>
                        </div>
                    </div>
                </div>
                
                <div class="${properties.kcFormGroupClass!}" id="nicField">
                    <div class="${properties.kcLabelWrapperClass!}">
                        <label for="nicNumber" class="form-label">${msg("NIC Number")} <span style="color: red">*</span></label>
                    </div>
                    <div class="${properties.kcInputWrapperClass!}" id="nicFieldInput">
                        <input placeholder="185476958157/854769581V/854769581X" type="text" id="nicNumber" class="form-control input-fields" 
                               value="${(register.formData['user.attributes.nic_number']!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('user.attributes.nic_number')>true</#if>"/>
                        <#if messagesPerField.existsError('user.attributes.nic_number')>
                            <span id="input-error-nic_number" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('user.attributes.nic_number'))?no_esc}
                            </span>
                        </#if>
                    </div>
                </div>
                
                <div class="${properties.kcFormGroupClass!}" id="passportField">
                    <div class="${properties.kcLabelWrapperClass!}">
                        <label for="passportNumber" class="form-label">${msg("Passport")} <span style="color: red">*</span></label>
                    </div>
                    <div class="${properties.kcInputWrapperClass!}">
                        <input type="text" id="passportNumber" class="form-control input-fields" 
                               value="${(register.formData['user.attributes.passport_number']!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('user.attributes.passport_number')>true</#if>"/>
                        <#if messagesPerField.existsError('user.attributes.passport_number')>
                            <span id="input-error-passport_number" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('user.attributes.passport_number'))?no_esc}
                            </span>
                        </#if>
                    </div>
                </div>
                
                <#if passwordRequired??>
                    <div class="${properties.kcFormGroupClass!} passwordfeild">
                        <div class="${properties.kcLabelWrapperClass!}">
                            <label for="passwordInput" class="form-label">${msg("password")} <span style="color: red">*</span></label>
                        </div>
                        <div class="${properties.kcInputWrapperClass!}">
                            <input type="password" id="passwordInput" class="form-control sign-up-password input-fields" 
                                   aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"/>
                            <div class="visibilityIconReg"><i id="visibilityIcon" class="fa fa-eye" aria-hidden="true"></i></div>
                            <#if messagesPerField.existsError('password')>
                                <span id="input-error-password" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.get('password'))?no_esc}
                                </span>
                            </#if>
                        </div>
                    </div>
                    
                    <div class="${properties.kcFormGroupClass!}">
                        <div class="${properties.kcLabelWrapperClass!}">
                            <label for="passwordConfirmInput" class="form-label">${msg("passwordConfirm")} <span style="color: red">*</span></label>
                        </div>
                        <div class="${properties.kcInputWrapperClass!}">
                            <input type="password" id="passwordConfirmInput" class="form-control sign-up-password-confirm input-fields" 
                                   aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>"/>
                            <div class="visibilityIconReg"><i id="visibilityIconConfirm" class="fa fa-eye" aria-hidden="true"></i></div>
                            <#if messagesPerField.existsError('password-confirm')>
                                <span id="input-error-password-confirm" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
                                </span>
                            </#if>
                        </div>
                    </div>
                </#if>
                
                <#if recaptchaRequired??>
                    <div class="form-group">
                        <div class="${properties.kcInputWrapperClass!}">
                            <div class="g-recaptcha" data-size="compact" data-sitekey="${recaptchaSiteKey}"></div>
                        </div>
                    </div>
                </#if>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} registerBtn" 
                           type="button" value="${msg("doRegister")}" onclick="completeRegistration()"/>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" 
                           type="button" value="Back" onclick="showStep(2)" style="margin-top: 10px;"/>
                </div>
            </div>
        </form>
    </#if>
</@layout.registrationLayout>

<script>
// OTP input handling
document.querySelectorAll('.otp-input').forEach((input, index) => {
    input.addEventListener('input', function() {
        if (this.value.length === 1 && index < 5) {
            document.querySelectorAll('.otp-input')[index + 1].focus();
        }
    });
    
    input.addEventListener('keydown', function(e) {
        if (e.key === 'Backspace' && this.value === '' && index > 0) {
            document.querySelectorAll('.otp-input')[index - 1].focus();
        }
    });
});

// Function to show a specific step
function showStep(stepNumber) {
    // Hide all steps
    document.querySelectorAll('.step-content').forEach(step => {
        step.classList.remove('active');
    });
    
    // Show the selected step
    document.getElementById(`step-${stepNumber}`).classList.add('active');
    
    // Update stepper
    document.querySelectorAll('.stepper-step').forEach(step => {
        step.classList.remove('active', 'completed');
    });
    
    // Mark previous steps as completed
    for (let i = 1; i < stepNumber; i++) {
        document.querySelector(`.stepper-step[data-step="${i}"]`).classList.add('completed');
    }
    
    // Mark current step as active
    document.querySelector(`.stepper-step[data-step="${stepNumber}"]`).classList.add('active');
}

// Function to send OTP
function sendOTP() {
    const mobileOrEmail = document.getElementById('mobileOrEmail').value;
    
    if (!mobileOrEmail) {
        alert('Please enter your mobile number or email');
        return;
    }
    
    // In a real implementation, you would send an AJAX request to your backend
    // to generate and send the OTP
    console.log('Sending OTP to:', mobileOrEmail);
    
    // For demo purposes, we'll just move to the next step
    showStep(2);
    
    // Start timer for resend OTP
    startTimer();
}

// Function to verify OTP
function verifyOTP() {
    const otpInputs = document.querySelectorAll('.otp-input');
    let otp = '';
    
    otpInputs.forEach(input => {
        otp += input.value;
    });
    
    if (otp.length !== 6) {
        alert('Please enter a valid 6-digit OTP');
        return;
    }
    
    // In a real implementation, you would send an AJAX request to your backend
    // to verify the OTP
    console.log('Verifying OTP:', otp);
    
    // For demo purposes, we'll just move to the next step
    showStep(3);
}

// Function to resend OTP
function resendOTP() {
    // In a real implementation, you would send an AJAX request to your backend
    // to resend the OTP
    console.log('Resending OTP');
    
    // Restart timer
    startTimer();
}

// Timer for resend OTP
let timerInterval;
function startTimer() {
    const timerElement = document.getElementById('timer');
    let seconds = 30;
    
    timerElement.textContent = `(${seconds}s)`;
    
    clearInterval(timerInterval);
    timerInterval = setInterval(() => {
        seconds--;
        timerElement.textContent = `(${seconds}s)`;
        
        if (seconds <= 0) {
            clearInterval(timerInterval);
            timerElement.textContent = '';
        }
    }, 1000);
}

// Function to complete registration
function completeRegistration() {
    // Copy values from step 3 inputs to hidden fields
    document.getElementById('firstName').value = document.getElementById('firstNameInput').value;
    document.getElementById('lastName').value = document.getElementById('lastNameInput').value;
    document.getElementById('email').value = document.getElementById('emailInput').value;
    document.getElementById('user.attributes.title').value = document.getElementById('titleSelect').value;
    document.getElementById('user.attributes.nationality').value = document.getElementById('nationalitySelect').value;
    document.getElementById('user.attributes.mobile_number').value = document.getElementById('mobileNumberInput').value;
    document.getElementById('user.attributes.nic_number').value = document.getElementById('nicNumber').value;
    document.getElementById('user.attributes.passport_number').value = document.getElementById('passportNumber').value;
    document.getElementById('password').value = document.getElementById('passwordInput').value;
    document.getElementById('password-confirm').value = document.getElementById('passwordConfirmInput').value;
    
    // Set the NIC/Passport selection
    if (document.getElementById('nic').checked) {
        document.getElementById('user.attributes.nic_or_passport').value = 'nic';
    } else {
        document.getElementById('user.attributes.nic_or_passport').value = 'passport';
    }
    
    // Submit the form
    document.getElementById('kc-register-form').submit();
}

// Initialize the form
document.addEventListener('DOMContentLoaded', function() {
    // Set initial state for NIC/Passport fields
    toggleIdFields();
    
    // Add event listener for nationality change
    document.getElementById('nationalitySelect').addEventListener('change', function() {
        if (this.value === 'local') {
            document.getElementById('nic').checked = true;
            document.getElementById('passport').checked = false;
            document.getElementById('nic').style.display = 'block';
            document.getElementById('nicLabel').style.display = 'block';
            document.getElementById('nicRadioCol').style.display = 'block';
            document.getElementById('passportField').style.display = 'none';
            document.getElementById('nicField').style.display = 'block';
        } else {
            document.getElementById('passport').checked = true;
            document.getElementById('nic').checked = false;
            document.getElementById('nic').style.display = 'none';
            document.getElementById('nicLabel').style.display = 'none';
            document.getElementById('nicRadioCol').style.display = 'none';
            document.getElementById('passportField').style.display = 'block';
            document.getElementById('nicField').style.display = 'none';
        }
        toggleIdFields();
    });
    
    // Add event listeners for NIC/Passport radio buttons
    document.getElementById('nic').addEventListener('change', toggleIdFields);
    document.getElementById('passport').addEventListener('change', toggleIdFields);
});

function toggleIdFields() {
    const isNicSelected = document.getElementById('nic').checked;
    const isForeign = document.getElementById('nationalitySelect').value === 'foreign';
    
    if (isNicSelected) {
        document.getElementById('nicField').style.display = 'block';
        document.getElementById('passportField').style.display = 'none';
    } else {
        document.getElementById('nicField').style.display = 'none';
        document.getElementById('passportField').style.display = 'block';
    }
    
    // For foreign nationals, only show passport
    if (isForeign) {
        document.getElementById('nicField').style.display = 'none';
        document.getElementById('passportField').style.display = 'block';
    }
}
</script>