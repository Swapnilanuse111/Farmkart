package cn.ecommerce.servlet;

import cn.ecommerce.connection.DbCon;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/chatbot")
public class ChatbotServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        String question = request.getParameter("question");
        if (question == null || question.trim().isEmpty()) {
            out.write("{\"reply\":\"Please ask a question.\"}");
            return;
        }

        String answer = searchDatabase(question);
        if (answer == null) {
            answer = "I'm sorry, I couldn't find an answer to your question. Please contact This Number For More Information-->9503441071.";
        }

        String escaped = answer.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n");
        out.write("{\"reply\":\"" + escaped + "\"}");
    }

    private String searchDatabase(String question) {
        List<String> keywords = extractKeywords(question);
        System.out.println("Keywords: " + keywords);

        // 1. Search products
        String result = searchTable("products", keywords);
        if (result != null) return result;

        // 2. Search agri_products
        result = searchTable("agri_products", keywords);
        if (result != null) return result;

        // 3. Search FAQ
        result = searchFAQ(keywords);
        if (result != null) return result;

        return null;
    }

    private List<String> extractKeywords(String question) {
        String[] words = question.toLowerCase().split("\\s+");
        List<String> keywords = new ArrayList<>();
        for (String w : words) {
            w = w.replaceAll("[^a-zA-Z0-9]", "");
            if (w.length() > 2 && !isStopWord(w)) {
                keywords.add(w);
            }
        }
        if (keywords.isEmpty()) {
            keywords.add(question.toLowerCase().replaceAll("[^a-zA-Z0-9]", ""));
        }
        return keywords;
    }

    private boolean isStopWord(String word) {
        String[] stopWords = {"what", "is", "the", "price", "of", "for", "and", "can", "i",
                "get", "how", "much", "tell", "me", "about", "benefits", "where", "when",
                "why", "who", "which", "are", "you", "your", "have", "has", "do", "does"};
        for (String sw : stopWords) {
            if (sw.equals(word)) return true;
        }
        return false;
    }

    private String searchTable(String tableName, List<String> keywords) {
        if (keywords.isEmpty()) return null;
        StringBuilder sql = new StringBuilder(
            "SELECT name, category, price, units, benefits FROM " + tableName + " WHERE ");
        for (int i = 0; i < keywords.size(); i++) {
            if (i > 0) sql.append(" OR ");
            sql.append("(LOWER(name) LIKE ? OR LOWER(category) LIKE ? OR LOWER(benefits) LIKE ?)");
        }
        sql.append(" LIMIT 1");

        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(sql.toString())) {
            int idx = 1;
            for (String kw : keywords) {
                String pattern = "%" + kw + "%";
                pst.setString(idx++, pattern);
                pst.setString(idx++, pattern);
                pst.setString(idx++, pattern);
            }
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                return String.format("**%s** (Category: %s)\nPrice: Rs %.2f per %s\nBenefits: %s",
                        rs.getString("name"), rs.getString("category"),
                        rs.getDouble("price"), rs.getString("units"),
                        rs.getString("benefits"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private String searchFAQ(List<String> keywords) {
        if (keywords.isEmpty()) return null;
        StringBuilder sql = new StringBuilder(
            "SELECT answer FROM faq WHERE ");
        for (int i = 0; i < keywords.size(); i++) {
            if (i > 0) sql.append(" OR ");
            sql.append("LOWER(question_keywords) LIKE ?");
        }
        sql.append(" LIMIT 1");

        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(sql.toString())) {
            int idx = 1;
            for (String kw : keywords) {
                pst.setString(idx++, "%" + kw + "%");
            }
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                return rs.getString("answer");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}