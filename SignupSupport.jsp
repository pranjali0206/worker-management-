<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<link rel="stylesheet" href="	https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">


    <style>
        body{
            background-image: url(static/media/image/sam_images/SignupSupport.jpg);
            background-size: cover;
        }
        .card{
            background-color: rgb(228, 251, 251);
            border: 1px solid black;
            margin-left: 200px;
            margin-top: 110px;

        }

        .card:hover{
             box-shadow: 10px 10px 5px 12px rgb(141, 187, 202);
        }
        a{
            text-align: center;
            font-weight: 700;
        }
    </style>

<body>

    <div class="container">
        <div class="row">
          <div class="col" style= "background-color: rgb(175, 196, 221)">
            <%@ include file="header.jsp" %>
          </div>
        </div>

        <table>
            <tr>
                <td><div class="card" style="width: 18rem;">
                    <img src="static/media/image/client-removebg-preview.png" class="card-img-top" alt="...">
                    <div class="card-body">
                      <h5 class="card-title">As a Client</h5>
                      <p class="card-text"></p>
                      <a href="signup.do?role_id=2" class="btn btn-primary">Signup</a>
                    </div>
                  </div></td>
                <td>
                    <div class="card" style="width: 18rem;">
                        <img src="static/media/image/sam_images/vector-users-icon-removebg-preview.png" class="card-img-top" alt="...">
                        <div class="card-body">
                          <h5 class="card-title">As a Worker</h5>
                          <p class="card-text"></p>
                          <a href="signup.do?role_id=1" class="btn btn-primary">Signup</a>
                        </div>
                      </div>
                </td>
            </tr>
        </table>

</body>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
</html>