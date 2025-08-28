<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title># WMA Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md" style="background-color: rgb(129, 164, 213)">
                <%@ include file="header.jsp" %>
            </div>
        </div>

        <div class="row justify-content-center">
            <div class="col-md-4 mt-5 border border-secondary rounded p-5 pb-4">
                <h3 class="text-secondary mb-5">                    
                    <c:choose>
                        <c:when test="${param.role_id==1}">
                            Worker
                        </c:when>
                        <c:otherwise>
                            Client
                        </c:otherwise>
                    </c:choose> Forget Password 
                </h3>
                <form action="forget_password.do" method="post">
                    <input type="hidden" name="role_id" id="role_id" value="${param.role_id}">
                    <div class="mb-4">
                        <label for="email" class="form-label fs-5 fw-semibold text-primary">Email</label>
                        <input type="email" class="form-control fs-5" name="email" id="email" value="${param.email}">
                        <c:if test="${not empty email_err_message}">
                            <small class="text-danger">${email_err_message}</small>
                        </c:if>                        
                    </div>                    
                    <div >
                        <button type="submit" class="btn btn-primary btn-lg" id="btn">Send Mail</button>
                    </div>
                </form>
                <div class="row mt-5">
                    <div class="col-6">
                        <a href="signup.do?role_id=${param.role_id}" class="btn btn-warning">SignUp</a>
                    </div>
                    <div class="col-6 text-end">
                        <a href="login.do?role_id=${param.role_id}" class="btn btn-secondary">LogIn</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>