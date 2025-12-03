package com.example.controller;

import com.example.model.Customer;
import com.example.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "CustomerServlet", urlPatterns = {"/customers", "/customers/new", "/customers/insert", "/customers/delete", "/customers/edit", "/customers/update"})
public class CustomerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();

        try {
            switch (action) {
                case "/customers/new":
                    showNewForm(request, response);
                    break;
                case "/customers/insert":
                    insertCustomer(request, response);
                    break;
                case "/customers/delete":
                    deleteCustomer(request, response);
                    break;
                case "/customers/edit":
                    showEditForm(request, response);
                    break;
                case "/customers/update":
                    updateCustomer(request, response);
                    break;
                default:
                    listCustomers(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void listCustomers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Customer> listCustomers = em.createQuery("SELECT c FROM Customer c", Customer.class).getResultList();
            request.setAttribute("listCustomers", listCustomers);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/customer-list.jsp");
            dispatcher.forward(request, response);
        } finally {
            em.close();
        }
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/customer-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Customer existingCustomer = em.find(Customer.class, id);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/customer-form.jsp");
            request.setAttribute("customer", existingCustomer);
            dispatcher.forward(request, response);
        } finally {
            em.close();
        }
    }

    private void insertCustomer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String nombre = request.getParameter("nombreCompleto");
        String documento = request.getParameter("documentoIdentidad");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");
        boolean esFrecuente = request.getParameter("esFrecuente") != null;
        LocalDate fechaInscripcion = LocalDate.parse(request.getParameter("fechaInscripcion"));
        int puntos = Integer.parseInt(request.getParameter("puntosAcumulados"));

        Customer newCustomer = new Customer();
        newCustomer.setNombreCompleto(nombre);
        newCustomer.setDocumentoIdentidad(documento);
        newCustomer.setCorreo(correo);
        newCustomer.setTelefono(telefono);
        newCustomer.setEsFrecuente(esFrecuente);
        newCustomer.setFechaInscripcion(fechaInscripcion);
        newCustomer.setPuntosAcumulados(puntos);

        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction transaction = em.getTransaction();
        try {
            transaction.begin();
            em.persist(newCustomer);
            transaction.commit();
        } catch (Exception e) {
            if (transaction.isActive()) transaction.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
        response.sendRedirect(request.getContextPath() + "/customers");
    }

    private void updateCustomer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombreCompleto");
        String documento = request.getParameter("documentoIdentidad");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");
        boolean esFrecuente = request.getParameter("esFrecuente") != null;
        LocalDate fechaInscripcion = LocalDate.parse(request.getParameter("fechaInscripcion"));
        int puntos = Integer.parseInt(request.getParameter("puntosAcumulados"));

        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction transaction = em.getTransaction();
        try {
            transaction.begin();
            Customer customer = em.find(Customer.class, id);
            customer.setNombreCompleto(nombre);
            customer.setDocumentoIdentidad(documento);
            customer.setCorreo(correo);
            customer.setTelefono(telefono);
            customer.setEsFrecuente(esFrecuente);
            customer.setFechaInscripcion(fechaInscripcion);
            customer.setPuntosAcumulados(puntos);
            transaction.commit();
        } catch (Exception e) {
            if (transaction.isActive()) transaction.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
        response.sendRedirect(request.getContextPath() + "/customers");
    }

    private void deleteCustomer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction transaction = em.getTransaction();
        try {
            transaction.begin();
            
            em.createNativeQuery("DELETE FROM order_item WHERE order_id IN (SELECT id FROM \"order\" WHERE customer_id = ?)")
              .setParameter(1, id)
              .executeUpdate();

            em.createNativeQuery("DELETE FROM \"order\" WHERE customer_id = ?")
              .setParameter(1, id)
              .executeUpdate();

            Customer customer = em.find(Customer.class, id);
            if (customer != null) {
                em.remove(customer);
            }
            
            transaction.commit();
            response.sendRedirect(request.getContextPath() + "/customers");
        } catch (Exception e) {
            if (transaction.isActive()) transaction.rollback();
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/customers?error=Error deleting customer: " + e.getMessage());
        } finally {
            em.close();
        }
    }
}

