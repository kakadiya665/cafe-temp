<%@ Page Title="" Language="C#" MasterPageFile="~/index.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="cafe_temp.login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <section class="auth-header">
        <div class="container">
            <h1>Welcome Back</h1>
            <p>Sign in to your account or create a new one</p>
        </div>
    </section>

    <!-- Auth Section -->
   
                    <form class="auth-form" id="loginFormElement">
                        <div class="form-group">
                            <label for="loginEmail">Email Address</label>
                            <%--<input type="email" id="loginEmail" name="email" required>
                            <i class="fas fa-envelope input-icon"></i>--%>
                            <asp:TextBox ID="loginEmail" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="loginPassword">Password</label>
                           <%-- <input type="password" id="loginPassword" name="password" required>
                            <i class="fas fa-lock input-icon"></i>--%>
                            <asp:TextBox ID="loginPassword" runat="server"></asp:TextBox>
                        </div>
                       <%-- <div class="form-options">
                            <label class="checkbox-container">
                                <input type="checkbox" id="rememberMe">
                                <span class="checkmark"></span>
                                Remember me
                            </label>
                            <a href="#" class="forgot-password">Forgot Password?</a>
                        </div>--%>
                        <%--<button type="submit" class="btn btn-primary btn-full">Sign In</button>--%>
                        <asp:Button ID="btnSignin" class="btn btn-primary btn-full" runat="server" Text="Sign In" OnClick="btnSignin_Click" />
                        <div class="auth-divider">
                            <span>or</span>
                        </div>
                        <button type="button" class="btn btn-social">
                            <i class="fab fa-google"></i>
                            Continue with Google
                        </button>
                        <button type="button" class="btn btn-social">
                            <i class="fab fa-facebook"></i>
                            Continue with Facebook
                        </button>
                    </form>
                    
</asp:Content>

