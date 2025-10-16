<%@ Page Title="" Language="C#" MasterPageFile="~/admin/login.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="cafe_temp.admin.login1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <section class="auth-section">
        <div class="auth-container">
            <div class="auth-card">
                <div class="auth-header">
                    <div class="admin-badge">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h1>Admin Login</h1>
                    <p>
                        Access the administrative dashboard</p>
                </div>
                <form id="adminLoginForm" class="auth-form">
                    <div class="form-group">
                        <label for="adminEmail">
                        <i class="fas fa-envelope"></i>Email Address
                        </label>
                        <%--<input type="email" id="adminEmail" name="email" placeholder="admin@cafedelight.com" required>--%>
                        <asp:TextBox ID="adminEmail" runat="server"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="adminPassword">
                        <i class="fas fa-lock"></i>Password
                        </label>
                        <div class="password-input">
                            <%--<input type="password" id="adminPassword" name="password" placeholder="Enter your password" required>--%>
                            <asp:TextBox ID="adminPassword" runat="server"></asp:TextBox>
                            <button type="button" class="toggle-password" id="togglePassword">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                    </div>
                    <div class="form-options">
                        <label class="checkbox-label">
                        <input type="checkbox" name="remember"> <span>Remember me</span>
                        </label>
                        &nbsp;<a href="#" class="forgot-password">Forgot password?</a>
                    </div>
                   <%-- <button type="submit" class="btn btn-primary btn-full">
                        <i class="fas fa-sign-in-alt"></i>Login to Dashboard
                    </button>--%>
                    <asp:Button ID="Button1" runat="server" class="btn btn-primary btn-full" Text="Login to Dashboard" OnClick="Button1_Click" />
                </form>
                <div class="auth-footer">
                    <p>
                        Need an admin account? <a href="register.html">Register here</a></p>
                    <div class="security-notice">
                        <i class="fas fa-info-circle"></i>
                        <p>
                            This area is restricted to authorized administrators only. All login attempts are logged.</p>
                    </div>
                    <div class="demo-credentials">
                        <p>
                            <strong>Demo Credentials:</strong></p>
                        <p>
                            Email: admin@cafedelight.com</p>
                        <p>
                            Password: admin123</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

