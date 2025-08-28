<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="t" uri="http://app.org/example/mytlds" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Show Deal</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
        <script src="https://unpkg.com/dropzone@5/dist/min/dropzone.min.js"></script>
        <link rel="stylesheet" href="https://unpkg.com/dropzone@5/dist/min/dropzone.min.css" type="text/css" />

    </head>

    <body>
        <div class="container">
            <div class="row">
                <div class="col mb-2" style="background-color: rgb(129, 164, 213)">
                    <%@ include file="header.jsp" %>
                </div>
            </div>

            <div class="row my-4">
                <div class="col">
                    <nav>
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                            <li class="breadcrumb-item"><a href="worker_dashboard.do">Worker(Dashboard)</a></li>
                            <li class="breadcrumb-item">Show Deal</li>
                        </ol>
                    </nav>
                </div>
            </div>

            <div class="row bg-secondary bg-opacity-10 text-dark">
                <div class="col-md-4">
                    <c:choose>
                        <c:when test="${empty deal.work.logo}">
                            <img src="static/media/image/skill/${deal.work.skill.skillId}.jpg" alt="" srcset=""
                                height="400px" class="d-block w-100">
                        </c:when>
                        <c:otherwise>
                            <img src="show_image.do?path=${deal.work.imagePath}/logo/${deal.work.logo}" alt="" srcset=""
                                height="400px" class="d-block w-100">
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
                                        <th>Start Date </th>
                                        <td>: ${deal.startDate}</td>
                                    </tr>
                                    <tr class="fw-semibold fs-5">
                                        <th>End Date </th>
                                        <td>: 
                                            <c:choose>
                                                <c:when test="${empty deal.endDate}">
                                                    ---
                                                </c:when>
                                                <c:otherwise>
                                                    ${deal.endDate}
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr class="fw-semibold fs-5">
                                        <th>Work Status </th>
                                        <td>: ${deal.workStatus.name}</td>
                                        <td>
                                            <c:if test="${deal.workStatus.workStatusId == 1 || deal.workStatus.workStatusId==3}">
                                                <a href="update_work_status.do?deal_id=${deal.dealId}&work_status_id=${deal.workStatus.workStatusId + 1}" class="btn btn-primary">Update status</a>
                                            </c:if>
                                        </td>
                                    </tr>
                                    <tr class="fw-semibold fs-5">
                                        <th>Payment Status </th>
                                        <td>: ${deal.paymentStatus.name}</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>


            <c:if test="${deal.paymentStatus.paymentStatusId == 2 || deal.paymentStatus.paymentStatusId == 4}">
                <div class="row mt-2">
                    <div class="col-md border border-secondary bg-secondary rounded text-white">
                        <h4 class="text-center fw-bold">Message Box</h4>
                        <div class="row mt-4">
                            <div class="col text-center">
                                <p class="fs-5 fw-semibold">
                                    Client is Requesting to change the Payment Status : "<t:statusPrint var="${deal.paymentStatus.name}" />". If you are agree with Client then
                                    accept it otherwise if you not agree then reject it;
                                </p>
                            </div>
                        </div>
                        <div class="row justify-content-around mt-5 mb-2">
                            <div class="col-2">
                                <a href="update_payment_status.do?deal_id=${deal.dealId}&payment_status_id=${deal.paymentStatus.paymentStatusId - 1}"
                                    class="btn btn-danger">Rejected</a>
                            </div>
                            <div class="col-2">
                                <a href="update_payment_status.do?deal_id=${deal.dealId}&payment_status_id=${deal.paymentStatus.paymentStatusId + 1}"
                                    class="btn btn-primary">Accepted</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:if>

            <c:if test="${not empty review.reviewDate}">
                <div class="row mt-4 mb-5 bg-dark bg-opacity-10">
                    <div class="col-md">
                        <div class="row justify-content-center">
                            <div class="col-md-4">
                                <h1 class="text-center fw-bolder">Review</h1>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md">
                                <p class="fw-semibold fs-4">Date : ${review.reviewDate}</p>
                                <p class="fw-semibold fs-5">${review.message}</p>
                                <img src="static/media/image/rating/<t:num n='${review.rating}' />.png" alt="">
                            </div>
                        </div>
                    </div>
                </div>
            </c:if>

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