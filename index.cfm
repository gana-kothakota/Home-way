
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
  <meta charset="utf-8">
  <meta name="description" content="HTML/CSS">
  <title>Home Away</title>
  <script src="./js/jq.js"></script>
  <script src="./js/landing_page.js"></script>
  <link rel="stylesheet" href="./bootstrap/bootstrap.min.css">
  <link href="./bootstrap/fonts.googleapis.com.css" rel="stylesheet">
  <link rel="stylesheet" href="./css/home_page.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" integrity="sha256-eZrrJcwDc/3uDhsdt61sL2oOBY362qM3lon1gyExkL0=" crossorigin="anonymous" />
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
              <a class="nav-link" href="./views/registration_form.cfm">Registration</a>
              </cfif>
            </li>
            <li class="nav-item">
              <cfif not structKeyExists(session, "role_name")>
              <a class="nav-link" href="./views/login_form.cfm">Login</a>
              <cfelse>
              <div>
                <div class="profile">
                  <div class="img-box ml-3">
                    <img src="./images/dp-2.jpg" alt="some user image" class="rounded-circle" width="10" height="10">
                  </div>
                  <div class="user">
                    <h3 class="navbar-brand font-weight-bold text-white mb-0"><cfoutput>#session.uname#</cfoutput></h3>
                  </div>
                </div>
                <div class="menu">
                  <ul>
                    <!--- <li><a href=""><i class="fa fa-user"></i>&nbsp;Profile</a></li> --->
                    <li>
                      <cfif session.role_name EQ 'tenant'>
                      <a href="./views/tenant_dash_board.cfm">
                      <i class="fa fa-tachometer"></i>&nbsp;Dashboard
                      </a>
                      <cfelse>
                      <a href="./views/tenant_dash_board.cfm">
                      <i class="fa fa-tachometer"></i>&nbsp;Dashboard
                      </a>
                      </cfif>
                    </li>
                    <li onclick="logout()"><a href=""><i class="fa fa-sign-out"></i>&nbsp;Log Out</a></li>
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
      <h3 id="why" class="text-center font-weight-bold" style="text-align:center;">Why Choose us?</h3>
      <div class="row">
        <div class="extradiv col-lg-4 col-md-4 col-12">
          <a href="#"><i class="fa-3x  fa fa-user-times"></i></a>
          <h2>Avoid Broker</h2>
          <p>Say goodbye to hefty brokerage charges. We eliminate the middleman, saving you thousands of dollars that would otherwise go to brokers. Enjoy the convenience of direct communication with property owners. Ask questions, schedule visits, and negotiate terms without any intermediaries.</p>
        </div>
        <div class="extradiv col-lg-4 col-md-4 col-12">
          <a href="#"><i class="fa-3x fa fa-home"></i></a>
          <h2>Shortlist Without visit</h2>
          <p>Why waste time on unnecessary visits when you can make informed decisions from the comfort of your home? At Home Away, we provide you with comprehensive property details, helping you shortlist the best options without stepping outside.</p>
        </div>
        <div class="extradiv col-lg-4 col-md-4 col-12">
          <a href="#"><i class="fa-3x fa fa-history"></i></a>
          <h2>Save Time</h2>
          <p>Finding the perfect property can be time-consuming and exhausting. At Home Away, we make the process effortless and efficient, so you can focus on what truly matters.</p>
        </div>
      </div>
    </div>
  </section>
  <!-- ********************* three extra header div ends ******************** -->
  <!-- ********************* search section starts ****************************** -->
  <section id="facts">
    <div class="container" data-aos="fade-up">
      <header class="section-header">
        <h3 id="sea" class="text-center font-weight-bold" style="text-align:center">Search</h3>
        <p style="text-align:center">Make a Quick Search at Our Number of Services</p>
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
                    <input id="search2" type="number" class="form-control" placeholder="Rent" value="" step="100">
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
      <div class="col-12 col-sm-12 col-md-4 col-lg-3 mb-4">
      </div>
    </div>
  </div>
  <!-- ********************* search section ends ****************************** -->
  <!-- ********************* footer starts ****************************** -->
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
            <li><a href="#why">Why Choose Us</a></li>
            <li><a href="#sea">Search</a></li>
            <li><a href="#footerdiv">Contact</a></li>
          </div>
        </div>
        <div class="col-lg-4 col-md-12 col-12 footer-div">
        <div class="footer-contact">
          <h3>CONTACT</h3>
          <ul style="color:white;">
            <li><i class="fa fa-map-marker" style="color:white;"></i> 1234 Thimmapuram, Vizag, India</li>
            <li><i class="fa fa-phone" style="color:white;"></i> +123 456 7890</li>
            <li><i class="fa fa-envelope" style="color:white;"></i> info@homeaway.com</li>
          </ul>
          <div class="social-icons">
            <a href="https://www.instagram.com" target="_blank" style="color:white;"><i style="color:white;" class="fa fa-instagram fa-2x"></i></a>
            <a href="https://www.twitter.com" target="_blank" style="color:white; margin-left: 10px;"><i style="color:white;"  class="fa fa-twitter fa-2x"></i></a>
            <a href="https://www.facebook.com" target="_blank" style="color:white; margin-left: 10px;"><i style="color:white;" class="fa fa-facebook fa-2x"></i></a>
          </div>
        </div>
      </div>
    </div>
      <div class="mt-5 text-center">
        <p>&copy;2024 Home Away. All Rights Reserved.</p>
      </div>
    </div>
  </footer>
  <!-- ********************* footer ends ****************************** -->
  <script src="../bootstrap/slim.min.js"></script>
  <script src="../bootstrap/popper.min.js"></script>
  <script src="../bootstrap/bootstrap.min.js"></script>
</body>
</html>
