$(function () {
    const setError = (id, msg) => $('#' + id).text(msg);
    $('#togglePassword').on('click', function () { const f = $('#password'), show = f.attr('type') === 'password'; f.attr('type', show ? 'text' : 'password'); $(this).text(show ? 'Hide' : 'Show'); });
    $('#password').on('input', function () { const v = $(this).val(); let score = 0; if (v.length >= 8) score++; if (/[A-Z]/.test(v) && /[a-z]/.test(v)) score++; if (/[0-9]/.test(v)) score++; if (/[^A-Za-z0-9]/.test(v)) score++; $('#strengthBar').css('width', (score * 25) + '%').attr('class', score < 2 ? 'weak' : score < 4 ? 'medium' : 'strong'); $('#passwordHint').text(score >= 4 ? 'Strong password' : score >= 2 ? 'Good start — make it stronger' : 'Use 8+ characters with a mix of letters and numbers.'); });
    $('#registerForm').on('submit', function (e) {
        let ok = true; $('.field-error').text(''); const name = $('#name').val().trim(), email = $('#email').val().trim(), mobile = $('#mobile').val().trim(), pass = $('#password').val(), confirm = $('#confirmPassword').val();
        if (name.length < 2) { setError('nameError', 'Please enter your full name.'); ok = false; }
        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) { setError('emailError', 'Enter a valid email address.'); ok = false; }
        if (!/^\d{10}$/.test(mobile)) { setError('mobileError', 'Enter a 10-digit mobile number.'); ok = false; }
        if (pass.length < 8) { setError('passwordError', 'Password must be at least 8 characters.'); ok = false; }
        if (pass !== confirm) { setError('confirmError', 'Passwords do not match.'); ok = false; }
        if (!$('#terms').is(':checked')) { setError('termsError', 'Please accept the confirmation to continue.'); ok = false; }
        if (!ok) e.preventDefault();
    });
    $('#courseSearch').on('input', function () { const q = $(this).val().toLowerCase(); $('.course-card').each(function () { $(this).toggle($(this).text().toLowerCase().includes(q)); }); });
});