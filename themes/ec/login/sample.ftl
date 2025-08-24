<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false; section>
    <#if section = "header" || section = "show-username">
        <script type="text/javascript">
            function fillAndSubmit(authExecId) {
                document.getElementById('authexec-hidden-input').value = authExecId;
                document.getElementById('kc-select-credential-form').submit();
            }
        </script>
        <#if section = "header">
             ${msg("loginAccountTitle")}
		    <p id="login-page-sub-title">don't have an account<a href="${url.registrationUrl}" class="signup-url">sign up</a></p>
        </#if>

</@layout.registrationLayout>

