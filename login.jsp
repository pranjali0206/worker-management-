<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title># WMA Login</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
    </head>

    <style>
        body{
            background-color: rgb(220, 222, 236);
            
        }

        
    </style>


    <body>
        <div class="container">
            <div class="row">
              <div class="col" style= "background-color: rgb(229, 239, 252)">
                <%@ include file="header.jsp" %>
              </div>
            </div>


            <div class="row justify-content-center ms-3">
                <div class="col-md-4 mt-5 border border-secondary rounded p-5 pb-4">
                    <h3 class="text-secondary mb-5">
                        <c:choose>
                            <c:when test="${param.role_id==1}">
                                Worker
                            </c:when>
                            <c:otherwise>
                                Client
                            </c:otherwise>
                        </c:choose> Login
                    </h3>
                    <form action="login.do" method="post">
                        <input type="hidden" name="role_id" id="role_id" value="${param.role_id}">
                        <div class="mb-4">
                            <label for="email" class="form-label fs-5 fw-semibold text-primary">Email</label>
                            <input type="email" class="form-control fs-5" name="email" id="email"
                                value="${param.email}">
                            <c:if test="${not empty email_err_message}">
                                <small class="text-danger">${email_err_message}</small>
                            </c:if>
                        </div>
                        <div class="mb-4">
                            <label for="password" class="form-label fs-5 fw-semibold text-primary">Password</label>
                            <div class="input-group">
                                <input type="password" class="form-control fs-5" name="password" id="password">
                                <span class="input-group-text" id="basic-addon2"><img id="password_eye"
                                        src="static/media/image/eye_open.svg" width="33px" alt="" srcset=""></span>
                            </div>
                            <c:if test="${not empty password_err_message}">
                                <small class="text-danger">${password_err_message}</small>
                            </c:if>
                        </div>
                        <div>
                            <button type="submit" class="btn btn-primary btn-lg" id="btn">SignIn</button>
                        </div>
                    </form>
                    <div class="row mt-5">
                        <div class="col-6">
                            <a href="signup.do?role_id=${param.role_id}" class="btn btn-warning">SignUp</a>
                        </div>
                        <div class="col-6 text-end">
                            <a href="forget_password.do?role_id=${param.role_id}" class="btn btn-secondary">Forgot
                                Password</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            const password = document.querySelector("#password");
            const password_eye = document.querySelector("#password_eye");

            password_eye.addEventListener('click', (e) => {
                if (password_eye.src == 'http://localhost:8080/wma/static/media/image/eye_close.svg') {
                    password.type = 'password';
                    password_eye.src = 'static/media/image/eye_open.svg';
                } else {
                    password.type = 'text';
                    password_eye.src = 'static/media/image/eye_close.svg';
                }
            });

            password.addEventListener('click', (e) => {
                password.type = 'password';
                password_eye.src = 'static/media/image/eye_open.svg';
            })
        </script>
    </body>

    </html>