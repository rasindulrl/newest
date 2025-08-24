<#import "template.ftl" as layout>

<@layout.registrationLayout displayMessage=!messagesPerField.existsError('firstName','lastName','email','username','password','password-confirm'); section>
    <#if section = "header">
        ${msg("registerTitle")}
        <p id="login-page-sub-title">Already have an account? <a href="${url.loginUrl}" class="signup-url">sign in</a></p>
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
                        <div class="stepper-step-label">Nationality</div>
                    </div>
                    <div class="stepper-step" data-step="2">
                        <div class="stepper-step-label">OTP Verification</div>
                    </div>
                    <div class="stepper-step" data-step="3">
                        <div class="stepper-step-label">Package</div>
                    </div>
                    <div class="stepper-step" data-step="4">
                        <div class="stepper-step-label">Personal Info</div>
                    </div>
                    <div class="stepper-step" data-step="5">
                        <div class="stepper-step-label">Summary</div>
                    </div>
                </div>
            </div>
            
            <!-- Step 1: Nationality and Mobile/Email -->
            <div id="step-1" class="step-content active">
                <h3>Nationality</h3>
                <p class="step-description">Select your nationality and enter your mobile number or email</p>
                
                <div class="form-group nationality-selection">
                    <label class="form-label">Nationality</label>
                    <select id="nationalitySelect" class="form-select" name="user.attributes.nationality">
                        <option value="local" <#if (register.formData['user.attributes.nationality']!'') == '' || (register.formData['user.attributes.nationality']!'') == 'local'>selected</#if>>Sri Lankan</option>
                        <option value="foreign" <#if (register.formData['user.attributes.nationality']!'') == 'foreign'>selected</#if>>Other</option>
                    </select>
                </div>
                
                <div class="form-group mobile-email-input">
                    <label for="mobileOrEmail" class="form-label">Mobile number <span style="color: red">*</span></label>
                    <div class="mobile-input-group">
                        <div class="country-code">
                            <select id="countryCode" class="form-select">
                                <option value="+94">+94</option>
                            </select>
                        </div>
                        <input type="text" id="mobileOrEmail" class="form-control input-fields" placeholder="7XXXXXXXX" 
                               value="${(register.formData['user.attributes.mobile_number']!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('user.attributes.mobile_number')>true</#if>"/>
                    </div>
                    
                    <#if messagesPerField.existsError('user.attributes.mobile_number')>
                        <span id="input-error-mobile-email" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('user.attributes.mobile_number'))?no_esc}
                        </span>
                    </#if>
                </div>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} next-btn" 
                           type="button" value="Next" onclick="goToStep(2)"/>
                </div>
            </div>
            
            <!-- Step 2: OTP Verification -->
            <div id="step-2" class="step-content">
                <h3>Enter OTP</h3>
                <p class="step-description">We have send OTP to your mobile number <span id="mobile-display"></span></p>
                
                <div class="form-group">
                    <div class="otp-input-group">
                        <input type="text" class="otp-input" maxlength="1" data-index="0">
                        <input type="text" class="otp-input" maxlength="1" data-index="1">
                        <input type="text" class="otp-input" maxlength="1" data-index="2">
                        <input type="text" class="otp-input" maxlength="1" data-index="3">
                        <input type="text" class="otp-input" maxlength="1" data-index="4">
                        <input type="text" class="otp-input" maxlength="1" data-index="5">
                    </div>
                    <input type="hidden" id="otpValue" name="otpValue">
                    
                    <div class="otp-timer">
                        <span id="otp-timer-text">OTP expires in 1m : 56s</span>
                    </div>
                    
                    <div class="resend-otp">
                        <p>Didn't receive? <a href="#" onclick="resendOTP()">Resend OTP</a></p>
                    </div>
                </div>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} back-btn" 
                           type="button" value="Back" onclick="goToStep(1)"/>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} next-btn" 
                           type="button" value="Next" onclick="goToStep(3)" disabled id="otp-next-btn"/>
                </div>
            </div>
            
            <!-- Step 3: Package Selection -->
            <div id="step-3" class="step-content">
                <h3>Select your package</h3>
                <p class="step-description">You can change this package in future as well</p>
                
                <div class="package-selection">
                    <div class="package-option" data-package="free">
                        <div class="package-header">
                            <div class="package-icon free-icon">
                                <i class="fa fa-user"></i>
                            </div>
                            <div class="package-price">Rs 0.00</div>
                            <div class="package-name">Free Membership</div>
                        </div>
                        <div class="package-features">
                            <ul>
                                <li><i class="fa fa-check"></i> Member loyalty point scheme (Rs 100.00 = 1 Point, 1 Point = Rs 1.00)</li>
                                <li><i class="fa fa-check"></i> Able to view doctor channel history</li>
                            </ul>
                        </div>
                        <button type="button" class="package-select-btn selected" data-package="free">Selected</button>
                    </div>
                    
                    <div class="package-option" data-package="premium">
                        <div class="package-header">
                            <div class="package-icon premium-icon">
                                <i class="fa fa-crown"></i>
                            </div>
                            <div class="package-price">Rs 2000.00</div>
                            <div class="package-name">Premium Membership</div>
                        </div>
                        <div class="package-features">
                            <ul>
                                <li><i class="fa fa-check"></i> 30% on ECH Service fee when making an appointment through ECH Call centre (071 0 225 225)</li>
                                <li><i class="fa fa-check"></i> 15% on ECH Service fee when making an appointment through ECL Web and App</li>
                                <li><i class="fa fa-check"></i> Able to enjoy the facilities provided by E-CHANNELLING member offers</li>
                                <li><i class="fa fa-check"></i> + Free Member Benefits</li>
                            </ul>
                        </div>
                        <button type="button" class="package-select-btn" data-package="premium">Select</button>
                    </div>
                </div>
                
                <div class="package-info">
                    <p>To view more info regarding echannelling membership and benefits visit <a href="#" class="info-link">eChanneling Memb or Details</a></p>
                </div>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} back-btn" 
                           type="button" value="Back" onclick="goToStep(2)"/>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} next-btn" 
                           type="button" value="Next" onclick="goToStep(4)"/>
                </div>
            </div>
            
            <!-- Step 4: Personal Information -->
            <div id="step-4" class="step-content">
                <h3>Personal information</h3>
                <p class="step-description">Please fill the below form fields</p>
                
                <div class="form-group account-type">
                    <div class="radio-group">
                        <label class="radio-option">
                            <input type="radio" name="accountType" value="individual" checked>
                            <span class="radio-custom"></span>
                            Individual
                        </label>
                        <label class="radio-option">
                            <input type="radio" name="accountType" value="corporate">
                            <span class="radio-custom"></span>
                            Corporate
                        </label>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group col-4">
                        <label class="form-label">Title</label>
                        <select id="titleSelect" class="form-select">
                            <option value="Mr" <#if (register.formData['user.attributes.title']!'') == 'Mr'>selected</#if>>Mr</option>
                            <option value="Mrs" <#if (register.formData['user.attributes.title']!'') == 'Mrs'>selected</#if>>Mrs</option>
                            <option value="Miss" <#if (register.formData['user.attributes.title']!'') == 'Miss'>selected</#if>>Miss</option>
                            <option value="Dr" <#if (register.formData['user.attributes.title']!'') == 'Dr'>selected</#if>>Dr</option>
                        </select>
                    </div>
                    <div class="form-group col-4">
                        <label for="firstNameInput" class="form-label">First name <span style="color: red">*</span></label>
                        <input placeholder="Navinda" type="text" id="firstNameInput" class="form-control input-fields" 
                               value="${(register.formData.firstName!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('firstName')>true</#if>"/>
                        <#if messagesPerField.existsError('firstName')>
                            <span id="input-error-firstName" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('firstName'))?no_esc}
                            </span>
                        </#if>
                    </div>
                    <div class="form-group col-4">
                        <label for="lastNameInput" class="form-label">Last name <span style="color: red">*</span></label>
                        <input placeholder="Senevirathna" type="text" id="lastNameInput" class="form-control input-fields" 
                               value="${(register.formData.lastName!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('lastName')>true</#if>"/>
                        <#if messagesPerField.existsError('lastName')>
                            <span id="input-error-lastname" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('lastName'))?no_esc}
                            </span>
                        </#if>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group col-6">
                        <label for="emailInput" class="form-label">Email</label>
                        <input placeholder="navindasenevirathne@gmail.com" type="email" id="emailInput" class="form-control input-fields" 
                               value="${(register.formData.email!'')}" 
                               aria-invalid="<#if messagesPerField.existsError('email')>true</#if>"/>
                        <#if messagesPerField.existsError('email')>
                            <span id="input-error-email" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('email'))?no_esc}
                            </span>
                        </#if>
                    </div>
                    <div class="form-group col-6">
                        <label class="form-label">Number <span style="color: red">*</span></label>
                        <div class="mobile-input-group">
                            <div class="country-code">
                                <select class="form-select">
                                    <option value="+94">+94</option>
                                </select>
                            </div>
                            <input type="text" id="mobileNumberInput" class="form-control input-fields" placeholder="766289349"
                                   value="${(register.formData['user.attributes.mobile_number']!'')}" 
                                   aria-invalid="<#if messagesPerField.existsError('user.attributes.mobile_number')>true</#if>"/>
                        </div>
                        <#if messagesPerField.existsError('user.attributes.mobile_number')>
                            <span id="input-error-mobile_number" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.get('user.attributes.mobile_number'))?no_esc}
                            </span>
                        </#if>
                    </div>
                </div>
                
                <div class="form-group id-type-selection">
                    <div class="radio-group">
                        <label class="radio-option">
                            <input type="radio" id="nic" name="user.attributes.nic_or_passport" value="nic" 
                                   <#if (register.formData['user.attributes.nic_or_passport']!'') == '' || (register.formData['user.attributes.nic_or_passport']!'') == 'nic'>checked</#if>>
                            <span class="radio-custom"></span>
                            NIC number
                        </label>
                        <label class="radio-option">
                            <input type="radio" id="passport" name="user.attributes.nic_or_passport" value="passport" 
                                   <#if (register.formData['user.attributes.nic_or_passport']!'') == 'passport'>checked</#if>>
                            <span class="radio-custom"></span>
                            Passport
                        </label>
                    </div>
                </div>
                
                <div class="form-group" id="nicField">
                    <label for="nicNumber" class="form-label">NIC Number <span style="color: red">*</span></label>
                    <input placeholder="200018101032" type="text" id="nicNumber" class="form-control input-fields" 
                           value="${(register.formData['user.attributes.nic_number']!'')}" 
                           aria-invalid="<#if messagesPerField.existsError('user.attributes.nic_number')>true</#if>"/>
                    <#if messagesPerField.existsError('user.attributes.nic_number')>
                        <span id="input-error-nic_number" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('user.attributes.nic_number'))?no_esc}
                        </span>
                    </#if>
                </div>
                
                <div class="form-group" id="passportField" style="display: none;">
                    <label for="passportNumber" class="form-label">Passport <span style="color: red">*</span></label>
                    <input type="text" id="passportNumber" class="form-control input-fields" 
                           value="${(register.formData['user.attributes.passport_number']!'')}" 
                           aria-invalid="<#if messagesPerField.existsError('user.attributes.passport_number')>true</#if>"/>
                    <#if messagesPerField.existsError('user.attributes.passport_number')>
                        <span id="input-error-passport_number" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('user.attributes.passport_number'))?no_esc}
                        </span>
                    </#if>
                </div>
                
                <#if passwordRequired??>
                    <div class="form-row">
                        <div class="form-group col-6">
                            <label for="passwordInput" class="form-label">Password <span style="color: red">*</span></label>
                            <div class="password-input-wrapper">
                                <input type="password" id="passwordInput" class="form-control input-fields" placeholder="Navinda@123"
                                       aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"/>
                                <div class="visibilityIconReg"><i id="visibilityIcon" class="fa fa-eye" aria-hidden="true"></i></div>
                            </div>
                            <#if messagesPerField.existsError('password')>
                                <span id="input-error-password" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.get('password'))?no_esc}
                                </span>
                            </#if>
                        </div>
                        
                        <div class="form-group col-6">
                            <label for="passwordConfirmInput" class="form-label">Confirm Password <span style="color: red">*</span></label>
                            <div class="password-input-wrapper">
                                <input type="password" id="passwordConfirmInput" class="form-control input-fields" placeholder="Navinda@123"
                                       aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>"/>
                                <div class="visibilityIconReg"><i id="visibilityIconConfirm" class="fa fa-eye" aria-hidden="true"></i></div>
                            </div>
                            <#if messagesPerField.existsError('password-confirm')>
                                <span id="input-error-password-confirm" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
                                </span>
                            </#if>
                        </div>
                    </div>
                </#if>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} back-btn" 
                           type="button" value="Back" onclick="goToStep(3)"/>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} next-btn" 
                           type="button" value="Next" onclick="goToStep(5)"/>
                </div>
            </div>
            
            <!-- Step 5: Summary -->
            <div id="step-5" class="step-content">
                <h3>Summary</h3>
                <p class="step-description">Please check the information is correct before continue</p>
                
                <div class="summary-card">
                    <div class="membership-type">
                        <div class="membership-icon">
                            <i class="fa fa-user"></i>
                        </div>
                        <span class="membership-text">FREE Member</span>
                    </div>
                    
                    <div class="summary-details">
                        <div class="detail-row">
                            <span class="detail-label">Title</span>
                            <span class="detail-value" id="summary-title">Mr</span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">First name</span>
                            <span class="detail-value" id="summary-firstname">Navinda</span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Last name</span>
                            <span class="detail-value" id="summary-lastname">Senevirathna</span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Mobile number</span>
                            <span class="detail-value" id="summary-mobile">766289349</span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">NIC / Passport</span>
                            <span class="detail-value" id="summary-nic">200018101032</span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Email</span>
                            <span class="detail-value" id="summary-email">navindasenevirathne@gmail.com</span>
                        </div>
                    </div>
                    
                    <div class="terms-agreement">
                        <label class="checkbox-option">
                            <input type="checkbox" id="termsCheckbox" required>
                            <span class="checkbox-custom"></span>
                            I agree to the <a href="#" class="terms-link">terms and conditions</a>
                        </label>
                    </div>
                </div>
                
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} back-btn" 
                           type="button" value="Back" onclick="goToStep(4)"/>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} register-btn" 
                           type="button" value="Register" onclick="completeRegistration()"/>
                </div>
            </div>
        </form>
    </#if>
</@layout.registrationLayout>