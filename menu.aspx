<%@ Page Title="" Language="C#" MasterPageFile="~/index.Master" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="cafe_temp.menu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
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
        <div class="container">
            <div class="menu-grid" id="menuGrid">
                <!-- Coffee Items -->
                <div class="menu-item" data-category="coffee">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Espresso" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Espresso</h3>
                        <p>Rich, full-bodied coffee shot</p>
                        <div class="item-price">$2.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Espresso" data-price="2.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="coffee">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1559056199-641a0ac8b55e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Americano" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Americano</h3>
                        <p>Espresso with hot water</p>
                        <div class="item-price">$3.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Americano" data-price="3.49">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="coffee">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1572442388796-11668a67e53e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Cappuccino" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Cappuccino</h3>
                        <p>Espresso with steamed milk foam</p>
                        <div class="item-price">$4.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Cappuccino" data-price="4.49">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="coffee">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1561047029-3000c68339ca?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Latte" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Latte</h3>
                        <p>Espresso with steamed milk</p>
                        <div class="item-price">$4.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Latte" data-price="4.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="coffee">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1578662996442-48f60103fc96?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Mocha" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Mocha</h3>
                        <p>Espresso with chocolate and steamed milk</p>
                        <div class="item-price">$5.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Mocha" data-price="5.49">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="coffee">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1461023058943-07fcbe16d735?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Iced Coffee" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Iced Coffee</h3>
                        <p>Cold coffee with ice</p>
                        <div class="item-price">$3.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Iced Coffee" data-price="3.99">Add to Cart</button>
                    </div>
                </div>

                <!-- Pastry Items -->
                <div class="menu-item" data-category="pastries">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1555507036-ab1f4038808a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Chocolate Croissant" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Chocolate Croissant</h3>
                        <p>Flaky pastry with chocolate filling</p>
                        <div class="item-price">$3.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Chocolate Croissant" data-price="3.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="pastries">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1486427944299-d1955d23e34d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Blueberry Muffin" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Blueberry Muffin</h3>
                        <p>Fresh muffin with blueberries</p>
                        <div class="item-price">$2.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Blueberry Muffin" data-price="2.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="pastries">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1578985545062-69928b1d9587?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Cinnamon Roll" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Cinnamon Roll</h3>
                        <p>Sweet roll with cinnamon and icing</p>
                        <div class="item-price">$4.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Cinnamon Roll" data-price="4.49">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="pastries">
                    <div class="item-image">
                        <img src="https://images.unsplash.com/photo-1499636136210-6f4ee915583e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Chocolate Chip Cookie" class="menu-image">
                    </div>
                    <div class="item-info">
                        <h3>Chocolate Chip Cookie</h3>
                        <p>Fresh baked cookie with chocolate chips</p>
                        <div class="item-price">$1.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Chocolate Chip Cookie" data-price="1.99">Add to Cart</button>
                    </div>
                </div>

                <!-- Sandwich Items -->
                <div class="menu-item" data-category="sandwiches">
                    <div class="item-image">
                        <i class="fas fa-hamburger"></i>
                    </div>
                    <div class="item-info">
                        <h3>Turkey Club</h3>
                        <p>Turkey, bacon, lettuce, tomato on sourdough</p>
                        <div class="item-price">$8.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Turkey Club" data-price="8.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="sandwiches">
                    <div class="item-image">
                        <i class="fas fa-hamburger"></i>
                    </div>
                    <div class="item-info">
                        <h3>Grilled Cheese</h3>
                        <p>Three cheese blend on artisan bread</p>
                        <div class="item-price">$6.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Grilled Cheese" data-price="6.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="sandwiches">
                    <div class="item-image">
                        <i class="fas fa-hamburger"></i>
                    </div>
                    <div class="item-info">
                        <h3>Veggie Wrap</h3>
                        <p>Fresh vegetables in a spinach tortilla</p>
                        <div class="item-price">$7.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Veggie Wrap" data-price="7.49">Add to Cart</button>
                    </div>
                </div>

                <!-- Beverage Items -->
                <div class="menu-item" data-category="beverages">
                    <div class="item-image">
                        <i class="fas fa-glass-whiskey"></i>
                    </div>
                    <div class="item-info">
                        <h3>Fresh Orange Juice</h3>
                        <p>Freshly squeezed orange juice</p>
                        <div class="item-price">$3.99</div>
                        <button class="btn btn-small add-to-cart" data-item="Fresh Orange Juice" data-price="3.99">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="beverages">
                    <div class="item-image">
                        <i class="fas fa-glass-whiskey"></i>
                    </div>
                    <div class="item-info">
                        <h3>Green Tea</h3>
                        <p>Premium green tea leaves</p>
                        <div class="item-price">$2.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Green Tea" data-price="2.49">Add to Cart</button>
                    </div>
                </div>

                <div class="menu-item" data-category="beverages">
                    <div class="item-image">
                        <i class="fas fa-glass-whiskey"></i>
                    </div>
                    <div class="item-info">
                        <h3>Hot Chocolate</h3>
                        <p>Rich hot chocolate with whipped cream</p>
                        <div class="item-price">$4.49</div>
                        <button class="btn btn-small add-to-cart" data-item="Hot Chocolate" data-price="4.49">Add to Cart</button>
                    </div>
                </div>
            </div>
        </div>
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

