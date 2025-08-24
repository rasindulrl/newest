# Keycloak Stepper Registration Theme

This theme implements a 3-step registration process for Keycloak with OTP verification.

## Features

1. **Step 1**: Enter mobile number or email
2. **Step 2**: Enter OTP sent to mobile/email
3. **Step 3**: Complete registration with remaining fields

## Installation

1. Copy the theme files to your Keycloak themes directory
2. Enable the theme in Keycloak Admin Console:
   - Go to Realm Settings > Themes
   - Set "Login Theme" to "ec"

## Customization

### Image Replacement

- **Background Image**: Replace `themes/ec/login/resources/img/ec-background.png`
- **Logo**: Replace `themes/ec/login/resources/img/logo-light.png`

### Color Customization

The theme uses the following color scheme:
- Primary Color: #2C60DC (Blue)
- Success Color: #4CB847 (Green)
- Error Color: #B84747 (Red)
- Text Color: #0057A4 (Dark Blue)

To change colors, modify the CSS variables in `themes/ec/login/resources/css/styles.css`.

## Keycloak Configuration

To use this theme with OTP verification, you need to configure the following in Keycloak:

### 1. Configure SMS Provider (if using SMS OTP)

If you're using SMS for OTP delivery, configure your SMS provider in Keycloak:
- Go to Realm Settings > OTP Policy
- Configure your SMS provider settings

### 2. Configure User Registration Flow

1. Go to Authentication > Flows
2. Copy the "Registration" flow to create a custom flow
3. Add OTP verification step to the flow:
   - Add "OTP Form" execution after "Registration User Creation"
   - Set "OTP Form" to "REQUIRED"

### 3. Configure Registration Form

The registration form includes the following fields:
- Title (dropdown)
- First Name
- Last Name
- Nationality (Sri Lankan/Other)
- Mobile Number
- Email
- NIC/Passport Number
- Password
- Password Confirmation

### 4. Custom User Attributes

The theme uses the following custom user attributes:
- `title`: User's title
- `nationality`: User's nationality
- `mobile_number`: User's mobile number
- `nic_or_passport`: Indicates if user provided NIC or Passport
- `nic_number`: User's NIC number
- `passport_number`: User's passport number

Make sure these attributes are configured in your Keycloak realm:
1. Go to User Federation > User Attributes
2. Add the custom attributes if they don't exist

### 5. Theme Configuration

To use this theme:
1. Go to Realm Settings > Themes
2. Set "Login Theme" to "ec"
3. The stepper registration form will be used automatically

## Mobile Responsiveness

The theme is fully responsive and works on mobile devices. The stepper UI adapts to different screen sizes:
- On mobile devices, the stepper labels become smaller
- OTP input fields are optimized for touch input
- Form fields stack vertically on small screens

## OTP Implementation

The current implementation includes a demo OTP flow. To implement real OTP functionality:

1. Modify the `sendOTP()` function in `themes/ec/login/resources/js/script.js` to send an AJAX request to your backend
2. Implement OTP generation and verification in your backend
3. Modify the `verifyOTP()` function to verify the OTP with your backend

Example backend integration:
```javascript
// In sendOTP() function
fetch('/api/send-otp', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json'
    },
    body: JSON.stringify({ mobileOrEmail: mobileOrEmail })
})
.then(response => response.json())
.then(data => {
    if (data.success) {
        showStep(2);
        startTimer();
    } else {
        alert('Failed to send OTP');
    }
});
```

## Troubleshooting

### Common Issues

1. **CSS not loading**: Make sure the theme files are in the correct directory and Keycloak has been restarted
2. **JavaScript errors**: Check browser console for errors and ensure all required files are present
3. **Form validation not working**: Verify that the JavaScript functions are properly implemented

### Browser Compatibility

The theme has been tested on:
- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)
- Mobile browsers (iOS Safari, Android Chrome)

## Customization

### Adding New Fields

To add new fields to the registration form:
1. Add the field HTML to `register.ftl`
2. Add corresponding CSS styles if needed
3. Update the `completeRegistration()` function to handle the new field
4. Add form validation in JavaScript if required

### Modifying Steps

To modify the stepper steps:
1. Update the HTML structure in `register.ftl`
2. Update the CSS styles for the stepper
3. Modify the JavaScript functions to handle navigation between steps

## Support

For issues with this theme, please contact your development team or refer to Keycloak documentation.