package controllers;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import java.io.File;
import java.io.IOException;
import java.util.List;

import models.Role;
import models.User;
import models.Work;

@WebServlet("/upload_logo_work.do")
public class UploadLogoWorkServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        ServletContext context = getServletContext();
        User user = (User) session.getAttribute("user");
        String nextPage = "index.jsp";
        if(user != null) {
            Integer workId=null;
            if(ServletFileUpload.isMultipartContent(request)) {
                ServletFileUpload sfu = new ServletFileUpload(new DiskFileItemFactory());
                try {
                    List<FileItem> items = sfu.parseRequest(request);
                    for (FileItem item : items) {

                        if(item.isFormField()) {
                            workId = Integer.parseInt(item.getString());
                        } else {
                            String uploadPath = context.getRealPath("WEB-INF/uploads/"+ Role.types[user.getRole().getRoleId() -1].toLowerCase() + "/" + user.getEmail() + "/" + workId +"/logo");
                            String fileName = item.getName();
                            if(Work.uploadLogo(fileName,workId)) {
                            File file = new File(uploadPath, fileName);
                            try {
                                item.write(file);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }
                        }
                    }
                } catch (FileUploadException e) {
                    e.printStackTrace();
                }
            }
            nextPage = "worker_dashboard.do";
        }
        response.sendRedirect(nextPage);
    }
}
