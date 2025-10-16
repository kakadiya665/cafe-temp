<%@ Page Title="" Language="C#" MasterPageFile="~/index.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="cafe_temp.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">

    <h2>Create Account</h2>
    <p>Join our community and start your coffee journey!</p>

    <form class="auth-form" id="signupFormElement">
        <div class="form-row">
            <div class="form-group">
                <label for="signupFirstName">First Name</label>
               <%-- <input type="text" id="signupFirstName" name="firstName" required>
                <i class="fas fa-user input-icon"></i>--%>
                <asp:TextBox ID="signupFirstName" runat="server"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="signupLastName">Last Name</label>
                <%--<input type="text" id="signupLastName" name="lastName" required>
                <i class="fas fa-user input-icon"></i>--%>
                <asp:TextBox ID="signupLastName" runat="server"></asp:TextBox>
            </div>
        </div>
        <div class="form-group">
            <label for="signupEmail">Email Address</label>
           <%-- <input type="email" id="signupEmail" name="email" required>
            <i class="fas fa-envelope input-icon"></i>--%>
            <asp:TextBox ID="signupEmail" runat="server"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="signupPhone">Phone Number</label>
           <%-- <input type="tel" id="signupPhone" name="phone">
            <i class="fas fa-phone input-icon"></i>--%>
            <asp:TextBox ID="signupPhone" runat="server"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="signupPassword">Password</label>
           <%-- <input type="password" id="signupPassword" name="password" required>
            <i class="fas fa-lock input-icon"></i>--%>
            <asp:TextBox ID="signupPassword" runat="server"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="confirmPassword">Confirm Password</label>
            <%--<input type="password" id="confirmPassword" name="confirmPassword" required>
            <i class="fas fa-lock input-icon"></i>--%>
            <asp:TextBox ID="confirmPassword" runat="server"></asp:TextBox>
        </div>
       <%-- <div class="form-options">
            <label class="checkbox-container">
                <input type="checkbox" id="agreeTerms" required>
                <span class="checkmark"></span>
                I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a>
            </label>
        </div>--%>
        <%--<button type="submit" class="btn btn-primary btn-full">Create Account</button>--%>
        <asp:Button ID="btncreatacc" class="btn btn-primary btn-full" runat="server" Text="Create Account" OnClick="btncreatacc_Click" />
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

