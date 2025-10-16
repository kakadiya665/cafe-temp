<%@ Page Title="" Language="C#" MasterPageFile="~/index.Master" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="cafe_temp.about" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" contentplaceholderid="ContentPlaceHolder2">
                  <!-- About Header -->
    <section class="about-header">
        <div class="container">
            <h1>About Café Delight</h1>
            <p>Discover our story, passion, and commitment to exceptional coffee</p>
        </div>
    </section>

    <!-- Our Story Section -->
    <section class="our-story">
        <div class="container">
            <div class="story-content">
                <div class="story-text">
                    <h2>Our Story</h2>
                    <p>Founded in 2018, Café Delight began as a small dream to create a space where coffee lovers could gather, relax, and enjoy the perfect cup of coffee. What started as a humble coffee cart has grown into a beloved community hub that serves over 1,000 customers daily.</p>
                    <p>Our founder, Sarah Johnson, spent years traveling the world, learning from master baristas in Italy, Colombia, and Ethiopia. She brought back not just techniques, but a deep understanding of what makes coffee truly special - the connection between people, the ritual of preparation, and the joy of sharing a perfect moment.</p>
                    <p>Today, we continue to honor that vision by sourcing the finest beans, training passionate baristas, and creating an atmosphere where every visit feels like coming home.</p>
                </div>
                <div class="story-image">
                    <img src="https://images.unsplash.com/photo-1447933601403-0c6688de566e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Our Coffee Journey" class="story-main-image">
                </div>
            </div>
        </div>
    </section>

    <!-- Mission & Values -->
    <section class="mission-values">
        <div class="container">
            <div class="mission-grid">
                <div class="mission-item">
                    <div class="mission-icon">
                        <i class="fas fa-heart"></i>
                    </div>
                    <h3>Our Mission</h3>
                    <p>To create exceptional coffee experiences that bring people together and celebrate the art of coffee making.</p>
                </div>
                <div class="mission-item">
                    <div class="mission-icon">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <h3>Sustainability</h3>
                    <p>We're committed to ethical sourcing, eco-friendly practices, and supporting coffee farming communities worldwide.</p>
                </div>
                <div class="mission-item">
                    <div class="mission-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>Community</h3>
                    <p>Building a welcoming space where everyone feels at home, whether you're a coffee connoisseur or just starting your journey.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <div class="container">
            <h2 class="section-title">Meet Our Team</h2>
            <div class="team-grid">
                <div class="team-member">
                    <div class="member-photo">
                        <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Sarah Johnson" class="member-image">
                    </div>
                    <h3>Sarah Johnson</h3>
                    <p class="member-role">Founder & Head Barista</p>
                    <p>With 10+ years in the coffee industry, Sarah ensures every cup meets our high standards.</p>
                </div>
                <div class="team-member">
                    <div class="member-photo">
                        <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Mike Chen" class="member-image">
                    </div>
                    <h3>Mike Chen</h3>
                    <p class="member-role">Pastry Chef</p>
                    <p>Mike creates our delicious pastries and baked goods using traditional techniques.</p>
                </div>
                <div class="team-member">
                    <div class="member-photo">
                        <img src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Emma Rodriguez" class="member-image">
                    </div>
                    <h3>Emma Rodriguez</h3>
                    <p class="member-role">Manager</p>
                    <p>Emma keeps everything running smoothly and ensures our customers have the best experience.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="testimonials">
        <div class="container">
            <h2 class="section-title">What Our Customers Say</h2>
            <div class="testimonials-grid">
                <div class="testimonial">
                    <div class="testimonial-content">
                        <p>"The best coffee in town! The atmosphere is perfect for both work and relaxation. I come here every morning."</p>
                    </div>
                    <div class="testimonial-author">
                        <div class="author-photo">
                            <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Jessica Martinez" class="author-image">
                        </div>
                        <div class="author-info">
                            <h4>Jessica Martinez</h4>
                            <p>Regular Customer</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial">
                    <div class="testimonial-content">
                        <p>"Amazing pastries and the friendliest staff. It's become my go-to spot for meetings and catch-ups with friends."</p>
                    </div>
                    <div class="testimonial-author">
                        <div class="author-photo">
                            <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="David Thompson" class="author-image">
                        </div>
                        <div class="author-info">
                            <h4>David Thompson</h4>
                            <p>Business Owner</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial">
                    <div class="testimonial-content">
                        <p>"The attention to detail in every cup is incredible. You can tell they really care about their craft."</p>
                    </div>
                    <div class="testimonial-author">
                        <div class="author-photo">
                            <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80" alt="Lisa Park" class="author-image">
                        </div>
                        <div class="author-info">
                            <h4>Lisa Park</h4>
                            <p>Coffee Enthusiast</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Awards & Recognition -->
    <section class="awards">
        <div class="container">
            <h2 class="section-title">Awards & Recognition</h2>
            <div class="awards-grid">
                <div class="award">
                    <div class="award-icon">
                        <i class="fas fa-trophy"></i>
                    </div>
                    <h3>Best Coffee Shop 2023</h3>
                    <p>City Coffee Awards</p>
                </div>
                <div class="award">
                    <div class="award-icon">
                        <i class="fas fa-star"></i>
                    </div>
                    <h3>5-Star Rating</h3>
                    <p>Customer Reviews</p>
                </div>
                <div class="award">
                    <div class="award-icon">
                        <i class="fas fa-medal"></i>
                    </div>
                    <h3>Sustainability Award</h3>
                    <p>Green Business Council</p>
                </div>
            </div>
        </div>
    </section>

</asp:Content>

