package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.*;
import java.util.List;

import org.apache.commons.fileupload.servlet.ServletFileUpload;

import models.Role;
import models.User;

import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;

@WebServlet("/upload_work_image.do")
public class UploadWorkImageServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        ServletContext context = getServletContext();
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String nextPage = "login.do?role_id=1";
        if (user != null) {
            String workId = request.getParameter("work_id");
            if (ServletFileUpload.isMultipartContent(request)) {
                ServletFileUpload sfu = new ServletFileUpload(new DiskFileItemFactory());
                try {
                    List<FileItem> items = sfu.parseRequest(request);
                    for (FileItem item : items) {
                        String uploadPath = context.getRealPath("/WEB-INF/uploads/" + (Role.types[user.getRole().getRoleId() - 1]).toLowerCase() +"/" + user.getEmail()+"/"+workId);
                        String fileName = item.getName();

                        File file = new File(uploadPath, fileName);

                        try {
                            item.write(file);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                } catch (FileUploadException e) {
                    e.printStackTrace();
                }
            }
            // nextPage = "show_work.do?work_id"+workId;
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}