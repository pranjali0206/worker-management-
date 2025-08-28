<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="t" uri="http://app.org/example/mytlds" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Show Requested Deal</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
    </head>

    <body>
        <div class="container">
            <div class="row">
                <div class="col-md mb-2" style="background-color: rgb(129, 164, 213)">
                    <%@ include file="header.jsp" %>
                </div>
            </div>
            <div class="row my-4">
                <div class="col">
                    <nav>
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                            <li class="breadcrumb-item"><a href="worker_dashboard.do">Worker(Dashboard)</a></li>
                            <li class="breadcrumb-item">Show Requested Deal</li>
                        </ol>
                    </nav>
                </div>
            </div>

            <div class="row bg-secondary bg-opacity-10 text-dark">
                <div class="col-md-4">
                    <c:choose>
                        <c:when test="${empty deal.work.logo}">
                            <img src="static/media/image/skill/${deal.work.skill.skillId}.jpg" alt="" srcset="" height="400px" class="d-block w-100">
                        </c:when>
                        <c:otherwise>
                            <img src="show_image.do?path=${deal.work.imagePath}/logo/${deal.work.logo}" alt="" srcset="" height="400px" class="d-block w-100">
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="col-md-8">
                    <div class="row ">
                        <div class="col-md text-center">
                            <h3 class="fw-bolder">${deal.title}</h3>
                        </div>
                    </div>
                    <div class="row mt-3">
                        <div class="col-md">
                            <table>
                                <tbody>
                                    <tr class="fw-semibold fs-5">
                                        <th>Client Name </th>
                                        <td>: ${deal.user.name}</td>
                                    </tr>
                                    <tr class="fw-semibold fs-5">
                                        <th>Gender </th>
                                        <td>: ${deal.user.gender.name}</td>
                                    </tr>
                                    <tr class="fw-semibold fs-5">
                                        <th>Age </th>
                                        <td>: <t:age date="${deal.user.dob}"></t:age></td>
                                    </tr>
                                    <tr class="fw-semibold fs-5">
                                        <th>Address </th>
                                        <td>: ${deal.user.address}</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="row mt-3 ">
                        <div class="col-6 text-start"><a href="deal_ok.do?deal_id=${deal.dealId}" class="btn btn-primary">Accept</a></div>
                        <div class="col-6 text-end"><a href="deal_cencle.do?deal_id=${deal.dealId}" class="btn btn-primary">Reject</a></div>
                    </div>

                </div>
            </div>
            <div class="row mt-2 bg-secondary text-dark bg-opacity-25">
                <div class="col">
                    <p class="fs-5 fw-semibold">
                        ${deal.description}
                    </p>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>