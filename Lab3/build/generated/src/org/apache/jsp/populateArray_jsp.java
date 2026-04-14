package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.util.*;

public final class populateArray_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>Lab 3 - Task 3 (Table 3.1)</title>\n");
      out.write("        <style>\n");
      out.write("            table {\n");
      out.write("                width: 80%;\n");
      out.write("                border-collapse: collapse;\n");
      out.write("                margin-top: 20px;\n");
      out.write("            }\n");
      out.write("            th {\n");
      out.write("                background-color: #555555; /* Warna kelabu gelap */\n");
      out.write("                color: white;\n");
      out.write("                padding: 10px;\n");
      out.write("                border: 1px solid black;\n");
      out.write("            }\n");
      out.write("            td {\n");
      out.write("                padding: 10px;\n");
      out.write("                text-align: center;\n");
      out.write("                border: 1px solid black;\n");
      out.write("            }\n");
      out.write("        </style>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        <center>\n");
      out.write("            <h1>MAKLUMAT JAWATANKUASA KELAB</h1>\n");
      out.write("            <hr size=\"3\" color=\"black\">\n");
      out.write("            \n");
      out.write("            <br>\n");
      out.write("            <h2>Table 3.1: Sales Data</h2>\n");
      out.write("\n");
      out.write("            ");

                // Step 2: Menggunakan ArrayList untuk menyimpan data
                // Kita masukkan data mengikut baris (Salesman, Month, Sales)
                ArrayList<String[]> salesData = new ArrayList<String[]>();
                
                salesData.add(new String[]{"Adam", "January", "2500"});
                salesData.add(new String[]{"Muqri", "February", "3000"});
                salesData.add(new String[]{"Fatihah", "March", "1500"});
                salesData.add(new String[]{"Basyirah", "April", "4200"});
                salesData.add(new String[]{"Dalila", "May", "2800"});
            
      out.write("\n");
      out.write("\n");
      out.write("            ");
      out.write("\n");
      out.write("            <table>\n");
      out.write("                <thead>\n");
      out.write("                    <tr>\n");
      out.write("                        <th>Bil.</th>\n");
      out.write("                        <th>Salesman</th>\n");
      out.write("                        <th>Month</th>\n");
      out.write("                        <th>Sales (RM)</th>\n");
      out.write("                    </tr>\n");
      out.write("                </thead>\n");
      out.write("                <tbody>\n");
      out.write("                    ");

                        // Step 4: Loop untuk paparkan data dari ArrayList
                        for(int i=0; i < salesData.size(); i++) {
                            String[] row = salesData.get(i);
                    
      out.write("\n");
      out.write("                    <tr>\n");
      out.write("                        <td>");
      out.print( (i + 1) );
      out.write("</td>\n");
      out.write("                        <td>");
      out.print( row[0] );
      out.write("</td>\n");
      out.write("                        <td>");
      out.print( row[1] );
      out.write("</td>\n");
      out.write("                        <td>");
      out.print( row[2] );
      out.write("</td>\n");
      out.write("                    </tr>\n");
      out.write("                    ");

                        }
                    
      out.write("\n");
      out.write("                </tbody>\n");
      out.write("            </table>\n");
      out.write("            \n");
      out.write("            <br>\n");
      out.write("            <hr size=\"1\" color=\"grey\" width=\"80%\">\n");
      out.write("            <p><i>Sistem Pengurusan Jualan &copy; 2026</i></p>\n");
      out.write("        </center>\n");
      out.write("    </body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
