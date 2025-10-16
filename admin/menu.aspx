<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="cafe_temp.admin.menu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <div class="admin-main">
        <form id="menuItemForm" enctype="multipart/form-data">
            <!-- Image Upload Section -->
            <div class="form-group">
                <label for="itemImage">Item Image</label>
                <div class="image-upload-container">
                    <%--<div class="image-preview" id="imagePreview">
                        <i class="fas fa-image"></i>
                        <p>Click to upload image</p>
                    </div>
                    <input type="file" id="itemImage" name="image" accept="image/*" style="display: none;">--%>
                    <asp:FileUpload ID="itemImage" runat="server" />
                </div>
                <small class="form-hint">Recommended: 400x400px, Max 2MB</small>
            </div>

            <div class="form-group">
                <label for="itemName">Item Name *</label>
                <%--<input type="text" id="itemName" name="name" placeholder="e.g., Caramel Latte" required>--%>
                <asp:TextBox ID="itemName" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="itemCategory">Category *</label>
                <%-- <select id="itemCategory" name="category" required>
                    <option value="">Select Category</option>
                    <option value="coffee">Coffee</option>
                    <option value="pastries">Pastries</option>
                    <option value="sandwiches">Sandwiches</option>
                    <option value="beverages">Beverages</option>
                </select>--%>
                <asp:DropDownList ID="itemCategory" runat="server">
                    <asp:ListItem>Select Category</asp:ListItem>
                    <asp:ListItem>Coffee</asp:ListItem>
                    <asp:ListItem>Pastries</asp:ListItem>
                    <asp:ListItem>Sandwiches</asp:ListItem>
                    <asp:ListItem>Beverages</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label for="itemPrice">Price ($) *</label>
                <%--<input type="number" id="itemPrice" name="price" step="0.01" placeholder="0.00" required>--%>
                <asp:TextBox ID="itemPrice" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="itemDescription">Description</label>
                <%--<textarea id="itemDescription" name="description" rows="3" placeholder="Describe your menu item..."></textarea>--%>
                <asp:TextBox ID="itemDescription" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="itemStatus">Status</label>
                <%-- <select id="itemStatus" name="status">
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                </select>--%>
                <asp:DropDownList ID="itemStatus" runat="server">
                     <asp:ListItem>Active</asp:ListItem>
                    <asp:ListItem>Inactive</asp:ListItem>
                </asp:DropDownList>


                <%-- <button type="button" class="btn btn-primary" id="saveMenuItem">Save Item</button>--%>
                <asp:Button ID="saveMenuItem" class="btn btn-primary" runat="server" Text="Save Item" OnClick="saveMenuItem_Click" />
            </div>
        </form>
    </div>
</asp:Content>

