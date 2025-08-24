<#import "template.ftl" as layout>

<style>
    .loginContainer{
        padding:35px!important
    }
</style>



<@layout.registrationLayout displayInfo=true displayMessage=!messagesPerField.existsError('username'); section>
    <#if section = "header">
        <div class="row">
            <div class="col-lg-3 col-md-3 col-3">
                <img class="forgotpasswordIcon" src="${url.resourcesPath}/img/forgot-password.svg">
            </div>
            <div class="col-lg-9 col-md-9 col-9">
                <h4 class="textBold forgotPassTitle">Forgot Password</h4>
                <p class="forgotPassInfo">Please enter registered Email address to reset the password.</p>
            </div>
        </div>
        <#--  popup  -->

        <#--  <div class="email-sent-popup popup-box">
            <h2 class="email-sent">Reset Your Password: Check Your Email for Instructions</h2>
            <div>                
                <button class="pop-up-close-button">Back to Login</button>
                <button class="pop-up-close">X</button>
          </div>
        </div>  -->

    <#elseif section = "form">
        <form id="kc-reset-password-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">
            <div class="${properties.kcFormGroupClass!}" class="email-enter-reset">
                <div class="${properties.kcLabelWrapperClass!}">
                    <label for="username" class="${properties.kcLabelClass!} form-label">Email address</label>
                </div>
                <div class="${properties.kcInputWrapperClass!}">
                    <input type="text" id="username" name="username" class="${properties.kcInputClass!} form-control input-fields" autofocus value="${(auth.attemptedUsername!'')}" aria-invalid="<#if messagesPerField.existsError('username')>true</#if>"/>
                    <div class="inputToolEmail"><img src="${url.resourcesPath}/img/info-icon.svg" alt="info icon"><p>Please enter registered Email address to reset the password.</p></div>
                     
                    <#if messagesPerField.existsError('email')>
                        <span id="input-error-email" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.get('email'))?no_esc}
                        </span>
                    </#if>
                </div>
            </div>
            <div class="${properties.kcFormGroupClass!} ${properties.kcFormSettingClass!}">
                <#--  <div id="kc-form-options" class="${properties.kcFormOptionsClass!}">
                    <div class="${properties.kcFormOptionsWrapperClass!}">
                        <span><a href="${url.loginUrl}">${kcSanitize(msg("backToLogin"))?no_esc}</a></span>
                    </div>
                </div>  -->

                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!} forgot-password" type="submit" value="${msg("doSubmit")}"/>
                </div>
            </div>
        </form>
    <#--  <#elseif section = "info" >
        <#if realm.duplicateEmailsAllowed>
            ${msg("emailInstructionUsername")}
        <#else>
            ${msg("emailInstruction")}
        </#if>  -->
    </#if>

    
    
  

</@layout.registrationLayout>
  <script>
    
    var error = true;
    var popupbox = document.querySelector('.popup-box');
    var closebtn= document.querySelector('.pop-up-close-button');
    var close = document.querySelector('.pop-up-close');

    $('#kc-reset-password-form').submit(function (event) { 
    
        event.preventDefault();
        $("#input-error-username").remove(); 

        var email = $('#username').val();
       

        if(!email){
            var msg = '<span id="input-error-username" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Email Address</span>';
            $(msg).insertAfter('#username'); 
        }
        
       
       if(!error){
    
        event.currentTarget.submit();      
        
       

       }

        


    });


    $("#username").keyup(function() {
        if(!$("#username").val())
        {
            $("#input-error-username").remove();
            var msg = '<span id="input-error-username" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Email</span>';
            $(msg).insertAfter('#username'); 
            error = true;
        }
        else
        {
         
        var inputVal = $(this).val();
        var emailReg = /^([\w-\.]+@([\w-]+\.)+[\w-]{2,8})?$/;
        if(!emailReg.test(inputVal)) {
            $("#input-error-username").remove();
            var msg = '<span id="input-error-username" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Email Format</span>';
                $(msg).insertAfter('#username'); 
                error = true;

        }
        else{
            $("#input-error-username").remove();  
            error = false;     
            

        }
         
        }      
    })





</script>