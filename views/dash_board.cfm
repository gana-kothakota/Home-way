<cfif isDefined('session.role_name')>
<!--- <cfset userId = #session.role_id#/> --->
<cfset register = #session.register_id#/><!--- 
<cfoutput>#register#</cfoutput> --->
<!--- <cfoutput>#userId#</cfoutput> --->
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Dash_board</title>
    <script src="../js/jq.js"></script>
    <script src="../js/dash_board.js"></script>
    <script src="https://use.fontawesome.com/6e42fc46b0.js"></script>
    <link rel="stylesheet" type="text/css" href="../bootstrap/dataTables.css">
    <script type="text/javascript" src="../bootstrap/jquery.min.js"></script>
    <script type="text/javascript" charset="utf8" src="../bootstrap/jquery.dataTables.js"></script>
    <link rel="stylesheet" href="../bootstrap/bootstrap.min.css">
    <link rel="stylesheet" href="../css/dash_board2.css">
</head>
<body>
    
<header>
    <nav class="navbar navbar-expand-lg navbar-light bg-white custom-nav">
        <i class="fa fa-bars mobile-menu"></i>
        <a class="navbar-brand" href="#">Home Away</a>
        <ul class="navbar-nav ml-auto mt-2 mt-lg-0">
            <li class="drop">
                <img src="../images/home_search.png" class="icon">
            </li>    
        </ul>
    </nav>
</header>

<div class="container-fluid">
    <div class="row">
        <aside class="col-md-2" id="sidebar">
            <ul class="sidebar-menu">
                <li>
                    <a href="#main"><i class="fa fa-dashboard"></i>Dash Board</a>
                </li>
                <li>
                   <a onclick="add(<cfoutput>#register#</cfoutput>)"><i class="fa fa-home"></i>Add property</a>
                </li>
                <li>
                    <a onclick="update_details(<cfoutput>#register#</cfoutput>)"><i class="fa fa-pencil-square-o"></i>Update Property</a>
                </li>
                <li>
                    <a onclick="request_details(<cfoutput>#register#</cfoutput>)"><i class="fa fa-plus-circle"></i>Request</a>
                </li>
                <li>
                   <a onclick="tenant_details(<cfoutput>#register#</cfoutput>)"><i class="fa fa-user"></i>Tenant Details</a>
                </li>
                <li>
                   <a onclick="comments(<cfoutput>#register#</cfoutput>)"><i class="fa fa-comments"></i>comments</a>
                </li>
                <li>
                    <a onclick="logout()"><i class="fa fa-sign-out"></i>Logout</a>
                </li>
            </ul>
        </aside>

        <main class="col-md-10" id="main">
            <section class="spacethis">
                <h3 class="title">Overview</h3>
                <div class="row mobile-scrollable">
                    <div class="col-md-3 d-flex">
                        <div class="dash-card flex-fill text-center">
                            <i class="fa fa-list-alt fa-3x"></i>
                            <h5>Simple Listing Process</h5>
                            <p>Say goodbye to hefty brokerage charges. As an owner, you can list your property in a few minutes. Just fill out our super simple form.</p>
                        </div>
                    </div>
                    <div class="col-md-3 d-flex">
                        <div class="dash-card flex-fill text-center">
                            <i class="fa fa-phone fa-3x" aria-hidden="true"></i>
                            <h5>Schedules an Appointment</h5>
                            <p>If a tenant likes your property, they will request your contact details. Both parties will receive contact information and then arrange for a visit.</p>
                        </div>
                    </div>
                    <div class="col-md-3 d-flex">
                        <div class="dash-card flex-fill text-center">
                            <i class="fa fa-handshake-o fa-3x" aria-hidden="true"></i>
                            <h5>Deal Closure</h5>
                            <p>Owner and tenant meet to close the deal directly. NoBroker can help create a rental agreement and deliver it to your doorstep.</p>
                        </div>
                    </div>
                    <div class="col-md-3 d-flex">
                        <div class="dash-card flex-fill text-center">
                            <i class="fa fa-check fa-3x" aria-hidden="true"></i>
                            <h5>Price-match Guarantee</h5>
                            <p>We are committed to providing you with the best rental experience possible. Our Price-Match Guarantee is just one of the ways we ensure you get the most value for your money.</p>
                        </div>
                    </div>
                </div>
            </section>
        </main>
    </div>
</div>
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
</div>
</body>
</html>
<cfelse>
<cflocation url="http://localhost:8500/task/index.cfm">
</cfif>
