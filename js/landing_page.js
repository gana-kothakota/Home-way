$(document).ready(function() {
    $('.profile').click(function() {
        $('.menu').toggleClass('active');
    });
});

function edit_value(){
                console.log("click")
                let type=$('#search1').val();
                let rent=$('#search2').val();
                let location=$('#search3').val();
                // console.log(type)
                // console.log(rent)
                // console.log(location)
                 if (type === "" && rent === "" && location === "") {
                 alert("Enter the value");
                  } 
                else{
                $.ajax({
                    url: './views/search_property.cfm',
                    type: 'GET',
                    data: {
                        "type":type,
                        "rent":rent,
                        "location":location
                    },
                    success: function(response) {
                                console.log(response) 
                                $('#search-results').html(response);      
                      
                    },
                    error: function(xhr, status, error) {
                        $('#message').text('Error occurred: ' + error);
                    }
                });
            }
        }

 function showMore(userId){
    console.log("function called")
    console.log(userId)
    $.ajax({ 
        url:"./views/show_more.cfm",
        type:"GET",
        data:{user_id:userId},
       success:function(response){
             //alert("success")
            //console.log(response);
           window.location.href = "http://localhost:8500/task/views/show_more_page.cfm?id=" + userId;

            // $('#add').html(response);
            
            },
            error:function(response){
                alert("fail")
                //console.log(response);
             }
});

 }

 function logout(){
    $.ajax({ 
        url:"./views/logout_obj.cfm",
        type:"GET",
       success:function(response){
             // alert("logout Done")
              window.location.href="./index.cfm"          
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