package cn.ecommerce.reports;

import net.sf.jasperreports.engine.*;

import java.io.File;

public class ReportCompiler {
    public static void main(String[] args) {
        try {
            String jrxmlFile = "C:\\Users\\abhis\\Documents\\BCS\\farmkart-web/reports/sales_report.jrxml";
            JasperCompileManager.compileReportToFile(jrxmlFile);
            System.out.println("Report compiled successfully!");
        } catch (JRException e) {
            e.printStackTrace();
        }
    }
}
