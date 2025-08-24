// alert('Hello test from Hiruna!');


//import bootstrap 5
document.writeln('<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">');
document.writeln('<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>');
document.writeln('<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></script>')
//import jquery
document.writeln('<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>');

window.onload = function () {
    
    $('#back_button').click(function(){

		window.history.back();
	})

    // Password display/hidden

    $("#visibilityIcon").click(function(){
        const type = password.getAttribute("type") === "password" ? "text" : "password";
        password.setAttribute("type", type);
        
        
        this.classList.toggle("fa-eye-slash");
    })

    $("#visibilityIconConfirm").click(function(){
        const type = passwordConfirm.getAttribute("type") === "password" ? "text" : "password";
        passwordConfirm.setAttribute("type", type);
        this.classList.toggle("fa-eye-slash");
    })


    $('#kc-register-form').submit(function (event) {
        event.preventDefault();

        var errorFirstname = true,errorLastname = true,errorEmail = true,errorMobileNumber = true, errorNic = true,errorPassport = true,errorpassword = true,errorpasswordconfirm = true;;


        $("#input-error-mobile_number").remove();
        $("#input-error-firstName").remove();
        $("#input-error-lastname").remove();
        $("#input-error-email").remove();
        $("#input-error-nic_number").remove();
        $("#input-error-password").remove();
        $("#input-error-password-confirm").remove();
       

        // check firstname,lastname,email
        
        var firstName = $('#firstName').val();                     
        var lastName = $('#lastName').val();
        var email = $('#email').val();
        var password = $('#password').val();
        var passwordConfirm = $('#passwordConfirm').val();

        

        if(!password){
            var msg = '<span id="input-error-password" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please specify a password</span>';
            $(msg).insertAfter('#password'); 
            errorpasswordconfirm = true;
            
        }
        else{
            errorpasswordconfirm = false;
        }
        if(!passwordConfirm){
            var msg = '<span id="input-error-password-confirm" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please re-enter the password</span>';
            $(msg).insertAfter('#passwordConfirm'); 
            errorpassword = true;
            
        }
        else{
            errorpassword = false;
        }
        if(!firstName){
            var msg = '<span id="input-error-firstName" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter First Name</span>';
            $(msg).insertAfter('#firstName'); 
            errorFirstname = true;
            
        }
        else{
            errorFirstname = false;
        }

         if(!lastName){
            var msg = '<span id="input-error-lastname" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Last Name</span>';
            $(msg).insertAfter('#lastName'); 
            errorLastname = true;
        }
        else{
            errorLastname = false;
        }

        if(!email)
        {
            var msg = '<span id="input-error-email" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Email</span>';
            $(msg).insertAfter('#email'); 
            errorEmail = true;
        }
        else{
            errorEmail = false;
        }
        
        
            //check mobile number

            if(document.getElementById('srilankan').selected){
                var mobile_number = $("#mobile_number").val();
            
                if (!mobile_number) {
                    var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Mobile number</span>';
                    $(msg).insertAfter('#mobile_number');
                    errorMobileNumber = true;
                } else if (mobile_number && !isNumeric(mobile_number)) {
                    var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Mobile number</span>';
                    $(msg).insertAfter('#mobile_number');
                    errorMobileNumber = true;
                } else if (mobile_number && isNumeric(mobile_number) && mobile_number.length != 9) {
                    var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Mobile number should contain 9 numbers</span>';
                    $(msg).insertAfter('#mobile_number');
                    errorMobileNumber = true;
                } else if (mobile_number && isNumeric(mobile_number) && mobile_number.length == 9) {                       
                    errorMobileNumber = false;
                    
                }
                else {
                            var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Mobile number</span>';
                            $(msg).insertAfter('#user.attributes.mobile_number');
                            errorMobileNumber = true;
                    }                                   
            }

            else{
                // document.getElementById('mobile_number').removeAttribute('required');  
                var mobile_number = $("#mobile_number").val();
                if (!mobile_number) {
                    var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Mobile number</span>';
                    $(msg).insertAfter('#mobile_number');
                    errorMobileNumber = true;
                }
                else if (mobile_number && !isNumeric(mobile_number)) {
                    var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Mobile number</span>';
                    $(msg).insertAfter('#mobile_number');
                    errorMobileNumber = true;
                }
                else   {               
                errorMobileNumber = false;
                }
            }


            
        if(document.getElementById('nic').checked){

        $("#input-error-nic_number").remove();
        $("#input-error-nic").remove();
        var nicnumber = $("#nic_number").val();
        
        if(nicnumber == ''){
            var msg = '<span id="input-error-nic_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter NIC Number</span>';
            $(msg).insertAfter('#nic_number');
            errorNic = true;
        }
        else if (nicnumber && nicnumber.length == 12 && isNumeric(nicnumber)) {
            errorNic = false;
        } else if (nicnumber && nicnumber.length == 10 && !isNumeric(nicnumber) && isNumeric(nicnumber.substr(0, 9)) && (nicnumber.charAt(9) == 'V' || nicnumber.charAt(9) == 'X')) {
            errorNic = false;
        }else if(nicnumber && nicnumber.length == 10 && !isNumeric(nicnumber) && isNumeric(nicnumber.substr(0, 9)) && (nicnumber.charAt(9) == 'v'))
        {
            // nicnumber = nicnumber.substr(0, 9) + nicnumber.charAt(9).toUpperCase();
            // event.currentTarget.submit();
            // alert(nicnumber)
            $("#input-error-nic_number").remove();
            $("#input-error-nic").remove();
            var msg = '<span id="input-error-nic" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Capital \'V\'</span>';
            $(msg).insertAfter('#nic_number');
            errorNic = true;
        }
        else if(nicnumber && nicnumber.length == 10 && !isNumeric(nicnumber) && isNumeric(nicnumber.substr(0, 9)) && (nicnumber.charAt(9) == 'x'))
        {

            // nicnumber = nicnumber.substr(0, 9) + nicnumber.charAt(9).toUpperCase();
            // event.currentTarget.submit();

            $("#input-error-nic_number").remove();
            $("#input-error-nic").remove();
            var msg = '<span id="input-error-nic" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Capital \'X\'</span>';
            $(msg).insertAfter('#nic_number');
            errorNic = true;
        }

        else {
            $("#input-error-nic_number").remove();
            $("#input-error-nic").remove();
            var msg = '<span id="input-error-nic_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid NIC number</span>';
            $(msg).insertAfter('#nic_number');
            errorNic = true;
        }
    }
    
    else(document.getElementById('passport').checked)
    {
        $("#input-error-passport_number").remove();
        
        var passport_number = $("#passport_number").val();
        
        if(passport_number == ''){
            var msg = '<span id="input-error-passport_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Passport Number</span>';
            $(msg).insertAfter('#passport_number');
            errorPassport = true;
        }
        else{
            errorPassport = false;
        }

    }


    if(document.getElementById('nic').checked){

    if(!errorEmail && !errorFirstname && !errorLastname && !errorNic && !errorMobileNumber && !errorpassword && !errorpasswordconfirm){
        event.currentTarget.submit();
    }
    }
    else{
        if(!errorEmail && !errorFirstname && !errorLastname && !errorPassport && !errorMobileNumber && !errorpassword && !errorpasswordconfirm){
            event.currentTarget.submit();
        } 
    }
    
});


// 



    




    function isNumeric(n) {

        if(!/^[0-9]+$/.test(n)){
            return false
          }
        else{
            return true
        }

    }




    


    // Onchange input field error handle
    

    $("#firstName").keyup(function() {
        if(!$("#firstName").val())
        {
            $("#input-error-firstName").remove();
            var msg = '<span id="input-error-firstName" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter First Name</span>';
                $(msg).insertAfter('#firstName'); 
        }
        else
        $("#input-error-firstName").remove();        
    })

    $("#lastName").keyup(function() {
        if(!$("#lastName").val())
        {
            $("#input-error-lastname").remove();
            var msg = '<span id="input-error-lastname" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Last Name</span>';
                $(msg).insertAfter('#lastName'); 
        }
        else
        $("#input-error-lastname").remove();        
    })


    $("#mobile_number").keyup(function() {
        if(!$("#mobile_number").val())
        {
            $("#input-error-mobile_number").remove();
            var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Mobile number</span>';
                $(msg).insertAfter('#mobile_number'); 
        }
        else{
            // var inputVal = $(this).val();
            // var mobile = /^[0-9]+$/
            // if(!mobile.test(inputVal))
            // {
            //     $("#input-error-mobile_number").remove();
            // var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Valid Mobile Number</span>';
            //     $(msg).insertAfter('#mobile_number'); 
            // }
            // else
            $("#input-error-mobile_number").remove();     

        }  
    })

    $("#email").keyup(function() {
        if(!$("#email").val())
        {
            $("#input-error-email").remove();
            var msg = '<span id="input-error-email" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please Enter Email</span>';
                $(msg).insertAfter('#email'); 
        }
        else
        {
         
        var inputVal = $(this).val();
        var emailReg = /^([\w-\.]+@([\w-]+\.)+[\w-]{2,8})?$/;
        if(!emailReg.test(inputVal)) {
            $("#input-error-email").remove();
            var msg = '<span id="input-error-email" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Email Format</span>';
                $(msg).insertAfter('#email'); 
        }
        else{
            $("#input-error-email").remove();
        }
         
        }      
    })


    $('.sign-up-password').keyup(function() {
        $('input-error-password').remove();
        var inputVal = $(this).val();
        var passwordCharac = /^(?=.*[0-9])(?=.*[!@#$%^&*])[a-zA-Z0-9!@#$%^&*]{8,15}$/;
    

        if(!passwordCharac.test(inputVal)) {
            $("#input-error-password").remove();
            var msg = '<span id="input-error-password" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Password should be 8 to 15 characters which contain at least one numeric digit, one special character and one text character</span>';
                $(msg).insertAfter('.sign-up-password');

        }
        else{
            $("#input-error-password").remove();
        }

     });


     $('.sign-up-password-confirm').keyup(function() {
         if(!$("#passwordConfirm").val())
        {
            $("#input-error-password-confirm").remove();
            var msg = '<span id="input-error-password-confirm" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Please re-enter password</span>';
                $(msg).insertAfter('#password-confirm'); 
        }
        else
        $("#input-error-password-confirm").remove();  

     });


     $("#nic_number").keyup(function() {

        if(!$("#nic_number").val())
        {
            $("#input-error-nic_number").remove();
            var msg = '<span id="input-error-nic_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter NIC Number</span>';
                $(msg).insertAfter('#nic_number'); 
        }
        else {
         

            $('#nic_number').val($('#nic_number').val().toUpperCase());                      
            
            $("#input-error-nic_number").remove();   
                    
            }

    })

    $("#passport_number").keyup(function() {

        if(!$("#passport_number").val())
        {
            $("#input-error-passport_number").remove();
            var msg = '<span id="input-error-passport_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Passport Number</span>';
                $(msg).insertAfter('#passport_number'); 
        }
        else {
         

            // $('#passport_number').val($('#passport_number').val().toUpperCase());                      
             $('#passport_number').val($('#passport_number').val().toUpperCase()); 
            $("#input-error-passport_number").remove();   
                    
            }

    })




   
   
    

    // Hidden passport field

    const passportfield = document.getElementById('passportField');
    const nicField = document.getElementById('nicField');

    const inputNic = document.getElementById('nic_number');
    const inputPassport  = document.getElementById('passport_number');
    
    function handleRadioClick() {
    if (document.getElementById('passport').checked) {
        
        passportfield.style.display = 'block';
        
        nicField.style.display = 'none';
        inputNic.removeAttribute('required');
        // inputPassport.setAttribute('required','');
		inputNic.value = '';

        $("#passport_number").keyup(function() {
            if(!$("#passport_number").val())
            {
                $("#input-error-passport_number").remove();
                var msg = '<span id="input-error-passport_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Passport Number</span>';
                    $(msg).insertAfter('#passport_number'); 
            }
            else
            $("#input-error-passport_number").remove();        
        })

        
    } else {

        passportfield.style.display = 'none';
        nicField.style.display = 'block';

        // inputNic.setAttribute('required','');
        inputPassport.removeAttribute('required');
		inputPassport.value = '';
    }
    }

    

    const radioButtons = document.querySelectorAll('input[name="user.attributes.nic_or_passport"]');
    radioButtons.forEach(radio => {
    radio.addEventListener('click', handleRadioClick);
    });


     //   display mobile field according to selection

     const nationType = document.getElementById('user.attributes.nationality');
     const nationTypeCol = document.getElementById('mobiletypecolumn');
     const mobileNumField = document.getElementById('mobile_number');
     const mobile_number_label = document.getElementById('mobile_number_label');
     const mobile_filed = document.getElementById('mobile_filed');
     const localnumcode = document.getElementById('localmobilecode');
     nationType.addEventListener('change', function handleChange(event){
       if(event.target.value == 'local'){
            // mobileNumField.style.display='block';
            // mobile_number_label.style.display='block';
            // mobile_filed.style.display = 'block';
            localnumcode.style.display = 'block'
            nationTypeCol.style.display = 'block';
            document.getElementById('nic').checked = true;
            document.getElementById('passport').checked = false;
            document.getElementById('nic').style.display='block';
            document.getElementById('nic-label').style.display='block';
            document.getElementById('nic-radio-col').style.display='block';            
            passportfield.style.display = 'none';
            nicField.style.display = 'block'
            // inputNic.setAttribute('required','');
            inputPassport.removeAttribute('required');
            inputPassport.value = '';
           
       }
       else{
        
        //    mobileNumField.style.display='none';
        //    mobile_filed.style.display = 'none';
        //    mobileNumField.removeAttribute('required');
           mobileNumField.value = '';
           nationTypeCol.style.display = 'none';
           localnumcode.style.display = 'none'
        //    mobile_number_label.style.display='none';
           document.getElementById('passport').checked = true;
           document.getElementById('nic').checked = false;
           document.getElementById('nic').style.display='none';
           document.getElementById('nic-label').style.display='none';
           passportfield.style.display = 'block';
           nicField.style.display = 'none';
           inputNic.removeAttribute('required');
        //    inputPassport.setAttribute('required','');
           inputNic.value = '';

           
           


        }
   })

	$('#back_button').click(function(){

		window.history.back();
	})
	
   
    //
    
    // const nicRadio = document.getElementById('nic').value;
    // const passportRadio = document.getElementById('passport').value;
    

    // if(nicRadio == 'nic' || nicRadio == ''){
    //     document.getElementById('nic').checked = true
    // }
    // else{
    //     document.getElementById('passport').checked = true
    // }
    
    

    // display send otp page message

    const el = document.getElementById('mobileType');
      const otpInput = document.getElementById('otp-send-row');
      const otpBtn = document.getElementById('otpButton');
      const otherNumPara = document.getElementById('appointmentInputInfo');
      el.addEventListener('change', function handleChange(event) {
         if (event.target.value === 'LOCAL') {
            otpInput.style.display = 'block';
            otpBtn.style.display = 'block';
            otherNumPara.style.display = 'none';

            
         } else {
            otpInput.style.display = 'none';
            otpBtn.style.display = 'none';
            otherNumPara.style.display = 'block';
         }
      });


    // console.log(auth.authenticationSelections)
    // $("#username").keyup(function () {
    //     $("#input-error-username").remove();
    // });
    //
    // $("#mobile_number").keyup(function () {
    //     $("#input-error-mobile_number").remove();
    // });
    //
    // $('#kc-register-form').submit(function (event) {
    //     event.preventDefault();
    //
    //     $("#input-error-username").remove();
    //     $("#input-error-mobile_number").remove();
    //
    //     //check mobile number
    //     var mobile_number = $("#mobile_number").val();
    //
    //     if (!mobile_number) {
    //         var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Enter Mobile number</span>';
    //         $(msg).insertAfter('#mobile_number');
    //     } else if (mobile_number && !isNumeric(mobile_number)) {
    //         var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Mobile number</span>';
    //         $(msg).insertAfter('#mobile_number');
    //     } else if (mobile_number && isNumeric(mobile_number) && mobile_number.length != 9) {
    //         var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Mobile number should contain 9 numbers</span>';
    //         $(msg).insertAfter('#mobile_number');
    //     } else if (mobile_number && isNumeric(mobile_number) && mobile_number.length == 9) {
    //         //check username
    //         var username = $("#username").val();
    //         if (username && username.length == 12 && isNumeric(username)) {
    //             event.currentTarget.submit();
    //         } else if (username && username.length == 10 && !isNumeric(username) && isNumeric(username.substr(0, 9)) && (username.charAt(9) == 'v' || username.charAt(9) == 'V' || username.charAt(9) == 'x' || username.charAt(9) == 'X')) {
    //             event.currentTarget.submit();
    //         } else {
    //             var msg = '<span id="input-error-username" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid NIC number</span>';
    //             $(msg).insertAfter('#username');
    //         }
    //     } else {
    //         var msg = '<span id="input-error-mobile_number" class="pf-c-form__helper-text pf-m-error required kc-feedback-text" aria-live="polite">Invalid Mobile number</span>';
    //         $(msg).insertAfter('#user.attributes.mobile_number');
    //     }
    //
    // });
    //
    // function isNumeric(n) {
    //     return !isNaN(parseFloat(n)) && isFinite(n);
    // }

   

    
// Stepper functionality
document.addEventListener('DOMContentLoaded', function() {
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
    window.showStep = function(stepNumber) {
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
    };
    
    // Function to send OTP
    window.sendOTP = function() {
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
    };
    
    // Function to verify OTP
    window.verifyOTP = function() {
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
    };
    
    // Function to resend OTP
    window.resendOTP = function() {
        // In a real implementation, you would send an AJAX request to your backend
        // to resend the OTP
        console.log('Resending OTP');
        
        // Restart timer
        startTimer();
    };
    
    // Timer for resend OTP
    let timerInterval;
    window.startTimer = function() {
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
    };
    
    // Function to complete registration
    window.completeRegistration = function() {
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
    };
    
    // Initialize the form
    // Set initial state for NIC/Passport fields
    toggleIdFields();
    
    // Add event listener for nationality change
    if (document.getElementById('nationalitySelect')) {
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
    }
    
    // Add event listeners for NIC/Passport radio buttons
    if (document.getElementById('nic')) {
        document.getElementById('nic').addEventListener('change', toggleIdFields);
    }
    if (document.getElementById('passport')) {
        document.getElementById('passport').addEventListener('change', toggleIdFields);
    }
});

function toggleIdFields() {
    const nicElement = document.getElementById('nic');
    const passportElement = document.getElementById('passport');
    const nationalityElement = document.getElementById('nationalitySelect');
    const nicFieldElement = document.getElementById('nicField');
    const passportFieldElement = document.getElementById('passportField');
    
    if (!nicElement || !passportElement || !nationalityElement || !nicFieldElement || !passportFieldElement) {
        return;
    }
    
    const isNicSelected = nicElement.checked;
    const isForeign = nationalityElement.value === 'foreign';
    
    if (isNicSelected && !isForeign) {
        nicFieldElement.style.display = 'block';
        passportFieldElement.style.display = 'none';
    } else {
        nicFieldElement.style.display = 'none';
        passportFieldElement.style.display = 'block';
    }
    
    // For foreign nationals, only show passport
    if (isForeign) {
        nicFieldElement.style.display = 'none';
        passportFieldElement.style.display = 'block';
    }
}
};
