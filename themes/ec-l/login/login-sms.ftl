<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('code'); section>
	<#if section = "header">
		${msg("smsAuthTitle",realm.displayName)}
	<#elseif section = "form">
		<form id="kc-sms-code-login-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post" onsubmit="event.preventDefault();">
			<div class="${properties.kcFormGroupClass!}">
				<div class="${properties.kcLabelWrapperClass!}">
					<label for="code" class="${properties.kcLabelClass!}">${msg("smsAuthLabel")}</label>
				</div>
				<div class="${properties.kcInputWrapperClass!}">
					<input type="text" id="code" name="code" class="${properties.kcInputClass!}" autofocus aria-invalid="<#if messagesPerField.existsError('code')>true</#if>"/>
					<#if messagesPerField.existsError('code')>
								<span id="input-error-code" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
										${kcSanitize(messagesPerField.get('code'))?no_esc}
								</span>
					</#if>
				</div>
			</div>
			<div class="${properties.kcFormGroupClass!} ${properties.kcFormSettingClass!}">
				<div id="kc-form-options" class="${properties.kcFormOptionsClass!}">
					<div class="${properties.kcFormOptionsWrapperClass!}">
						<span><a href="${url.loginUrl}">${kcSanitize(msg("backToLogin"))?no_esc}</a></span>
					</div>
				</div>
				<div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
					<input id="code-submit-btn" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" type="submit" value="${msg("doSubmit")}"/>
				</div>
				<input type="hidden" id="resend" name="resend" value="no" />
				<div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
					<input id="resend-btn" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!}" name="resend1" type="submit" value="Resend OTP"/>
				</div>
			</div>
		</form>
		<h1 id="timer" class="timer"></h1>
	<#elseif section = "info" >
		${msg("smsAuthInstruction")}
	</#if>
	
</@layout.registrationLayout>
<script>
		const submitBtn = document.getElementById('code-submit-btn');		
		const resendbtn = document.getElementById('resend-btn');
		const codeField = document.getElementById('code');
		const smsCodeForm = document.getElementById('kc-sms-code-login-form');
		const timer = document.getElementById('timer');
		
		submitBtn.addEventListener('click',function(){		
			codeField.setAttribute('required','');
			if(codeField.value)
			{
				smsCodeForm.submit();
			}
		});
			

		resendbtn.addEventListener('click',function(){
			document.getElementById("resend").value = "yes";
			smsCodeForm.submit();
			
		});


		function ResendBtnEnable()
		{
			resendbtn.style.display = 'block';
		}

		function HideTimer()
		{
			timer.style.display='none'
		}

		window.addEventListener("load", (event) => {
		console.log("page is fully loaded");
		resendbtn.style.display = 'none';
			var incomeTicker = 60;
			timer.style.display='block'
		var countdownInterval = window.setInterval(function() {
        if (incomeTicker > 1) {
            incomeTicker--;
            document.getElementById("timer").innerHTML = "Request again in: " + incomeTicker + " seconds";
        } else {
            clearInterval(countdownInterval); // Clear the interval when countdown reaches 0
			HideTimer(); // Hide the timer
            ResendBtnEnable(); // Enable the resend button
        }
    	}, 1000);
			<#--  setTimeout(ResendBtnEnable, 59000); 
			setTimeOut(HideTimer, 59000)  -->
		});
	
	</script>