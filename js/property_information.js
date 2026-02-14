$(document).ready(function(){
    const params = new URLSearchParams(window.location.search);
    const paramValue1 = params.get("id"); // value1
    console.log(paramValue1)
    $.ajax({ 
        url:"../views/property_information_obj.cfm",
        type:"GET",
        data:{user_id:paramValue1},
        success:function(response){
            // alert(response)
             
              $('.no-gutters').html(response);

            },
            error:function(response){
                alert("fail")
            }
            
});

});

function book_property(user_id){
    // var phone = $('#phone').val();
   var day=$('#birthday').val();
   console.log(birthday)
   console.log("clicked")
   console.log(user_id)
   // console.log(phone)
   const params = new URLSearchParams(window.location.search);
    const paramValue1 = params.get("id"); // value1
    console.log(paramValue1)
    $.ajax({ 
        url:"../views/booking_property.cfm",
        type:"GET",
        data:{
              tenant_id:user_id,
              owner_id:paramValue1,
              day:day},
        success:function(response){
            // alert(response)
             
              // alert("booking done")
              alert("Request sent")


            },
            error:function(response){
                alert("fail")
            }
            
});


}

function comment_property(user_id){
    console.log("clicked")
    console.log(user_id)
    let message = $('#input').val();
    console.log(message)
    const params = new URLSearchParams(window.location.search);
    const paramValue1 = params.get("id"); // value1
    console.log(paramValue1)
    $.ajax({ 
        url:"../views/comment.cfm",
        type:"GET",
        data:{
              tenant_id:user_id,
              property_id:paramValue1,
              message:message
          },
        success:function(response){
            // alert(response)
             
              alert("commenting done")

            },
            error:function(response){
                alert("fail")
            }
            
}).done(function() {
        location.reload();
         });

}