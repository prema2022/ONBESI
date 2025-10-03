<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="net.esi.model.ReportedComment" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Reported Comments</title>

    <!-- -------------------------------------------------
         INTERNAL CSS – everything lives in this block
         ------------------------------------------------- -->
    <style>
        /* -------------------------------------------------
           Page layout & typography
           ------------------------------------------------- */
        body {
            font-family:      Arial, Helvetica, sans-serif;
            background-color: #f9f9f9;
            margin:           0;
            padding:          20px;
            color:            #333;
        }

        h2 {
            text-align:   center;
            color:        #2c3e50;
            margin-bottom: 30px;
        }

        /* -------------------------------------------------
           Table styling
           ------------------------------------------------- */
        table {
            width:               100%;
            max-width:           1200px;
            margin:              0 auto 30px auto;
            border-collapse:     collapse;
            background-color:    #fff;
            box-shadow:          0 2px 8px rgba(0,0,0,0.1);
        }

        th, td {
            padding:      12px 15px;
            text-align:   left;
        }

        thead {
            background-color: #2c3e50;
            color:            #fff;
        }

        tbody tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tbody tr:hover {
            background-color: #e8f4fd;
        }

        th {
            font-weight: normal;
        }

        /* -------------------------------------------------
           Form & button styling (inside the Actions column)
           ------------------------------------------------- */
        .action-form {
            display:        inline-block;
            margin-right:   8px;            /* space between the two forms */
        }

        .action-form select {
            padding:        4px 8px;
            border:         1px solid #bbb;
            border-radius:  3px;
            background:     #fff;
        }

        .action-form button {
            padding:          6px 12px;
            margin-left:      4px;
            border:           none;
            border-radius:    3px;
            cursor:           pointer;
            font-size:        0.9rem;
        }

        /* Specific colours for each action */
        .btn-update {
            background-color: #27ae60;   /* green */
            color:            #fff;
        }

        .btn-delete {
            background-color: #e74c3c;   /* red */
            color:            #fff;
        }

        .btn-update:hover,
        .btn-delete:hover {
            opacity: 0.9;
        }

        /* -------------------------------------------------
           Message when there are no reports
           ------------------------------------------------- */
        .empty-msg {
            text-align:   center;
            font-size:    1.1rem;
            color:        #777;
            margin-top:   40px;
        }
    </style>
</head>

<body>
<h2>Reported Comments</h2>

<%
    List<ReportedComment> reports =
            (List<ReportedComment>) request.getAttribute("reportedComments");

    if (reports != null && !reports.isEmpty()) {
%>
    <table>
        <thead>
            <tr>
                <th>Report ID</th>
                <th>Comment ID</th>
                <th>Comment Content</th>
                <th>Reason</th>
                <th>Report Date</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (ReportedComment r : reports) {
        %>
            <tr>
                <td><%= r.getReportId() %></td>
                <td><%= r.getCommentId() %></td>
                <td><%= r.getCommentContent() %></td>
                <td><%= r.getReason() %></td>
                <td><%= r.getReportDate() %></td>
                <td><%= r.getStatus() %></td>
                <td>

                    <!-- ---------- Update status ---------- -->
                    <form class="action-form" method="post"
                          action="resolveReport">
                        <input type="hidden"
                               name="commentId"
                               value="<%= r.getCommentId() %>" />
                        <select name="newStatus">
                            <option value="VISIBLE">Mark Visible</option>
                            <option value="HIDDEN">Hide Comment</option>
                        </select>
                        <button type="submit"
                                class="btn-update">Update Status</button>
                    </form>

                    <!-- ---------- Delete comment ---------- -->
                    <form class="action-form" method="post"
                          action="deleteComment"
                          onsubmit="return confirm('Delete this comment?');">
                        <input type="hidden"
                               name="commentId"
                               value="<%= r.getCommentId() %>" />
                        <button type="submit"
                                class="btn-delete">Delete Comment</button>
                    </form>

                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
<%
    } else {
%>
    <p class="empty-msg">No reported comments.</p>
<%
    }
%>

</body>
</html>
