<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title># WMA Message</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
    </head>

    <body>
        <div class="container">
            <div class="row">
                <div class="col" style="background-color: rgb(129, 164, 213)">
                    <%@ include file="header.jsp" %>
                </div>
            </div>

            <div class="row my-4">
                <div class="col">
                    <nav>
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                            <li class="breadcrumb-item">
                                <c:choose>
                                    <c:when test="${user.role.roleId == 1}">
                                        <a href="worker_dashboard.do">Worker(Dashboard)</a>
                                    </c:when>
                                    <c:when test="${user.role.roleId == 2}">
                                        <a href="customer_dashboard.do">Customer(Dashboard)</a>
                                    </c:when>
                                </c:choose>
                            </li>
                            <li class="breadcrumb-item">Message ${user.name}</li>
                        </ol>
                    </nav>
                </div>
            </div>

            <div class="row justify-content-center mt-5">
                <div class="col-8">
                    <div class="alert ${param.color} fw-bold fs-3">
                        ${param.message}
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>