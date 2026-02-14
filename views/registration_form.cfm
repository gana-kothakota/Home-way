<!DOCTYPE html>
<html>
<head>
  <script src="../js/jq.js"></script>
  <script src="../bootstrap/slim.min.js"></script>
  <script src="../bootstrap/popper.min.js"></script>
  <script src="../bootstrap/bootstrap.min.js"></script>
  <script src="https://kit.fontawesome.com/1286de7a92.js" crossorigin="anonymous"></script>
  <script src="../js/registration_form.js"></script>
  <link rel="stylesheet" href="../css/registration.css"/>
  <link rel="stylesheet" href="../bootstrap/bootstrap.min.css"/>
</head>
<body style="background-color: #faf0dc;">
  <div class="container mt-5">
    <form>
      <fieldset>
        <legend>Registration</legend>

        <div class="form-group">
          <label for="name-u">User Name:</label>
          <input type="text" class="form-control" id="name-u" name="first-name">
          <p id="p1" class="form-text text-muted">Enter the user name</p>
        </div>

        <div class="form-group">
          <label for="name-f">Full Name:</label>
          <input type="text" class="form-control" id="name-f" name="last-name">
          <p id="p2" class="form-text text-muted">Enter the full name</p>
        </div>

        <div class="form-group">
          <label for="email">Email:</label>
          <input type="email" class="form-control" id="email" name="email">
          <p id="p3" class="form-text text-muted">Enter correct email</p>
        </div>

        <div class="form-group">
          <label for="phone">Phone Number:</label>
          <input type="tel" class="form-control" id="phone" name="phone">
          <p id="p4" class="form-text text-muted">Valid Number</p>
        </div>

        <div class="form-group">
          <label for="alt_phone">Alternate Number:</label>
          <input type="tel" class="form-control" id="alt_phone" name="alt_phone">
          <p id="p5" class="form-text text-muted">Valid Number</p>
        </div>

        <div class="form-group">
          <label for="address">Address:</label>
          <input type="text" class="form-control" id="address" name="address">
          <p id="p6" class="form-text text-muted">Enter Address</p>
        </div>

        <div class="form-group">
          <label for="pass">Password:</label>
          <input type="password" class="form-control" id="pass" name="password">
          <p id="p7" class="form-text text-muted">Valid Password</p>
        </div>

        <div class="form-group">
          <label for="cpass">Re-enter Password:</label>
          <input type="password" class="form-control" id="cpass" name="cpassword">
          <p id="p8" class="form-text text-muted">Valid Password</p>
        </div>

        <div class="form-group">
          <label for="role">Role:</label>
          <cfquery name="role" datasource="project">
            select * from project.rolemaste;
          </cfquery>
          <select id="role" form="gender_form" required>
            <cfloop query="role">
              <option value=<cfoutput>"#role.role_id#"</cfoutput>><cfoutput>#role.role_name#</cfoutput></option>
            </cfloop>
          </select>
        </div>

        <button type="button" id="click" class="btn btn-success">Submit</button>
      </fieldset>
    </form>
  </div>

  <script type="text/javascript" src="https://code.jquery.com/jquery-3.2.1.min.js"></script>
</body>
</html>
