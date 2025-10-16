// Global Variables
let cart = [];
let currentUser = null;
let isAdmin = false;

// Load user authentication state from localStorage
function loadUserState() {
    const savedUser = localStorage.getItem('cafeUser');
    const savedAdmin = localStorage.getItem('cafeAdmin');
    
    if (savedUser) {
        currentUser = JSON.parse(savedUser);
    }
    
    if (savedAdmin === 'true') {
        isAdmin = true;
    }
    
    // Double-check admin status based on email
    if (currentUser && currentUser.email === 'admin@cafedelight.com') {
        isAdmin = true;
        currentUser.name = 'Admin';
    }
    
    updateNavigation();
}

// Save user authentication state to localStorage
function saveUserState() {
    if (currentUser) {
        localStorage.setItem('cafeUser', JSON.stringify(currentUser));
    } else {
        localStorage.removeItem('cafeUser');
    }
    
    localStorage.setItem('cafeAdmin', isAdmin.toString());
}

// Update navigation based on authentication state
function updateNavigation() {
    const adminNavItem = document.getElementById('adminNavItem');
    const loginNavItem = document.getElementById('loginNavItem');
    const profileNavItem = document.getElementById('profileNavItem');
    const userName = document.getElementById('userName');
    
    
    if (currentUser) {
        // User is logged in
        if (loginNavItem) loginNavItem.style.display = 'none';
        if (profileNavItem) profileNavItem.style.display = 'block';
        if (userName) userName.textContent = currentUser.name || 'Profile';
        
        // Show admin link if user is admin
        if (isAdmin && adminNavItem) {
            adminNavItem.style.display = 'block';
        } else if (adminNavItem) {
            adminNavItem.style.display = 'none';
        }
    } else {
        // User is not logged in
        if (loginNavItem) loginNavItem.style.display = 'block';
        if (profileNavItem) profileNavItem.style.display = 'none';
        if (adminNavItem) adminNavItem.style.display = 'none';
    }
}

// DOM Elements
const cartIcon = document.getElementById('cartIcon');
const cartSidebar = document.getElementById('cartSidebar');
const cartOverlay = document.getElementById('cartOverlay');
const closeCart = document.getElementById('closeCart');
const cartItems = document.getElementById('cartItems');
const cartCount = document.getElementById('cartCount');
const cartTotal = document.getElementById('cartTotal');
const checkoutBtn = document.querySelector('.checkout-btn');

// Initialize the application
document.addEventListener('DOMContentLoaded', function() {
    loadUserState();
    initializeApp();
    loadCartFromStorage();
    updateCartDisplay();
    initProfileDropdown();
});

// Initialize application based on current page
function initializeApp() {
    const currentPage = window.location.pathname.split('/').pop();
    
    switch(currentPage) {
        case 'index.html':
        case '':
            initHomePage();
            break;
        case 'menu.html':
            initMenuPage();
            break;
        case 'contact.html':
            initContactPage();
            break;
        case 'book.html':
            initBookingPage();
            break;
        case 'login.html':
            initAuthPage();
            break;
        case 'admin.html':
            initAdminPage();
            break;
    }
    
    initCommonFeatures();
}

// Initialize common features across all pages
function initCommonFeatures() {
    // Mobile menu toggle
    const hamburger = document.querySelector('.hamburger');
    const navMenu = document.querySelector('.nav-menu');
    
    if (hamburger && navMenu) {
        hamburger.addEventListener('click', function() {
            navMenu.classList.toggle('active');
            hamburger.classList.toggle('active');
        });
    }
    
    // Cart functionality
    if (cartIcon) {
        cartIcon.addEventListener('click', function(e) {
            e.preventDefault();
            toggleCart();
        });
    }
    
    if (closeCart) {
        closeCart.addEventListener('click', toggleCart);
    }
    
    if (cartOverlay) {
        cartOverlay.addEventListener('click', toggleCart);
    }
    
    // Add to cart buttons
    document.addEventListener('click', function(e) {
        if (e.target.classList.contains('add-to-cart')) {
            const item = e.target.getAttribute('data-item');
            const price = parseFloat(e.target.getAttribute('data-price'));
            addToCart(item, price);
        }
    });
    
    // Admin link functionality
    const adminLink = document.querySelector('a[href="admin.html"]');
    if (adminLink) {
        adminLink.addEventListener('click', function(e) {
            e.preventDefault();
            handleAdminLinkClick();
        });
    }
    
    // FAQ functionality
    const faqItems = document.querySelectorAll('.faq-item');
    faqItems.forEach(item => {
        const question = item.querySelector('.faq-question');
        question.addEventListener('click', function() {
            item.classList.toggle('active');
        });
    });
}

// Handle admin link click
function handleAdminLinkClick() {
    if (!currentUser) {
        showNotification('Please login to access admin panel.', 'error');
        setTimeout(() => {
            window.location.href = 'login.html';
        }, 1500);
        return;
    }
    
    if (!isAdmin && currentUser.email !== 'admin@cafedelight.com') {
        showNotification('Access denied. Admin privileges required.', 'error');
        return;
    }
    
    // Redirect to admin page
    window.location.href = 'admin.html';
}

// Initialize profile dropdown functionality
function initProfileDropdown() {
    const profileLink = document.getElementById('profileLink');
    const ordersLink = document.getElementById('ordersLink');
    const bookingsLink = document.getElementById('bookingsLink');
    const logoutLink = document.getElementById('logoutLink');
    
    if (profileLink) {
        profileLink.addEventListener('click', function(e) {
            e.preventDefault();
            showProfileModal();
        });
    }
    
    if (ordersLink) {
        ordersLink.addEventListener('click', function(e) {
            e.preventDefault();
            showOrdersModal();
        });
    }
    
    if (bookingsLink) {
        bookingsLink.addEventListener('click', function(e) {
            e.preventDefault();
            showBookingsModal();
        });
    }
    
    if (logoutLink) {
        logoutLink.addEventListener('click', function(e) {
            e.preventDefault();
            handleLogout();
        });
    }
}

// Handle user logout
function handleLogout() {
    if (confirm('Are you sure you want to logout?')) {
        currentUser = null;
        isAdmin = false;
        saveUserState();
        updateNavigation();
        showNotification('Logged out successfully!', 'success');
        
        // Clear cart if needed
        // cart = [];
        // updateCartDisplay();
        // saveCartToStorage();
    }
}

// Show profile modal
function showProfileModal() {
    if (!currentUser) {
        showNotification('Please login to view your profile', 'error');
        return;
    }
    
    const modal = document.createElement('div');
    modal.className = 'modal active';
    modal.innerHTML = `
        <div class="modal-content">
            <div class="modal-header">
                <h2>My Profile</h2>
                <button class="close-modal" onclick="this.closest('.modal').remove()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <div class="profile-info">
                    <div class="profile-avatar">
                        <i class="fas fa-user"></i>
                    </div>
                    <div class="profile-details">
                        <h3>${currentUser.name}</h3>
                        <p><strong>Email:</strong> ${currentUser.email}</p>
                        <p><strong>Role:</strong> ${isAdmin ? 'Administrator' : 'Customer'}</p>
                        <p><strong>Member Since:</strong> ${new Date().toLocaleDateString()}</p>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="this.closest('.modal').remove()">Close</button>
                <button class="btn btn-primary" onclick="editProfile()">Edit Profile</button>
            </div>
        </div>
    `;
    
    document.body.appendChild(modal);
    
    // Add modal overlay
    const overlay = document.createElement('div');
    overlay.className = 'modal-overlay active';
    overlay.onclick = () => modal.remove();
    document.body.appendChild(overlay);
}

// Show orders modal
function showOrdersModal() {
    if (!currentUser) {
        showNotification('Please login to view your orders', 'error');
        return;
    }
    
    const modal = document.createElement('div');
    modal.className = 'modal active';
    modal.innerHTML = `
        <div class="modal-content">
            <div class="modal-header">
                <h2>My Orders</h2>
                <button class="close-modal" onclick="this.closest('.modal').remove()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <div class="orders-list">
                    <div class="order-item">
                        <div class="order-info">
                            <h4>Order #1234</h4>
                            <p>2x Latte, 1x Croissant</p>
                            <p class="order-date">January 15, 2024</p>
                        </div>
                        <div class="order-status">
                            <span class="status completed">Completed</span>
                            <p class="order-total">$12.97</p>
                        </div>
                    </div>
                    <div class="order-item">
                        <div class="order-info">
                            <h4>Order #1235</h4>
                            <p>1x Cappuccino</p>
                            <p class="order-date">January 14, 2024</p>
                        </div>
                        <div class="order-status">
                            <span class="status pending">Pending</span>
                            <p class="order-total">$4.49</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="this.closest('.modal').remove()">Close</button>
            </div>
        </div>
    `;
    
    document.body.appendChild(modal);
    
    // Add modal overlay
    const overlay = document.createElement('div');
    overlay.className = 'modal-overlay active';
    overlay.onclick = () => modal.remove();
    document.body.appendChild(overlay);
}

// Show bookings modal
function showBookingsModal() {
    if (!currentUser) {
        showNotification('Please login to view your bookings', 'error');
        return;
    }
    
    const modal = document.createElement('div');
    modal.className = 'modal active';
    modal.innerHTML = `
        <div class="modal-content">
            <div class="modal-header">
                <h2>My Bookings</h2>
                <button class="close-modal" onclick="this.closest('.modal').remove()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <div class="bookings-list">
                    <div class="booking-item">
                        <div class="booking-info">
                            <h4>Table for 4</h4>
                            <p>January 20, 2024 at 7:00 PM</p>
                            <p class="booking-special">Special occasion</p>
                        </div>
                        <div class="booking-status">
                            <span class="status confirmed">Confirmed</span>
                        </div>
                    </div>
                    <div class="booking-item">
                        <div class="booking-info">
                            <h4>Table for 2</h4>
                            <p>January 22, 2024 at 6:30 PM</p>
                            <p class="booking-special">Window seat requested</p>
                        </div>
                        <div class="booking-status">
                            <span class="status pending">Pending</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="this.closest('.modal').remove()">Close</button>
                <button class="btn btn-primary" onclick="window.location.href='book.html'">Book New Table</button>
            </div>
        </div>
    `;
    
    document.body.appendChild(modal);
    
    // Add modal overlay
    const overlay = document.createElement('div');
    overlay.className = 'modal-overlay active';
    overlay.onclick = () => modal.remove();
    document.body.appendChild(overlay);
}

// Edit profile function
function editProfile() {
    showNotification('Profile editing functionality would be implemented here', 'info');
}

// Home Page Functions
function initHomePage() {
    // Add smooth scrolling for anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
}

// Menu Page Functions
function initMenuPage() {
    const searchInput = document.getElementById('menuSearch');
    const categoryTabs = document.querySelectorAll('.category-tab');
    const menuItems = document.querySelectorAll('.menu-item');
    
    // Search functionality
    if (searchInput) {
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            filterMenuItems(searchTerm, menuItems);
        });
    }
    
    // Category filtering
    categoryTabs.forEach(tab => {
        tab.addEventListener('click', function() {
            // Remove active class from all tabs
            categoryTabs.forEach(t => t.classList.remove('active'));
            // Add active class to clicked tab
            this.classList.add('active');
            
            const category = this.getAttribute('data-category');
            filterByCategory(category, menuItems);
        });
    });
}

function filterMenuItems(searchTerm, menuItems) {
    menuItems.forEach(item => {
        const itemName = item.querySelector('h3').textContent.toLowerCase();
        const itemDescription = item.querySelector('p').textContent.toLowerCase();
        
        if (itemName.includes(searchTerm) || itemDescription.includes(searchTerm)) {
            item.style.display = 'block';
            item.style.animation = 'fadeInUp 0.5s ease';
        } else {
            item.style.display = 'none';
        }
    });
}

function filterByCategory(category, menuItems) {
    menuItems.forEach(item => {
        const itemCategory = item.getAttribute('data-category');
        
        if (category === 'all' || itemCategory === category) {
            item.style.display = 'block';
            item.style.animation = 'fadeInUp 0.5s ease';
        } else {
            item.style.display = 'none';
        }
    });
}

// Contact Page Functions
function initContactPage() {
    const contactForm = document.getElementById('contactForm');
    
    if (contactForm) {
        contactForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleContactForm();
        });
    }
}

function handleContactForm() {
    const formData = new FormData(document.getElementById('contactForm'));
    const data = Object.fromEntries(formData);
    
    // Simulate form submission
    showNotification('Thank you for your message! We\'ll get back to you soon.', 'success');
    document.getElementById('contactForm').reset();
}

// Booking Page Functions
function initBookingPage() {
    const bookingForm = document.getElementById('bookingForm');
    const confirmationModal = document.getElementById('confirmationModal');
    const modalOverlay = document.getElementById('modalOverlay');
    const closeModal = document.getElementById('closeModal');
    const confirmClose = document.getElementById('confirmClose');
    
    if (bookingForm) {
        bookingForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleBookingForm();
        });
    }
    
    // Set minimum date to today
    const dateInput = document.getElementById('date');
    if (dateInput) {
        const today = new Date().toISOString().split('T')[0];
        dateInput.setAttribute('min', today);
    }
    
    // Modal functionality
    if (closeModal) {
        closeModal.addEventListener('click', closeBookingModal);
    }
    
    if (confirmClose) {
        confirmClose.addEventListener('click', closeBookingModal);
    }
    
    if (modalOverlay) {
        modalOverlay.addEventListener('click', closeBookingModal);
    }
}

function handleBookingForm() {
    const formData = new FormData(document.getElementById('bookingForm'));
    const data = Object.fromEntries(formData);
    
    // Validate form
    if (!validateBookingForm(data)) {
        return;
    }
    
    // Show confirmation modal
    showBookingConfirmation(data);
}

function validateBookingForm(data) {
    const requiredFields = ['firstName', 'lastName', 'email', 'phone', 'date', 'time', 'guests'];
    
    for (let field of requiredFields) {
        if (!data[field]) {
            showNotification(`Please fill in the ${field} field.`, 'error');
            return false;
        }
    }
    
    // Validate email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(data.email)) {
        showNotification('Please enter a valid email address.', 'error');
        return false;
    }
    
    // Validate phone
    const phoneRegex = /^[\+]?[1-9][\d]{0,15}$/;
    if (!phoneRegex.test(data.phone.replace(/\D/g, ''))) {
        showNotification('Please enter a valid phone number.', 'error');
        return false;
    }
    
    return true;
}

function showBookingConfirmation(data) {
    // Populate confirmation modal
    document.getElementById('confirmName').textContent = `${data.firstName} ${data.lastName}`;
    document.getElementById('confirmEmail').textContent = data.email;
    document.getElementById('confirmPhone').textContent = data.phone;
    document.getElementById('confirmDate').textContent = new Date(data.date).toLocaleDateString();
    document.getElementById('confirmTime').textContent = data.time;
    document.getElementById('confirmGuests').textContent = data.guests;
    document.getElementById('confirmRequests').textContent = data.specialRequests || 'None';
    
    // Show modal
    const modal = document.getElementById('confirmationModal');
    const overlay = document.getElementById('modalOverlay');
    
    modal.classList.add('active');
    overlay.classList.add('active');
    
    // Reset form
    document.getElementById('bookingForm').reset();
}

function closeBookingModal() {
    const modal = document.getElementById('confirmationModal');
    const overlay = document.getElementById('modalOverlay');
    
    modal.classList.remove('active');
    overlay.classList.remove('active');
}

// Authentication Page Functions
function initAuthPage() {
    const switchToSignup = document.getElementById('switchToSignup');
    const switchToLogin = document.getElementById('switchToLogin');
    const loginForm = document.getElementById('loginFormElement');
    const signupForm = document.getElementById('signupFormElement');
    
    if (switchToSignup) {
        switchToSignup.addEventListener('click', function(e) {
            e.preventDefault();
            switchAuthForm('signup');
        });
    }
    
    if (switchToLogin) {
        switchToLogin.addEventListener('click', function(e) {
            e.preventDefault();
            switchAuthForm('login');
        });
    }
    
    if (loginForm) {
        loginForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleLogin();
        });
    }
    
    if (signupForm) {
        signupForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleSignup();
        });
    }
}

function switchAuthForm(formType) {
    const loginForm = document.getElementById('loginForm');
    const signupForm = document.getElementById('signupForm');
    
    if (formType === 'signup') {
        loginForm.classList.add('hidden');
        signupForm.classList.remove('hidden');
    } else {
        signupForm.classList.add('hidden');
        loginForm.classList.remove('hidden');
    }
}

function handleLogin() {
    const formData = new FormData(document.getElementById('loginFormElement'));
    const data = Object.fromEntries(formData);
    
    // Simulate login validation
    if (data.email && data.password) {
        currentUser = {
            email: data.email,
            name: data.email.split('@')[0] // Use email prefix as name
        };
        
        // Check if admin
        if (data.email === 'admin@cafedelight.com') {
            isAdmin = true;
            currentUser.name = 'Admin';
            showNotification('Welcome, Admin!', 'success');
            saveUserState();
            updateNavigation();
            setTimeout(() => {
                window.location.href = 'admin.html';
            }, 1000);
        } else {
            isAdmin = false;
            showNotification('Login successful!', 'success');
            saveUserState();
            updateNavigation();
            setTimeout(() => {
                window.location.href = 'index.html';
            }, 1000);
        }
    } else {
        showNotification('Please fill in all fields.', 'error');
    }
}

function handleSignup() {
    const formData = new FormData(document.getElementById('signupFormElement'));
    const data = Object.fromEntries(formData);
    
    // Validate form
    if (!validateSignupForm(data)) {
        return;
    }
    
    // Simulate signup
    currentUser = {
        email: data.email,
        name: `${data.firstName} ${data.lastName}`
    };
    
    isAdmin = false; // New users are not admin by default
    saveUserState();
    updateNavigation();
    
    showNotification('Account created successfully!', 'success');
    setTimeout(() => {
        window.location.href = 'index.html';
    }, 1000);
}

function validateSignupForm(data) {
    const requiredFields = ['firstName', 'lastName', 'email', 'password', 'confirmPassword'];
    
    for (let field of requiredFields) {
        if (!data[field]) {
            showNotification(`Please fill in the ${field} field.`, 'error');
            return false;
        }
    }
    
    // Validate email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(data.email)) {
        showNotification('Please enter a valid email address.', 'error');
        return false;
    }
    
    // Validate password match
    if (data.password !== data.confirmPassword) {
        showNotification('Passwords do not match.', 'error');
        return false;
    }
    
    // Validate password strength
    if (data.password.length < 6) {
        showNotification('Password must be at least 6 characters long.', 'error');
        return false;
    }
    
    return true;
}

// Admin Page Functions
function initAdminPage() {
    
    // Check if user is admin
    if (!currentUser) {
        showNotification('Please login to access admin panel.', 'error');
        setTimeout(() => {
            window.location.href = 'login.html';
        }, 2000);
        return;
    }
    
    if (!isAdmin && currentUser.email !== 'admin@cafedelight.com') {
        showNotification('Access denied. Admin privileges required.', 'error');
        setTimeout(() => {
            window.location.href = 'index.html';
        }, 2000);
        return;
    }
    
    // Add logout functionality for admin page
    const logoutBtn = document.getElementById('logoutBtn');
    if (logoutBtn) {
        logoutBtn.addEventListener('click', function(e) {
            e.preventDefault();
            handleLogout();
        });
    }
    
    const sidebarItems = document.querySelectorAll('.sidebar-item');
    const tabContents = document.querySelectorAll('.admin-tab-content');
    
    // Sidebar navigation
    sidebarItems.forEach(item => {
        item.addEventListener('click', function(e) {
            e.preventDefault();
            
            // Remove active class from all items
            sidebarItems.forEach(i => i.classList.remove('active'));
            // Add active class to clicked item
            this.classList.add('active');
            
            // Hide all tab contents
            tabContents.forEach(content => content.classList.remove('active'));
            
            // Show selected tab content
            const tabId = this.getAttribute('data-tab');
            const targetTab = document.getElementById(tabId);
            if (targetTab) {
                targetTab.classList.add('active');
            }
        });
    });
    
    // Initialize admin features
    initMenuManagement();
    initBookingManagement();
    initUserManagement();
    initOrderManagement();
}

function initMenuManagement() {
    const addMenuItemBtn = document.getElementById('addMenuItem');
    const menuItemModal = document.getElementById('menuItemModal');
    const closeMenuModal = document.getElementById('closeMenuModal');
    const cancelMenuModal = document.getElementById('cancelMenuModal');
    const saveMenuItem = document.getElementById('saveMenuItem');
    
    if (addMenuItemBtn) {
        addMenuItemBtn.addEventListener('click', function() {
            openMenuModal();
        });
    }
    
    if (closeMenuModal) {
        closeMenuModal.addEventListener('click', closeMenuModalFunc);
    }
    
    if (cancelMenuModal) {
        cancelMenuModal.addEventListener('click', closeMenuModalFunc);
    }
    
    if (saveMenuItem) {
        saveMenuItem.addEventListener('click', handleSaveMenuItem);
    }
    
    // Load menu items
    loadMenuItems();
}

function openMenuModal() {
    const modal = document.getElementById('menuItemModal');
    const overlay = document.getElementById('modalOverlay');
    
    document.getElementById('modalTitle').textContent = 'Add Menu Item';
    document.getElementById('menuItemForm').reset();
    
    modal.classList.add('active');
    overlay.classList.add('active');
}

function closeMenuModalFunc() {
    const modal = document.getElementById('menuItemModal');
    const overlay = document.getElementById('modalOverlay');
    
    modal.classList.remove('active');
    overlay.classList.remove('active');
}

function handleSaveMenuItem() {
    const formData = new FormData(document.getElementById('menuItemForm'));
    const data = Object.fromEntries(formData);
    
    // Add menu item to table
    addMenuItemToTable(data);
    
    // Close modal
    closeMenuModalFunc();
    
    showNotification('Menu item saved successfully!', 'success');
}

function addMenuItemToTable(data) {
    const tbody = document.getElementById('menuTableBody');
    const row = document.createElement('tr');
    
    row.innerHTML = `
        <td>${data.name}</td>
        <td>${data.category}</td>
        <td>$${data.price}</td>
        <td>${data.description}</td>
        <td><span class="status ${data.status}">${data.status}</span></td>
        <td>
            <button class="btn btn-small" onclick="editMenuItem(this)">Edit</button>
            <button class="btn btn-small" onclick="deleteMenuItem(this)">Delete</button>
        </td>
    `;
    
    tbody.appendChild(row);
}

function loadMenuItems() {
    // Sample menu items
    const sampleItems = [
        { name: 'Espresso', category: 'coffee', price: '2.99', description: 'Rich, full-bodied coffee shot', status: 'active' },
        { name: 'Latte', category: 'coffee', price: '4.99', description: 'Espresso with steamed milk', status: 'active' },
        { name: 'Chocolate Croissant', category: 'pastries', price: '3.99', description: 'Flaky pastry with chocolate filling', status: 'active' }
    ];
    
    sampleItems.forEach(item => {
        addMenuItemToTable(item);
    });
}

function initBookingManagement() {
    loadBookings();
}

function loadBookings() {
    // Sample bookings
    const sampleBookings = [
        { name: 'John Doe', email: 'john@example.com', phone: '555-1234', date: '2024-01-15', time: '19:00', guests: '4', status: 'confirmed' },
        { name: 'Jane Smith', email: 'jane@example.com', phone: '555-5678', date: '2024-01-15', time: '20:00', guests: '2', status: 'pending' }
    ];
    
    const tbody = document.getElementById('bookingsTableBody');
    tbody.innerHTML = '';
    
    sampleBookings.forEach(booking => {
        const row = document.createElement('tr');
        row.innerHTML = `
            <td>${booking.name}</td>
            <td>${booking.email}</td>
            <td>${booking.phone}</td>
            <td>${booking.date} at ${booking.time}</td>
            <td>${booking.guests}</td>
            <td><span class="status ${booking.status}">${booking.status}</span></td>
            <td>
                <button class="btn btn-small" onclick="confirmBooking(this)">Confirm</button>
                <button class="btn btn-small" onclick="cancelBooking(this)">Cancel</button>
            </td>
        `;
        tbody.appendChild(row);
    });
}

function initUserManagement() {
    loadUsers();
}

function loadUsers() {
    // Sample users
    const sampleUsers = [
        { name: 'John Doe', email: 'john@example.com', phone: '555-1234', joinDate: '2024-01-01', orders: '15', status: 'active' },
        { name: 'Jane Smith', email: 'jane@example.com', phone: '555-5678', joinDate: '2024-01-05', orders: '8', status: 'active' }
    ];
    
    const tbody = document.getElementById('usersTableBody');
    tbody.innerHTML = '';
    
    sampleUsers.forEach(user => {
        const row = document.createElement('tr');
        row.innerHTML = `
            <td>${user.name}</td>
            <td>${user.email}</td>
            <td>${user.phone}</td>
            <td>${user.joinDate}</td>
            <td>${user.orders}</td>
            <td><span class="status ${user.status}">${user.status}</span></td>
            <td>
                <button class="btn btn-small" onclick="editUser(this)">Edit</button>
                <button class="btn btn-small" onclick="deleteUser(this)">Delete</button>
            </td>
        `;
        tbody.appendChild(row);
    });
}

function initOrderManagement() {
    loadOrders();
}

function loadOrders() {
    // Sample orders
    const sampleOrders = [
        { id: '#1234', customer: 'John Doe', items: '2x Latte, 1x Croissant', total: '$12.97', status: 'completed', date: '2024-01-15' },
        { id: '#1235', customer: 'Jane Smith', items: '1x Cappuccino', total: '$4.49', status: 'pending', date: '2024-01-15' }
    ];
    
    const tbody = document.getElementById('ordersTableBody');
    tbody.innerHTML = '';
    
    sampleOrders.forEach(order => {
        const row = document.createElement('tr');
        row.innerHTML = `
            <td>${order.id}</td>
            <td>${order.customer}</td>
            <td>${order.items}</td>
            <td>${order.total}</td>
            <td><span class="status ${order.status}">${order.status}</span></td>
            <td>${order.date}</td>
            <td>
                <button class="btn btn-small" onclick="updateOrderStatus(this)">Update</button>
                <button class="btn btn-small" onclick="viewOrderDetails(this)">View</button>
            </td>
        `;
        tbody.appendChild(row);
    });
}

// Cart Functions
function addToCart(item, price) {
    const existingItem = cart.find(cartItem => cartItem.name === item);
    
    if (existingItem) {
        existingItem.quantity += 1;
    } else {
        cart.push({
            name: item,
            price: price,
            quantity: 1
        });
    }
    
    updateCartDisplay();
    saveCartToStorage();
    showNotification(`${item} added to cart!`, 'success');
}

function removeFromCart(itemName) {
    cart = cart.filter(item => item.name !== itemName);
    updateCartDisplay();
    saveCartToStorage();
}

function updateQuantity(itemName, change) {
    const item = cart.find(cartItem => cartItem.name === itemName);
    
    if (item) {
        item.quantity += change;
        
        if (item.quantity <= 0) {
            removeFromCart(itemName);
        } else {
            updateCartDisplay();
            saveCartToStorage();
        }
    }
}

function updateCartDisplay() {
    // Update cart count
    const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
    if (cartCount) {
        cartCount.textContent = totalItems;
    }
    
    // Update cart items
    if (cartItems) {
        cartItems.innerHTML = '';
        
        if (cart.length === 0) {
            cartItems.innerHTML = '<p style="text-align: center; color: #999;">Your cart is empty</p>';
        } else {
            cart.forEach(item => {
                const cartItem = document.createElement('div');
                cartItem.className = 'cart-item';
                cartItem.innerHTML = `
                    <div class="cart-item-info">
                        <h4>${item.name}</h4>
                        <div class="cart-item-price">$${item.price}</div>
                    </div>
                    <div class="cart-item-controls">
                        <button class="quantity-btn" onclick="updateQuantity('${item.name}', -1)">-</button>
                        <span>${item.quantity}</span>
                        <button class="quantity-btn" onclick="updateQuantity('${item.name}', 1)">+</button>
                        <button class="remove-item" onclick="removeFromCart('${item.name}')">Remove</button>
                    </div>
                `;
                cartItems.appendChild(cartItem);
            });
        }
    }
    
    // Update cart total
    const total = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
    if (cartTotal) {
        cartTotal.textContent = total.toFixed(2);
    }
}

function toggleCart() {
    if (cartSidebar) {
        cartSidebar.classList.toggle('active');
    }
    if (cartOverlay) {
        cartOverlay.classList.toggle('active');
    }
}

function saveCartToStorage() {
    localStorage.setItem('cafeCart', JSON.stringify(cart));
}

function loadCartFromStorage() {
    const savedCart = localStorage.getItem('cafeCart');
    if (savedCart) {
        cart = JSON.parse(savedCart);
    }
}

// Utility Functions
function showNotification(message, type = 'info') {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification notification-${type}`;
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        background: ${type === 'success' ? '#27ae60' : type === 'error' ? '#e74c3c' : '#3498db'};
        color: white;
        padding: 1rem 1.5rem;
        border-radius: 8px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        z-index: 10000;
        animation: slideInRight 0.3s ease;
        max-width: 300px;
    `;
    notification.textContent = message;
    
    document.body.appendChild(notification);
    
    // Remove notification after 3 seconds
    setTimeout(() => {
        notification.style.animation = 'slideOutRight 0.3s ease';
        setTimeout(() => {
            document.body.removeChild(notification);
        }, 300);
    }, 3000);
}

// Add CSS for notification animations
const style = document.createElement('style');
style.textContent = `
    @keyframes slideInRight {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }
    
    @keyframes slideOutRight {
        from {
            transform: translateX(0);
            opacity: 1;
        }
        to {
            transform: translateX(100%);
            opacity: 0;
        }
    }
`;
document.head.appendChild(style);

// Admin Functions (called from HTML)
function editMenuItem(button) {
    showNotification('Edit functionality would be implemented here', 'info');
}

function deleteMenuItem(button) {
    if (confirm('Are you sure you want to delete this menu item?')) {
        button.closest('tr').remove();
        showNotification('Menu item deleted successfully!', 'success');
    }
}

function confirmBooking(button) {
    const statusSpan = button.closest('tr').querySelector('.status');
    statusSpan.textContent = 'confirmed';
    statusSpan.className = 'status confirmed';
    showNotification('Booking confirmed!', 'success');
}

function cancelBooking(button) {
    if (confirm('Are you sure you want to cancel this booking?')) {
        button.closest('tr').remove();
        showNotification('Booking cancelled!', 'success');
    }
}

function editUser(button) {
    showNotification('Edit user functionality would be implemented here', 'info');
}

function deleteUser(button) {
    if (confirm('Are you sure you want to delete this user?')) {
        button.closest('tr').remove();
        showNotification('User deleted successfully!', 'success');
    }
}

function updateOrderStatus(button) {
    showNotification('Update order status functionality would be implemented here', 'info');
}

function viewOrderDetails(button) {
    showNotification('View order details functionality would be implemented here', 'info');
}

// Checkout functionality
if (checkoutBtn) {
    checkoutBtn.addEventListener('click', function() {
        if (cart.length === 0) {
            showNotification('Your cart is empty!', 'error');
            return;
        }
        
        if (!currentUser) {
            showNotification('Please login to proceed with checkout', 'error');
            setTimeout(() => {
                window.location.href = 'login.html';
            }, 2000);
            return;
        }
        
        // Simulate checkout process
        showNotification('Processing your order...', 'info');
        
        setTimeout(() => {
            showNotification('Order placed successfully! Thank you for your purchase.', 'success');
            cart = [];
            updateCartDisplay();
            saveCartToStorage();
            toggleCart();
        }, 2000);
    });
}

// Smooth scrolling for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Add loading animation
window.addEventListener('load', function() {
    document.body.classList.add('loaded');
});

// Add scroll effect to navbar
window.addEventListener('scroll', function() {
    const navbar = document.querySelector('.navbar');
    if (navbar) {
        if (window.scrollY > 100) {
            navbar.style.background = 'rgba(255, 255, 255, 0.95)';
            navbar.style.backdropFilter = 'blur(10px)';
        } else {
            navbar.style.background = '#ffffff';
            navbar.style.backdropFilter = 'none';
        }
    }
});

// Test admin functionality (for debugging)
function testAdminFunctionality() {
    console.log('=== ADMIN FUNCTIONALITY TEST ===');
    console.log('Current User:', currentUser);
    console.log('Is Admin:', isAdmin);
    console.log('Admin Nav Item:', document.getElementById('adminNavItem'));
    console.log('Login Nav Item:', document.getElementById('loginNavItem'));
    console.log('Profile Nav Item:', document.getElementById('profileNavItem'));
    console.log('================================');
}

// Make test function available globally for debugging
window.testAdminFunctionality = testAdminFunctionality;
