<%@ Page Title="" Language="C#" MasterPageFile="~/user/index.Master" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="cafe_temp.user.menu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
     <section class="menu-header">
      <div class="container">
          <h1>Our Menu</h1>
          <p>Discover our delicious selection of coffee, pastries, and more</p>
      </div>
  </section>

  <!-- Search Bar -->
  <section class="search-section">
      <div class="container">
          <div class="search-container">
              <input type="text" id="menuSearch" placeholder="Search for food or drinks...">
              <button class="search-btn">
                  <i class="fas fa-search"></i>
              </button>
          </div>
      </div>
  </section>

  <!-- Menu Categories -->
  <section class="menu-categories">
      <div class="container">
          <div class="category-tabs">
              <button class="category-tab active" data-category="all">All Items</button>
              <button class="category-tab" data-category="coffee">Coffee</button>
              <button class="category-tab" data-category="pastries">Pastries</button>
              <button class="category-tab" data-category="sandwiches">Sandwiches</button>
              <button class="category-tab" data-category="beverages">Beverages</button>
          </div>
      </div>
  </section>

  <!-- Menu Items -->
  <section class="menu-items">
      <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" CellPadding="3" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" GridLines="Both" OnItemCommand="DataList1_ItemCommand" >
     <FooterStyle BackColor="White" ForeColor="#000066" />
     <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
     <ItemStyle ForeColor="#000066" />
     <ItemTemplate>
         <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("image") %>' Height="100" Width="100" />
         <br>
         <br>
         <br>
         <br>
         <br>
         <br></br>
         Product Name:
         <asp:Label ID="Label1" runat="server" Text='<%# Eval("ItemName") %>'></asp:Label>
         <br>
         <br>price:
         <asp:Label ID="Label2" runat="server" Text='<%# Eval("price") %>'></asp:Label>
         <br>
         <br>
         <asp:LinkButton ID="btnViewDetails" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_view"  Text="View Details"></asp:LinkButton>
         <br>
         <asp:LinkButton ID="LinkButton3" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_add">Add to Cart</asp:LinkButton>
         <br>
         </ItemTemplate>
     <SelectedItemStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
 </asp:DataList>
  </section>

  <!-- Cart Sidebar -->
  <div class="cart-sidebar" id="cartSidebar">
      <div class="cart-header">
          <h3>Shopping Cart</h3>
          <button class="close-cart" id="closeCart">
              <i class="fas fa-times"></i>
          </button>
      </div>
      <div class="cart-items" id="cartItems">
          <!-- Cart items will be added here dynamically -->
      </div>
      <div class="cart-footer">
          <div class="cart-total">
              <strong>Total: $<span id="cartTotal">0.00</span></strong>
          </div>
          <button class="btn btn-primary checkout-btn">Checkout</button>
      </div>
  </div>
</asp:Content>

