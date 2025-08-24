<#import "template.ftl" as layout>

<style>
    #try-another-way{
    display: none;
}
.signOptionSeperation{
    display:none!important
}
</style>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username') displayInfo=(realm.password && realm.registrationAllowed && !registrationDisabled??); section>
    
     <#--  <#if properties.stylesCommon?has_content>
        <#list properties.stylesCommon?split(' ') as style>
            <link href="${url.resourcesCommonPath}/${style}?v=3" rel="stylesheet" />
        </#list>
    </#if>  -->


    
    <#if section = "header">
         
        ${msg("loginAccountTitle")}
		<p id="login-page-sub-title">don't have an account<a href="${url.registrationUrl}" class="signup-url">sign up</a></p>

    <#elseif section = "form">
        <div id="kc-form">
            <div id="kc-form-wrapper">
                <#if realm.password>
                    <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}"
                          method="post">
                        <#if !usernameHidden??>
                            <div class="${properties.kcFormGroupClass!}">
                                <label for="username"
                                       class="form-label">Please enter your Mobile Number (Local Only)</label>
                                
                                <div class="row otprow">

                                    <#--  <div class="col-sm-4 col-4">
                                        <div class="input-group-prepend">
                                            <select name="mobileType" placeholder="Ex : 22222222" id="mobileType" class="form-select">
                                                <option id="local" value="LOCAL">+94</option>
                                                <option id="foriegn" value="FOREIGN">Other</option>
                                            </select>
                                        </div>
                                    </div>  -->
                                    
                                        <div class="col-sm-9 col-12" id="otp-send-row">
                                            <input tabindex="1" id="username" placeholder="7xxxxxxxx"
                                                aria-invalid="<#if messagesPerField.existsError('username')>true</#if>"
                                                class="form-control number-input-field" name="username"
                                                value="${(login.username!'')}"
                                                type="text" autofocus autocomplete="off"/>

                                            <#if messagesPerField.existsError('username')>
                                                <span id="input-error-username" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                                    ${kcSanitize(messagesPerField.get('username'))?no_esc}
                                                </span>
                                            </#if>
                                        </div>
                                        <div class="col-sm-3 col-12" id="otpButton"><button type="submit" class="btn otpLoginVerifyBtn">Send OTP</button></div>
                                        <div class="col-sm-5 col-6" id="appointmentInputInfo">
                                        <div class="col-sm-9 col-12">
                                            <label for="username" class="form-label"> </label>
                                        </div>
                                        <#--  <p>
                                            <img src="${url.resourcesPath}/img/info-icon.svg" alt="info-icon">Please note that this service will only be facilitated for users with local (Sri Lankan) mobile number
                                        </p>  -->
                                        </div>
                                </div>


                            </div>
                        </#if>

                        <#--  <div class="${properties.kcFormGroupClass!} ${properties.kcFormSettingClass!}">
                            <div id="kc-form-options">
                                <#if realm.rememberMe && !usernameHidden??>
                                    <div class="checkbox">
                                        <label>
                                            <#if login.rememberMe??>
                                                <input tabindex="3" id="rememberMe" name="rememberMe" type="checkbox"
                                                       checked> ${msg("rememberMe")}
                                            <#else>
                                                <input tabindex="3" id="rememberMe" name="rememberMe"
                                                       type="checkbox"> ${msg("rememberMe")}
                                            </#if>
                                        </label>
                                    </div>
                                </#if>
                            </div>
                        </div>  -->

                        <#--  <div id="kc-form-buttons" class="${properties.kcFormGroupClass!}">
                            <input tabindex="4"
                                   class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}"
                                   name="login" id="kc-login" type="submit" value="${msg("doLogIn")}"/>
                        </div>  -->


                    </form>
                </#if>
            </div>
        </div>

    <#elseif section = "info" >
        <#--  <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
            <div id="kc-registration">
                <span>${msg("noAccount")} <a tabindex="6" href="${url.registrationUrl}">${msg("doRegister")}</a></span>
            </div>
        </#if>  -->
    <#elseif section = "socialProviders" >
        <#if realm.password && social.providers??>
            <div id="kc-social-providers" class="${properties.kcFormSocialAccountSectionClass!}">
                <hr/>
                <h4>${msg("identity-provider-login-label")}</h4>

                <ul class="${properties.kcFormSocialAccountListClass!} <#if social.providers?size gt 3>${properties.kcFormSocialAccountListGridClass!}</#if>">
                    <#list social.providers as p>
                        <a id="social-${p.alias}" class="${properties.kcFormSocialAccountListButtonClass!} <#if social.providers?size gt 3>${properties.kcFormSocialAccountGridItem!}</#if>"
                                type="button" href="${p.loginUrl}">
                            <#if p.iconClasses?has_content>
                                <i class="${properties.kcCommonLogoIdP!} ${p.iconClasses!}" aria-hidden="true"></i>
                                <span class="${properties.kcFormSocialAccountNameClass!} kc-social-icon-text">${p.displayName!}</span>
                            <#else>
                                <span class="${properties.kcFormSocialAccountNameClass!}">${p.displayName!}</span>
                            </#if>
                        </a>
                    </#list>
                </ul>
            </div>
        </#if>
    </#if>

</@layout.registrationLayout>

<script>

    const otpbtn = document.getElementById('otpButton');
    const otpform = document.getElementById('kc-form-login');
    const numberfield = document.getElementById('username');
   

    

        otpbtn.addEventListener('click', function(event){
        event.preventDefault();
        const inputError = document.getElementById('input-error-username');

        if(inputError){
            inputError.remove();
        }

        numberfield.setAttribute('required','');
        if(numberfield.value)
        {
            
             if (!isNumeric(numberfield.value)) {
                    var msg = '<span id="input-error-username" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">Invalid mobile number</span>';
                    $(msg).insertAfter(numberfield);
                    
                } else if (isNumeric(numberfield.value) && numberfield.value.length != 9) {
                    var msg = '<span id="input-error-username" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">Mobile number should contain 9 numbers</span>';
                    $(msg).insertAfter(numberfield);
                    
                } else if (isNumeric(numberfield.value) && numberfield.value.length == 9) {                       
                    otpform.submit();
                    
                }
        }
        else{
                var msg = '<span id="input-error-username" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">Enter mobile number</span>';
                $(msg).insertAfter(numberfield);
                
            }
        })



        
    function isNumeric(n) {

        if(!/^[0-9]+$/.test(n)){
            return false
          }
        else{
            return true
        }

    }


</script>