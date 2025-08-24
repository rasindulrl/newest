<#import "template.ftl" as layout> 

<script type="text/javascript">
            function fillAndSubmit(authExecId) {
                document.getElementById('authexec-hidden-input').value = authExecId;
                document.getElementById('kc-select-credential-form').submit();
            }
</script>

<#--  <style>  -->
<#--  @media only screen and (max-width: 1024px) and (min-width: 768px) {
	
    .right-side-area .loginContainer {
		margin: auto!important;
		padding: 0 15%!important;
        position: absolute;
	    top: 50%;
        transform: translateY(-50%);
	}

    .maintext-img-container{
         position: absolute;
	    top: 50%;
        transform: translateY(-50%);
    }


	   
}    -->

<#--  </style>  -->
<style>
    .mobileOtpmethod{
        display:block!important
    }
    .mobileOtpmethod:hover{
        cursor:pointer
    }
</style>

<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??; section>
    <#if section = "header">
        ${msg("loginAccountTitle")}
		<p id="login-page-sub-title">don't have an temp account?<a href="${url.registrationUrl}" class="signup-url">signee up</a></p>
     
    <#elseif section = "form">
    <div id="kc-form">
      <div id="kc-form-wrapper">
        <#if realm.password>
            <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post">
                <#if !usernameHidden??>
                    <div class="${properties.kcFormGroupClass!} usernamefeild">
                        <label for="username" class="${properties.kcLabelClass!} form-label">Email / Mobile Number / Member ID / NIC / PHN number</label>
<#--  <#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if>  -->
                        <input tabindex="1" id="username" class="form-control username-input" name="username" value="${(login.username!'')}"  type="text" autofocus autocomplete="off"
                               aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>"
                        />
                        
                        <div class="inputToolTip"><img src="${url.resourcesPath}/img/info-icon.svg" alt="info icon"><p>Please enter Registered email address, Mobile Number, PHN number, NIC number or your eChanneling member ID</p></div>
                     
                        <#if messagesPerField.existsError('username','password')>
                            <span id="input-error" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                            </span>
                        </#if>

                    </div>
                </#if>

                <div class="${properties.kcFormGroupClass!} passwordfeild">
                    <label for="password" class="${properties.kcLabelClass!} form-label">${msg("password")}</label>
                    <div> 
                    <input tabindex="2" id="password" class="form-control password-input" name="password" type="password" autocomplete="off"
                           aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>"

                    />
                    <div class="visibilityIcon"><i id="visibilityIcon" class="fa fa-eye" aria-hidden="true"></i></div>    
                </div>

                    <#if usernameHidden?? && messagesPerField.existsError('username','password')>
                        <span id="input-error" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                        </span>
                    </#if>

                </div>

                <div class="${properties.kcFormGroupClass!} ${properties.kcFormSettingClass!}">
                    <div id="kc-form-options">
                        <#if realm.rememberMe && !usernameHidden??>
                            <div class="form-check rememberMeCheckbox">
                                <label class="remembermelabel">
                                    <#if login.rememberMe??>
                                        <input tabindex="3" id="rememberMe" name="rememberMe" type="checkbox" checked> ${msg("rememberMe")}
                                    <#else>
                                        <input class="form-check-label" tabindex="3" id="rememberMe" name="rememberMe" type="checkbox" checked> Keep me signed in
                                    </#if>
                                </label>
                            </div>
                        </#if>
                        </div>
                        <div class="${properties.kcFormOptionsWrapperClass!}">
                            <#if realm.resetPasswordAllowed>
                                <span><a class="forgetPassword" tabindex="5" href="${url.loginResetCredentialsUrl}">${msg("doForgotPassword")}</a></span>
                            </#if>
                        </div>

                  </div>

                  <div id="kc-form-buttons" class="${properties.kcFormGroupClass!}">                
                      <input type="hidden" id="id-hidden-input" name="credentialId" <#if auth.selectedCredential?has_content>value="${auth.selectedCredential}"</#if>/>
                      
                      <input tabindex="4" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} signIn" name="login" id="kc-login" type="submit" value="${msg("doLogIn")}"/>
                  </div>
                  
				  <#--  <div id="kc-form-buttons" class="${properties.kcFormGroupClass!}">
                      <a tabindex="5" href="${url.registrationUrl}" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" name="register" id="kc-register" type="button" value="">New User? register</a>
                  </div>  -->
                  
            </form>
        </#if>
        </div>


    </div>
<p class="signOptionSeperation">or</p></div>
<p class="mobileOtp" onclick="fillAndSubmit('${auth.authenticationSelections[1].authExecId}')">Try Another Way</p>
			<form id="kc-select-credential-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">
            <div class="${properties.kcSelectAuthListClass!}">
                <#list auth.authenticationSelections as authenticationSelection>
                
<#--  <h1>id-------</h1>
  <h1>${authenticationSelection.authExecId}</h1>   -->
  <#--  <h1>${url.registrationUrl}</h1>     -->

                    <div class="${properties.kcSelectAuthListItemClass!}" onclick="fillAndSubmit('${authenticationSelection.authExecId}')">

                        <#--  <div class="${properties.kcSelectAuthListItemIconClass!}">
                            <i class="${properties['${authenticationSelection.iconCssClass}']!authenticationSelection.iconCssClass} ${properties.kcSelectAuthListItemIconPropertyClass!}"></i>
                        </div>  -->

                        <div class="${properties.kcSelectAuthListItemBodyClass!}">
                            <div class="${properties.kcSelectAuthListItemHeadingClass!} try-another-way-container">

                                <#--  <#if "${authenticationSelection.displayName}" == "es-attribute-username-password-form-display-name">  -->
                                <#--  ${msg('${authenticationSelection.displayName}')}  -->
                                <#--  <h1 class="try-anotherway-text">Username Password</h1>  -->
                                <#if "${authenticationSelection.displayName}" == "es-attribute-username-form-display-name">                                
                                <h1>Try Another Way</h1>
                                </#if>
                            </div>
                            <#--  <div class="${properties.kcSelectAuthListItemDescriptionClass!}">
                                ${msg('${authenticationSelection.helpText}')}
                            </div>  -->
                        </div>

                        <div class="${properties.kcSelectAuthListItemFillClass!}"></div>
                        <div class="${properties.kcSelectAuthListItemArrowClass!}">
                            <i class="${properties.kcSelectAuthListItemArrowIconClass!}"></i>
                        </div>
                    </div>

                </#list>
                <input type="hidden" id="authexec-hidden-input" name="authenticationExecution" />
            </div>
        </form> 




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
