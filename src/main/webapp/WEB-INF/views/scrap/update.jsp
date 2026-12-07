<%-- 
    Document   : update
    Created on : Dec 2, 2026, 11:12:05 AM
    Author     : zbqb9x
--%>

<%@page contentType="text/html;charset=UTF-8" %>
<%@include file="/WEB-INF/base/taglibs.jsp" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<s:layout-render name="/WEB-INF/base/base.jsp">
    <s:layout-component name="page_css">
        <link rel="stylesheet" href="${contextPath}/resources/statflow/vendor/datatables/dataTables.bs5.css">
        <link rel="stylesheet" href="${contextPath}/resources/statflow/vendor/datatables/dataTables.bs5-custom.css">
        <link rel="stylesheet" href="${contextPath}/resources/statflow/vendor/datatables/buttons/dataTables.bs5-custom.css">
        <link rel="stylesheet" href="${contextPath}/resources/statflow/vendor/bs-select/bs-select.css">
        <link rel="stylesheet" href="${contextPath}/resources/statflow/vendor/daterange/daterange.css">
    </s:layout-component>
    <s:layout-component name="page_css_inline">

    </s:layout-component>
    <s:layout-component name="page_container">
        <div class="content-wrapper">

            <div class="row gx-4">
                <div class="col-sm-12 col-12">
                    <div class="card mb-4">
<!--                        <div class="card-header">
                            <h5 class="card-title">Scrap Details</h5>
                        </div>-->
                        <div class="card-body">
                            <!-- Row start -->
                            <form class="row g-3 align-items-center" role="form" action="${contextPath}/scrap/update" method="post">
                                <div class="card mb-3">
                                    <div class="card-header bg-primary text-white">Scrap Details</div>
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-4">
                                                <label>Hardware Type</label>
                                                <input type="text" class="form-control" value="${scrap.itemType}" readonly>
                                            </div>
                                            <div class="col-md-4">
                                                <label>Hardware ID</label>
                                                <input type="text" class="form-control" value="${scrap.itemName}" readonly>
                                            </div>
                                            <div class="col-md-4">
                                                <label>Requested By</label>
                                                <input type="text" class="form-control" value="${scrap.createdBy}" readonly>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-md-4">
                                                <label>Module</label>
                                                <input type="text" class="form-control" value="${scrap.module}" readonly>
                                            </div>
                                            <div class="col-md-4">
                                                <label>Sub Module</label>
                                                <input type="text" class="form-control" value="${scrap.subModule}" readonly>
                                            </div>
                                            <div class="col-md-4">
                                                <label>Request Date</label>
                                                <fmt:parseDate value="${scrap.createdDate}" pattern="yyyy-MM-dd HH:mm:ss" var="parsedDate"/>
                                                <fmt:formatDate value="${parsedDate}" pattern="dd MMMM yyyy hh:mm:ss a" var="formattedDate"/>
                                                <input type="text" class="form-control" value="${formattedDate}" readonly>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-md-4">
                                                <label>Status</label>
                                                <input type="text" class="form-control" value="${scrap.status}" readonly>
                                            </div>
                                            <div class="col-md-8">
                                                <label>Scrap Reason</label>
                                                <textarea class="form-control" readonly rows="4">${scrap.remark}</textarea>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="card">
                                    <div class="card-header bg-danger text-white">Manager Decision</div>
                                    <div class="card-body">
                                        <div class="form-group">
                                            <label>Manager Remark <span style="color:red">*</span></label>
                                            <textarea id="managerRemark" class="form-control" rows="4" placeholder="Please provide your decision remarks..."></textarea>
                                        </div>
                                        <div class="text-center d-flex justify-content-between mt-4">
                                            <button type="button" class="btn btn-danger btn-lg ml-2" onclick="rejectScrap()"> <i class="fa fa-times"></i> DECLINE REQUEST </button>
                                            <button type="button" class="btn btn-success btn-lg" onclick="approveScrap()"> <i class="fa fa-check"></i> APPROVE SCRAP</button>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- App Footer start -->
        <div class="app-footer">
            <img class="img3" src="${contextPath}/resources/onsemi logo.webp" alt="onsemi">
            <span>© HEATs 2025</span>
        </div>
    </s:layout-component>
    <s:layout-component name="page_js">
        <!-- Date Range JS -->
        <script src="${contextPath}/resources/statflow/vendor/daterange/daterange.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/daterange/custom-daterange.js"></script>

        <!-- Data Tables -->
        <script src="${contextPath}/resources/statflow/vendor/datatables/dataTables.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/dataTables.bootstrap.min.js"></script>

        <!-- Custom Data tables -->
        <script src="${contextPath}/resources/statflow/vendor/datatables/custom/custom-datatables.js"></script>

        <!-- DataTable Buttons -->
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/dataTables.buttons.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/jszip.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/dataTables.buttons.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/pdfmake.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/vfs_fonts.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/buttons.html5.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/buttons.print.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/datatables/buttons/buttons.colVis.min.js"></script>

        <!-- Bootstrap Select JS -->
        <script src="${contextPath}/resources/statflow/vendor/bs-select/bs-select.min.js"></script>
        <script src="${contextPath}/resources/statflow/vendor/bs-select/bs-select-custom.js"></script>
    </s:layout-component>
    <s:layout-component name="page_js_inline">
        <script>
            function approveScrap() {
                document.getElementById("action").value = "APPROVE";
                document.getElementById("scrapForm").submit();
            }

            function rejectScrap() {
                document.getElementById("action").value = "REJECT";
                document.getElementById("scrapForm").submit();
            }
        </script>
    </s:layout-component>
</s:layout-render>