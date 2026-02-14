<!---  To check the role_name defined session or not --->
<cfif isDefined('session.role_name')>
<!--- Access the register_id stored in session --->
    <cfset register = #session.register_id#/>
    <!--- <cfoutput>#register#</cfoutput> --->
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <title>Dash-board</title>
        <script src="../js/jq.js"></script>
        <script src="../js/dash_board.js"></script>
        <script src="https://use.fontawesome.com/6e42fc46b0.js"></script>
        <link rel="stylesheet" href="../bootstrap/bootstrap.min.css">
        <link rel="stylesheet" href="../css/dash_board2.css">
        <link rel="stylesheet" href="../css/card.css">
        <link rel="stylesheet" type="text/css" href="../bootstrap/dataTables.css">
        <script type="text/javascript" src="../bootstrap/jquery.min.js"></script>
        <script type="text/javascript" charset="utf8" src="../bootstrap/jquery.dataTables.js"></script>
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
                            <a onclick="tenant(<cfoutput>#register#</cfoutput>)"><i class="fa fa-building"></i>Booked Property</a>
                        </li>
                        <li>
                            <a href="../index.cfm"><i class="fa fa-hand-o-left" aria-hidden="true"></i>Home</a>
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

        <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
        </div>
    </body>

    </html>
<cfelse>
    <cflocation url="http://localhost:8500/task/index.cfm">
</cfif>
