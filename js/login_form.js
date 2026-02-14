$(document).ready(function(){
$('#button').click(function(){
	let username=$("#first").val()
	let password=$("#password").val()

	if (username==""|| password==""){
		alert(" enter the value")
	}

  	else{
      // var passhash = CryptoJS.MD5(password).toString();
  	  $.ajax({ 
	    url:"../views/login_obj.cfm",
	    type:"GET",
	    data:{user:username,pass:password},
	    dataType:"json",
	    success:function(response){
		  console.log("-----"+typeof(response))
      if(response){
      alert("login success")
     console.log("success");
      window.location.href="../views/dash_board.cfm"
     }
     else{
     	window.location.href="../index.cfm"
     }
      
		}
	})

  }


})
   

});

