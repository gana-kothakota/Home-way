$(document).ready(function(){
    $('#click').click(function(){
        let username = $('#name-u').val();
        let fullname = $('#name-f').val();
        let email = $('#email').val();
        let phone = $('#phone').val();
        let alt_phone = $('#alt_phone').val();
        let password = $("#pass").val();
        let secondpassword = $("#cpass").val();
        let address = $("#address").val();
        let role = $('#role').val();
        var regx1 = /^(\+91)?([6-9][0-9]{9})$/;
        var regx2 = /^([a-zA-Z0-9]+)@gmail.com$/;
        var regx3 = /^((?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[\W]).{6,20})$/;

        // Hide all error messages
        $("#p1").css("visibility", "hidden");
        $("#p2").css("visibility", "hidden");
        $("#p3").css("visibility", "hidden");
        $("#p4").css("visibility", "hidden");
        $("#p5").css("visibility", "hidden");
        $("#p6").css("visibility", "hidden");
        $("#p7").css("visibility", "hidden");
        $("#p8").css("visibility", "hidden");
        $("#p9").css("visibility", "hidden");

        // Validate input fields
        if (username.trim() == "") {
            $("#p1").css("visibility", "visible");
        } else if (fullname.trim() == "") {
            $("#p2").css("visibility", "visible");
        } else if (!regx2.test(email)) {
            $("#p3").css("visibility", "visible");
        } else if (!regx1.test(phone)) {
            $("#p4").css("visibility", "visible");
        } else if (!regx1.test(alt_phone)) {
            $("#p5").css("visibility", "visible");
        } else if (!regx3.test(password)) {
            $("#p6").css("visibility", "visible");
        } else if (password != secondpassword) {
            $("#p7").css("visibility", "visible");
        } else if (address.trim() == "") {
            $("#p8").css("visibility", "visible");
        } else {
            // Submit the form via AJAX
            $.ajax({
                url: "../views/registration_obj.cfm",
                type: "GET",
                data: {
                    "username": username,
                    "fullname": fullname,
                    "email": email,
                    "phone": phone,
                    "alt_phone": alt_phone,
                    "password": password,
                    "address": address,
                    "role": role,
                },
                dataType: "json",
                success: function(response){
                    console.log(response);
                    if(response ==true) {
                        alert("You have successfully registered ");
                        window.location.href = "../views/login_form.cfm";
                    } else {
                        alert("registration Not success");
                    }
                }
            });
        }
    });
});


