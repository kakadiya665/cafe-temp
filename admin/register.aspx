<%@ Page Title="" Language="C#" MasterPageFile="~/admin/register.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="cafe_temp.admin.register1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <section class="auth-section">
        <div class="auth-container">
            <div class="auth-card">
                <div class="auth-header">
                    <div class="admin-badge">
                        <i class="fas fa-user-shield"></i>
                    </div>
                    <h1>Admin Registration</h1>
                    <p>
                        Create a new administrator account</p>
                </div>
                <form id="adminRegisterForm" class="auth-form">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="firstName">
                            <i class="fas fa-user"></i>First Name
                            </label>
                            <%--<input type="text" id="firstName" name="firstName" placeholder="Enter first name" required>--%>
                            <asp:TextBox ID="firstName" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="lastName">
                            <i class="fas fa-user"></i>Last Name
                            </label>
                            <%--<input type="text" id="lastName" name="lastName" placeholder="Enter last name" required>--%>
                            <asp:TextBox ID="lastName" runat="server"></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="adminEmail">
                        <i class="fas fa-envelope"></i>Email Address
                        </label>
                        <%--<input type="email" id="adminEmail" name="email" placeholder="admin@cafedelight.com" required>--%>
                        <asp:TextBox ID="adminEmail" runat="server"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="adminPhone">
                        <i class="fas fa-phone"></i>Phone Number
                        </label>
                        <%--<input type="tel" id="adminPhone" name="phone" placeholder="+1 (555) 123-4567" required>--%>
                        <asp:TextBox ID="adminPhone" runat="server"></asp:TextBox>
                    </div>
                  <%--  <div class="form-group">
                        <label for="adminRole">
                        <i class="fas fa-briefcase"></i>Admin Role
                        </label>
                        <select id="adminRole" name="role" required>
                            <option value="">Select Role</option>
                            <option value="super-admin">Super Administrator</option>
                            <option value="admin">Administrator</option>
                            <option value="manager">Manager</option>
                            <option value="staff">Staff</option>
                        </select>
                    </div>--%>
                    <div class="form-group">
                        <label for="adminPassword">
                        <i class="fas fa-lock"></i>Password
                        </label>
                        <div class="password-input">
                           <%-- <input type="password" id="adminPassword" name="password" placeholder="Create a strong password" required>--%>
                            <asp:TextBox ID="adminPassword" runat="server"></asp:TextBox>
                            <button type="button" class="toggle-password" id="togglePassword">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                        <div class="password-strength" id="passwordStrength">
                            <div class="strength-bar">
                            </div>
                            <span class="strength-text"></span>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="confirmPassword">
                        <i class="fas fa-lock"></i>Confirm Password
                        </label>
                        <div class="password-input">
                            <%--<input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required>--%>
                            <asp:TextBox ID="confirmPassword" runat="server"></asp:TextBox>
                            <button type="button" class="toggle-password" id="toggleConfirmPassword">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                    </div>
                  <%--  <div class="form-group">
                        <label for="accessCode">
                        <i class="fas fa-key"></i>Admin Access Code
                        </label>
                        <input type="text" id="accessCode" name="accessCode" placeholder="Enter admin access code" required> <small class="form-hint">Contact the super administrator for the access code</small>
                    </div>
                    <div class="form-options">
                        <label class="checkbox-label">
                        <input type="checkbox" name="terms" required> <span>I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a></span>
                        </label>
                        &nbsp;</div>--%>
                   <%-- <button type="submit" class="btn btn-primary btn-full">
                        <i class="fas fa-user-plus"></i>Create Admin Account
                    </button>--%>
                    <asp:Button ID="btncaa" class="btn btn-primary btn-full" runat="server" Text="Create Admin Account" OnClick="btncaa_Click" />
                </form>
                <div class="auth-footer">
                    <p>
                        Already have an admin account? <a href="login.html">Login here</a></p>
                    <div class="security-notice">
                        <i class="fas fa-shield-alt"></i>
                        <p>
                            All admin registrations are logged and require approval from a super administrator.</p>
                    </div>
                    <div class="demo-credentials">
                        <p>
                            <strong>Demo Access Code:</strong> CAFE2024ADMIN</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

