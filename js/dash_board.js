
function update_details(userId) {
    console.log("function called");
    console.log(userId);
    $.ajax({ 
        url: "../views/update_table.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
            new DataTable('#example');

        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    })
}



function edit_value(user_id) {
    $.ajax({ 
        url: "../views/model_box.cfm",
        type: "GET",
        data: { user_id: user_id },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
            new DataTable('#example');

        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    });
}



function request_details(userId) {
    console.log("function called");
    console.log(userId);
    $.ajax({ 
        url: "../views/request_table.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
            new DataTable('#example');
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    });
}


function modify(property_id) {
    console.log(property_id);
    console.log("clicked");
    // Collect form data
        let name = $('#name_p').val();
        let type = $('#type').val();
        let rent = $('#rent').val();
        let facility = $('#facility').val();
        let vacant = $('#vacant').val();
        let only = $("#only").val();
        let city = $("#city").val();
        let state = $("#State").val();
        let address = $('#address').val();
        console.log(property_id)
        let formData = new FormData();
        formData.append('uploadfile', $("#file")[0].files[0]);
        formData.append('name', name);
        formData.append('type', type);
        formData.append('rent', rent);
        formData.append('facility', facility);
        formData.append('vacant', vacant);
        formData.append('only', only);
        formData.append('city', city);
        formData.append('state', state);
        formData.append('address', address);
        formData.append('property_id', property_id);
        
         // Make AJAX request
        $.ajax({
            url: "../views/modify_information.cfm",
            type: "POST",
            data: formData,
            processData: false,
            contentType: false,
            dataType: "json",
            success: function(response) {
                console.log(response);
                if (response.success === true) {
                    alert("update success");
                } else {
                    alert("Not success");
                }
            },
            error: function(xhr, status, error) {
                // console.error("Error:", status, error);
                console.log("error")
            }
        }).done(function() {
        location.reload();
         });

}

function delete_value(booking_id) {

    console.log(booking_id)
     $.ajax({ 
        url: "../views/delete_request.cfm",
        type: "GET",
        data: { user_id:booking_id},
        success: function(response) {
             alert("delete-success")
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    }).done(function() {
        location.reload();
         });
}

function Accept_value(userId) {

    console.log("function called");
    console.log(userId);
    $.ajax({ 
        url: "../views/accept_request.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            alert("Request Accepted")
            // console.log(response);
            // $('#main').html(response);
            // new DataTable('#example');
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    }).done(function() {
        location.reload();
         });
}

function comments(userId){

      console.log(userId)
      $.ajax({ 
        url: "../views/owner_comment.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
            new DataTable('#example');

        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    });
}



 function logout(){
    $.ajax({ 
        url:"../views/logout_obj.cfm",
        type:"GET",
       success:function(response){
             // alert("logout Done")
              window.location.href="../index.cfm"          
              //console.log(response);
               // $('#exampleModal').html(response);
               // $('#exampleModal').modal('show');

            },
            error:function(response){
                alert("fail")
                //console.log(response);
             }
})
 
 }

function tenant(userId){
console.log("function called");
    console.log(userId);
    $.ajax({ 
        url: "../views/tenat_booking.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
            new DataTable('#example');
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    });
 }

function replay(propertyId, commentId) {
    let replayValue = $('#replay_' + propertyId + '_' + commentId).val();
    console.log(replayValue);
    console.log(propertyId, commentId);
    
    $.ajax({ 
        url: "../views/reply.cfm",
        type: "GET",
        data: {
            property_id: propertyId,
            comment_id: commentId,
            replay: replayValue
        },
        success: function(response) {
            alert("Reply sent");
        },
        error: function(response) {
            alert("Failed to send reply");
        }
    }).done(function() {
        location.reload();
         });
}

function add(userId) {
    console.log("clicked")
     console.log(userId);
    $.ajax({ 
        url: "../views/Add_property.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
            // new DataTable('#example');
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    });
}


function Add_property(){
var id = $('#id').val();
        
        console.log("click");
        console.log(id);
        
        // Collect form data
        let name = $('#name_p').val();
        let type = $('#type').val();
        let rent = $('#rent').val();
        let facility = $('#facility').val();
        let vacant = $('#vacant').val();
        let only = $("#only").val();
        let city = $("#city").val();
        let state = $("#State").val();
        let address = $('#address').val();
        let roleId = $('#id').val();

        console.log("----> ", typeof(roleId));
        console.log("----> ", roleId);
        
        // Create FormData object
        let formData = new FormData();
        formData.append('uploadfile', $("#file")[0].files[0]);
        formData.append('name', name);
        formData.append('type', type);
        formData.append('rent', rent);
        formData.append('facility', facility);
        formData.append('vacant', vacant);
        formData.append('only', only);
        formData.append('city', city);
        formData.append('state', state);
        formData.append('address', address);
        formData.append('roleId', id); // Append the id
        
        // Debug: Check form data
        console.log(formData);
        
        // Make AJAX request
        $.ajax({
            url: "../views/property_obj.cfm",
            type: "POST",
            data: formData,
            processData: false,
            contentType: false,
            dataType: "json",
            success: function(response) {
                console.log(response);
                if (response.success === true) {
                    alert("Property posted successfully");
                } else {
                    alert("Not success");
                }
            },
            error: function(xhr, status, error) {
                // console.error("Error:", status, error);
                console.log("error")
            }
        }).done(function() {
        location.reload(); });

}


function tenant_details(userId){
    console.log("clicked")
     console.log("clicked")
     console.log(userId);
    $.ajax({ 
        url: "../views/tenant_details.cfm",
        type: "GET",
        data: { user_id: userId },
        success: function(response) {
            // alert("success")
            // console.log(response);
            $('#main').html(response);
             new DataTable('#example');
            
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    });
}


function delete_tanent(request_id){
    console.log(request_id)
     $.ajax({ 
        url: "../views/delete_tenant.cfm",
        type: "GET",
        data: { user_id:request_id},
        success: function(response) {
             alert("delete-success")
        },
        error: function(response) {
            alert("fail");
            // console.log(response);
        }
    }).done(function() {
        location.reload();
         });
}

// $(document).ready(function() {
//     $('#click').click(function(event) {
//         event.preventDefault(); // Prevent the default form submission

//         var id = $('#id').val();
        
//         console.log("click");
//         console.log(id);
        
//         // Collect form data
//         let name = $('#name_p').val();
//         let type = $('#type').val();
//         let rent = $('#rent').val();
//         let facility = $('#facility').val();
//         let vacant = $('#vacant').val();
//         let only = $("#only").val();
//         let city = $("#city").val();
//         let state = $("#State").val();
//         let address = $('#address').val();
//         let roleId = $('#id').val();

//         console.log("----> ", typeof(roleId));
//         console.log("----> ", roleId);
        
//         // Create FormData object
//         let formData = new FormData();
//         formData.append('uploadfile', $("#file")[0].files[0]);
//         formData.append('name', name);
//         formData.append('type', type);
//         formData.append('rent', rent);
//         formData.append('facility', facility);
//         formData.append('vacant', vacant);
//         formData.append('only', only);
//         formData.append('city', city);
//         formData.append('state', state);
//         formData.append('address', address);
//         formData.append('roleId', id); // Append the id
        
//         // Debug: Check form data
//         console.log(formData);
        
//         // Make AJAX request
//         $.ajax({
//             url: "../views/property_obj.cfm",
//             type: "POST",
//             data: formData,
//             processData: false,
//             contentType: false,
//             dataType: "json",
//             success: function(response) {
//                 console.log(response);
//                 if (response.success === true) {
//                     alert("Property posted successfully");
//                 } else {
//                     alert("Not success");
//                 }
//             },
//             error: function(xhr, status, error) {
//                 // console.error("Error:", status, error);
//                 console.log("error")
//             }
//         }).done(function() {
//         location.reload(); });
//     });
// });
