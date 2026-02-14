<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
  <meta charset="utf-8">
  <meta name="description" content="HTML/CSS">
  <meta name="author" content="Anil">
  <title>Website - Home Away</title>
  <script src="../js/jq.js"></script>
  <script src="../js/landing_page.js"></script>
  
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
  <link href="https://fonts.googleapis.com/css?family=Poppins&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" integrity="sha256-eZrrJcwDc/3uDhsdt61sL2oOBY362qM3lon1gyExkL0=" crossorigin="anonymous" />
  <link rel="stylesheet" href="../css/home_page.css">
</head>
<body>
  <div class="header" id="topheader">
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
      <div class="container text-uppercase p-2">
        
        <a class="navbar-brand font-weight-bold text-white" href="#">Home Away</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
          <ul class="navbar-nav ml-auto">
            <li class="nav-item active">
              <a class="nav-link" href="#">Home <span class="sr-only">(current)</span></a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#why">Why Choose us</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#sea">Search</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#footerdiv">Contact</a>
            </li>
             <li class="nav-item">
                <cfif not structKeyExists(session, "role_name")>
              <a class="nav-link" href="registration_form.cfm">Registration</a>
            </cfif>
            </li>
            <li class="nav-item">
              <cfif not structKeyExists(session, "role_name")>
              <a class="nav-link" href="login_form.cfm">Login</a>
              <cfelse>
                    <div>
                        <div class="profile">
                             <div class="img-box ml-3">
                             <img src="../images/dp-2.jpg" alt="some user image" class="rounded-circle" width="10" height="10">
                             </div>
                            <div class="user">
                            <h3 class="navbar-brand font-weight-bold text-white mb-0"><cfoutput>#session.uname#</cfoutput></h3>
                            </div>
                        </div>
                        <div class="menu">
                            <ul>
                                <li><a href=""><i class="fa-regular fa-user"></i>&nbsp;Profile</a></li>
                                <li>
                                    <cfif session.role_name EQ 'tenant'>
                                        <a href="tenant_dash_board.cfm">
                                            <i class="fa-solid fa-table-columns"></i>&nbsp;Dashboard
                                        </a>
                                    <cfelse>
                                        <a href="tenant_dash_board.cfm">
                                            <i class="fa-solid fa-table-columns"></i>&nbsp;Dashboard
                                        </a>
                                    </cfif>
                                </li>
                                <li onclick="logout()"><a href=""><i class="fa-solid fa-arrow-right-from-bracket"></i>&nbsp;Log Out</a></li>
                            </ul>
                        </div>
                    </div>
                </cfif>
            </li>
          </ul>
        </div>
      </div>
    </nav>
   <div class="bg-container d-flex flex-column justify-content-center" id="hi">
          <div class="text-center">
            <h1 class="heading" id="hed">We're Help You To Find Your Home & Hostels</h1>
          </div>
    </div>
  </div>

  <!-- ***************** header part end ************************** -->

  <!-- ********************* three extra header div starts ******************** -->

  <section class="header-extradiv">
    <div class="container">
      <h3  id="why" class="text-center font-weight-bold" style="text-align:center;">Why Choose us?</h3>
      <div class="row">
        <div class="extradiv col-lg-4 col-md-4 col-12">
          <a href="#"><i class="fa-3x fa fa-user"></i></a>
          <h2>Avoid Broker</h2>
          <p>Say goodbye to hefty brokerage charges. We eliminate the middleman, saving you thousands of dollars that would otherwise go to brokers.Enjoy the convenience of direct communication with property owners. Ask questions, schedule visits, and negotiate terms without any intermediaries.</p>
        </div>
        <div class="extradiv col-lg-4 col-md-4 col-12">
          <a href="#"><i class="fa-3x fa fa-home"></i></a>
          <h2>Shortlist Without visit</h2>
          <p>Why waste time on unnecessary visits when you can make informed decisions from the comfort of your home? At Home Away, we provide you with comprehensive property details, helping you shortlist the best options without stepping outside. </p>
        </div>
        <div class="extradiv col-lg-4 col-md-4 col-12">
          <a href="#"><i class="fa-3x fa fa-history"></i></a>
          <h2>Save Time</h2>
          <p>Finding the perfect property can be time-consuming and exhausting. At Home Away, we make the process effortless and efficient, so you can focus on what truly matters.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- ********************* three extra header div starts ******************** -->

  <!-- ********************* offer section starts ****************************** -->

 <!---  <section class="serviceoffers" id="servicediv">
    <div class="container headings text-center">
      <h1 class="text-center font-weight-bold">WHAT DO WE OFFER</h1>
      <p class="text-center">Lorem ipsum dolor sit amet, consectetur adipisicing elit.</p>
    </div>
    <div class="container">
      <div class="row">
        <div class="col-lg-6 col-md-12 col-10 offset-lg-0 offset-1">
          <div class="names my-3">
            <h1>HTML</h1>
            <div class="progress w-75">
              <div class="progress-bar progress-bar-striped progress-bar-animated" role="progressbar" aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%">100%</div>
            </div>
          </div>
          <div class="names my-3">
            <h1>CSS</h1>
            <div class="progress w-75">
              <div class="progress-bar progress-bar-striped progress-bar-animated bg-success" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100" style="width: 90%">90%</div>
            </div>
          </div>
          <div class="names my-3">
            <h1>JAVASCRIPT</h1>
            <div class="progress w-75">
              <div class="progress-bar progress-bar-striped progress-bar-animated bg-warning" role="progressbar" aria-valuenow="80" aria-valuemin="0" aria-valuemax="100" style="width: 80%">80%</div>
            </div>
          </div>
          <div class="names my-3">
            <h1>REACTJS</h1>
            <div class="progress w-75">
              <div class="progress-bar progress-bar-striped progress-bar-animated bg-info" role="progressbar" aria-valuenow="50" aria-valuemin="0" aria-valuemax="100" style="width: 50%">50%</div>
            </div>
          </div>
          <div class="names my-3">
            <h1>NODEJS</h1>
            <div class="progress w-75">
              <div class="progress-bar progress-bar-striped progress-bar-animated bg-danger" role="progressbar" aria-valuenow="40" aria-valuemin="0" aria-valuemax="100" style="width: 40%">40%</div>
            </div>
          </div>
        </div>
        <div class="col-lg-6 col-md-12 col-12 servicediv">
          <div class="row">
            <div class="col-lg-2 col-2 service-icons">
              <i class="fa-3x fa fa-desktop"></i>
            </div>
            <div class="col-lg-10 col-10">
              <h2>Website Development</h2>
              <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. sed do eiusmod tempor incididunt.</p>
            </div>
          </div>
          <div class="row">
            <div class="col-lg-2 col-2 service-icons">
              <i class="fa-3x fa fa-wifi"></i>
            </div>
            <div class="col-lg-10 col-10">
              <h2>Digital Marketing</h2>
              <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. sed do eiusmod tempor incididunt.</p>
            </div>
          </div>
          <div class="row">
            <div class="col-lg-2 col-2 service-icons">
              <i class="fa-3x fa fa-phone"></i>
            </div>
            <div class="col-lg-10 col-10">
              <h2>Support 24/7</h2>
              <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. sed do eiusmod tempor incididunt.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
 --->
  <!-- ********************* offer section ends ****************************** -->

  <!-- ********************* project (completed) starts ****************************** -->

 <!---  <section class="project-work">
    <div class="container headings text-center">
      <h3 id="diff" class="text-center font-weight-bold">WE MAKE A DIFFERENCE</h3>
    </div>
    <div class="container d-flex justify-content-around align-items-center text-center">
      <div>
        <h1 class="count">1500</h1>
        <p>Customers Connected Monthly</p>
      </div>

      <div>
        <h1 class="count">2500</h1>
        <p>New Listings Monthly</p>
      </div>

      <div>
        <h1 class="count">700</h1>
        <p>Happy Clients</p>
      </div>

      <div>
        <h1 class="count">50000</h1>
        <p>Brokerage saved monthly</p>
      </div>
    </div>
  </section> --->
  <!-- ********************* project (completed) ends ****************************** -->


  <!-- ********************* our pricing start ****************************** -->

 
  <!-- ********************* our pricing end ****************************** -->

  <!-- ********************* our happy clients starts ****************************** -->

  <section id="facts">
      <div class="container" data-aos="fade-up">

        <header class="section-header">
          <h3 id="sea" class="text-center font-weight-bold" style="text-align:center">search</h3>
          <p  style="text-align:center">Make a Quick Search at Our Number of Services</p>
        </header>

        <div class="row justify-content-center">
  <div class="col-10 col-md-6">
    <div class="p-3 m-3">
      <div class="text-center">
        <form>
          <div class="row">
            <div class="col">
              <label for="number">Property-Type:</label>
              <input id="search1" type="text" class="form-control" placeholder="Property type">
            </div>
            <div class="col">
            <label for="number">Rent:</label>
            <input id="search2" type="number" class="form-control" value="2000" step="100" >
            </div>
            <div class="col">
              <label for="number">Location:</label>
              <input id="search3" type="text" class="form-control" placeholder="Location">
            </div>
          </div>
        </form><br>
            <button type="button" class="btn btn-success" data-toggle="modal" onclick="edit_value()">Search</button> 
      </div>
    </div>
  </div>
</div>

    </div>
    </section>
 

<div class="container" id="search-results-container">
    <div class="row" id="search-results">
      <div class="col-12 col-sm-4 col-lg-3">

      <!-- Search results will be appended here -->
    </div>
    </div>
  </div>


  

  <!-- ********************* our happy clients end ****************************** -->

  <!-- ********************* contact us starts ****************************** -->

  <!-- ********************* contact us ends ****************************** -->
  
  <!-- ********************* newsletter starts ****************************** -->

  <!-- ********************* newsletter ends ****************************** -->


  <!-- ********************* foter starts ****************************** -->

  <footer class="footersection" id="footerdiv">
    <div class="container">
      <div class="row">
        <div class="col-lg-4 col-md-6 col-12 footer-div">
          <div>
            <h3>ABOUT Home Away</h3>
            <p>At Home Away, we strive to simplify your property search, save you time, and provide a trustworthy platform for finding your perfect home. Whether you're looking for a short-term rental or a long-term residence, we are here to make your journey smooth and stress-free.</p>
          </div>
        </div>
        <div class="col-lg-4 col-md-6 col-12 footer-div">
          <div class="footer-navlinks">
            <h3>NAVIGATION LINKS</h3>
            <li><a href="#">Home</a></li>
            <li><a href="#why">Why Choose us</a></li>
            <li><a href="#sea">Search</a></li>
            <li><a href="#footerdiv">Contact</a></li>
          </div>
        </div>
        <div class="col-lg-4 col-md-12 col-12 footer-div">
          <div>
            <h3>NEWSLETTER</h3>
            <p>We're thrilled to have you with us on this journey to revolutionize the property rental market. Our goal is to make your home search as simple and efficient as possible.</p>
            <div class="container newsletter-main">
              <div class="row">
                <div class="col-lg-12 col-12 ">
                  <div class="input-group mb-3">
                    <input type="text" class="form-control newsletter-input" placeholder="Your Email">
                    <div class="input-group-append">
                      <span class="input-group-text">Subscribe</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="mt-5 text-center">
        <p>Copyright &copy;2024 All rights reserved</p>
      </div>
      <div class="scrolltop float-right">
        <i class="fa fa-arrow-up" onclick="topFunction()" id="myBtn"></i>
      </div>
    </div>
  </footer>

  <!-- ********************* footer ends ****************************** -->

  <script src="https://code.jquery.com/jquery-3.4.1.slim.min.js" integrity="sha384-J6qa4849blE2+poT4WnyKhv5vZF5SrPo0iEjwBvKU7imGFAV0wwj1yYfoRSJoZ+n" crossorigin="anonymous"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/waypoints/4.0.1/jquery.waypoints.min.js" integrity="sha256-jDnOKIOq2KNsQZTcBTEnsp76FnfMEttF6AV2DF2fFNE=" crossorigin="anonymous"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/Counter-Up/1.0.0/jquery.counterup.min.js" integrity="sha256-JtQPj/3xub8oapVMaIijPNoM0DHoAtgh/gwFYuN5rik=" crossorigin="anonymous"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js" integrity="sha384-Q6E9RHvbIyZFJoft+2mJbHaEWldlvI9IOYy5n3zV9zzTtmI3UksdQRVvoxMfooAo" crossorigin="anonymous"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js" integrity="sha384-wfSDF2E50Y2D1uUdj0O3uMBJnjuUD4Ih7YwaYd1iqfktj0Uod8GCExl3Og8ifwB6" crossorigin="anonymous"></script>
  <script type="text/javascript">
  $('.count').counterUp({
    delay:10,
    time:300
  })
  // Get the button:
  mybutton = document.getElementById("myBtn");

  //When the user scrolls down 20px from the top of the document, show the buttons
  window.onscroll = function() {scrollFunction()};

  function scrollFunction(){
    if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
      mybutton.style.display = "block";
    } else {
      mybutton.style.display = "none";
    }
  }
  //When the user clicks on the button, scroll to the top of the document
  function topFunction(){
    document.body.scrollTop = 0; // For Safari
    document.documentElement.scrollTop = 0; // For Chrome, Firefox, IE and Opera
  }
  </script>
  <script type="text/javascript" src="https://code.jquery.com/jquery-3.2.1.min.js"></script>

</body>
</html>