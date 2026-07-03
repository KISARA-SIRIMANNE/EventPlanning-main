<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Event Bliss Home</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
  
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: #f4f4f4;
      color: #333;
      line-height: 1.6;
    }

    /* HEADER STYLES */
    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 30px;
      background: purple;
      color: white;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    .logo {
      font-size: 28px;
      font-weight: 700;
      text-decoration: none;
      color: white;
    }

    .nav-links {
      display: flex;
      gap: 25px;
      align-items: center;
    }

    .nav-links a {
      color: white;
      text-decoration: none;
      font-size: 16px;
      font-weight: 500;
      transition: all 0.3s ease;
    }

    .nav-links a:hover {
      border-bottom: 2px solid white;
    }

    .auth-buttons button {
      padding: 8px 16px;
      border-radius: 25px;
      font-weight: 600;
      cursor: pointer;
      border: none;
      font-size: 14px;
      margin-left: 10px;
    }

    .btn-login {
      background-color: transparent;
      color: white;
      border: 2px solid white;
    }

    .btn-login:hover {
      background-color: rgba(255,255,255,0.2);
    }

    .btn-signup {
      background-color: white;
      color: purple;
    }

    .btn-signup:hover {
      background-color: #f0f0f0;
      transform: scale(1.05);
    }

    /* SECTION STYLES */
    section {
      padding: 40px 20px;
      text-align: center;
    }

    .events .event-list {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 30px;
    }

    .event {
      background: white;
      padding: 20px;
      border-radius: 12px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      width: 300px;
    }

    .gallery .gallery-grid {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 15px;
    }

    .gallery img {
      width: 300px;
      height: 200px;
      object-fit: cover;
      border-radius: 8px;
    }

    .contact form {
      max-width: 400px;
      margin: 0 auto;
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    .contact input, .contact textarea {
      padding: 10px;
      border-radius: 5px;
      border: 1px solid #aaa;
    }

    .contact button {
      padding: 10px;
      border: none;
      background: #00796b;
      color: white;
      border-radius: 5px;
      cursor: pointer;
    }

    footer {
      background: #222;
      color: #ccc;
      text-align: center;
      padding: 15px;
    }
   

    /* RESPONSIVE NAVIGATION */
    @media (max-width: 768px) {
      .nav-links {
        flex-direction: column;
        gap: 15px;
        margin-top: 10px;
      }
    }
    
    .search-bar {
    margin-left: 30px;
}

.search-bar input {
    padding: 6px 12px;
    border-radius: 20px;
    border: 1px solid #ccc;
    outline: none;
    font-size: 14px;
}

@media (max-width: 992px) {
    .search-bar {
        margin-left: 0;
        width: 80%;
        text-align: center;
    }

    .search-bar input {
        width: 100%;
    }
}

.highlight {
    background-color: yellow;
    font-weight: bold;
}

    
  </style>
</head>
<body>

  <!-- HEADER -->
  <header class="header">
    <a href="index.jsp" class="logo">The Event Bliss</a>
    <div class="nav-links">
      <a href="about.jsp">About</a>
      <a href="gallery.jsp">Gallery</a>
      <a href="contact.jsp">Contact</a>
      
      <div class="search-bar">
        <input type="text" placeholder="Search...">
    </div>
      
      
      <div class="auth-buttons">
        <button class="btn-login" onclick="location.href='logn.jsp'">User Login</button>
        <button class="btn-login" onclick="location.href='staffLogin.jsp'">Staff Login</button>
        <button class="btn-signup" onclick="location.href='customerinsert.jsp'">Sign Up</button>
      </div>
    </div>
  </header>

  <!-- EVENTS SECTION -->
  <section id="events" class= "events">
    <h2>Upcoming Events</h2>
    <div class="event-list">
      <div class="event">
        <h3>Beach BBQ Night</h3>
        <p>Enjoy grilled delicacies and music by the shore. <strong>August 15th, 7PM</strong></p>
      </div>
      <div class="event">
        <h3>Poolside Yoga</h3>
        <p>Relax and rejuvenate with sunrise yoga. <strong>July 6th, 5PM</strong></p>
      </div>
      <div class="event">
        <h3>Live Jazz Evening</h3>
        <p>Soothing jazz music with candlelight dinner. <strong>June 22nd, 6PM</strong></p>
      </div>
      <div class="event">
        <h3></h3>
        <h3>Poolside Yoga</h3>
        <p>Relax and rejuvenate with sunrise yoga. <strong>July 13th, 7:30PM</strong></p>
      </div>
      <div class="event">
        <h3>Sunset Wine Tasting</h3>
        <p>Sip on fine wines as the sun dips below the horizon.<strong>July 20th, 6PM</strong></p>
      </div>
      <div class="event">
        <h3>Poolside DJ Party</h3>
        <p>Dive into summer vibes with electrifying beats and cocktails.<strong>June 29th, 8PM</strong></p>
      </div>
      <div class="event">
        <h3>Family Fun Carnival</h3>
        <p>Games, cotton candy, and laughter under the stars.<strong>June 29th, 8PM</strong></p>
      </div>
      <div class="event">
        <h3>Taco & Margarita Fiesta</h3>
        <p>Spicy flavors, live salsa music, and endless fun.<strong>July 29th, 8PM</strong></p>
      </div>
    </div>
  </section>

  <!-- GALLERY SECTION -->
  <section class="gallery">
    <h2>Gallery</h2>
    <div class="gallery-grid">
      <img src="img/pool.jpg" alt="Pool Area">
      <img src="img/room.jpg" alt="Luxury Room">
      <img src="img/restaurant.jpg" alt="Restaurant">
    </div>
  </section>

  <!-- CONTACT SECTION -->
  <section class="contact">
    <h2>Contact Us</h2>
    <form>
      <input type="text" placeholder="Your Name" required>
      <input type="email" placeholder="Your Email" required>
      <textarea placeholder="Your Message" required></textarea>
      <button type="submit">Send</button>
    </form>
  </section>

  <!-- FOOTER -->
  <footer>
    <p>&copy; 2025 The Event Bliss. All Rights Reserved.</p>
  </footer>

<script>

document.querySelector('.search-bar input').addEventListener('keypress', function (e) {
  if (e.key === 'Enter') {
    const searchTerm = this.value.trim().toLowerCase();
    
    const eventSection = document.getElementById('events');
    if (eventSection) {
      eventSection.scrollIntoView({ behavior: 'smooth' });
    }
 
    let items = document.querySelectorAll('.event');
     
    items.forEach(item => {
        const itemText = item.textContent.toLowerCase();
        if (itemText.includes(searchTerm)) {
          item.style.display = ''; 
        } else {
          item.style.display = 'none'; 
        }
        if (!searchTerm){
        	item.display = '';
        }
      });
  }
});

</script>


</body>
</html>
