<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/darkmode.css">
	<script src="js/darkmode.js" defer></script>
		    
	<style>	    
		    
		    * {
			    box-sizing: border-box;
			}
			
			body {
			    margin: 0;
			    padding: 0;
			    font-family: 'Segoe UI', sans-serif;
			    background: #f0ece3;
			     /* Soft cream-to-beige gradient */
			    color: #0d1b2a;
			}
			
			.header {
			    background: linear-gradient(to right, #c2a075, #c2a070);
			    padding: 25px;
			    text-align: center;
			    font-size: 32px;
			    font-weight: 700;
			    letter-spacing: 1px;
			    color: #4E342E;
			    border-bottom: 2px solid #d4af37;
			}
			
			.dashboard-container {
			    display: flex;
			    justify-content: center;
			    align-items: center;
			    padding: 40px 20px;
			}
			
			.dashboard {
				margin-top: 25px;
			    display: grid;
			    grid-template-columns: repeat(4, 1fr);
			    grid-template-rows: repeat(2, 1fr);
			    grid-gap: 8px;
			    width: 90vw;
			    max-width: 1000px;
			    height: 500px;
			    margin-left: 250px;
			}
			
			/* ===== Chocolate-Gold Theme Update ===== */
			.card {
				
			    background: linear-gradient(135deg, #fff7ed, #e4d3ba);
			    /*border: 0.5px solid #3E2723;*/
			    border-radius: 20px;
			    text-align: center;
			    padding: 30px 20px;
			    text-decoration: none;
			    transition: all 0.3s ease-in-out;
			    display: flex;
			    flex-direction: column;
			    justify-content: center;
			    align-items: center;
			    color: #4E342E; /* Coffee brown text */
			    box-shadow: 0 8px 24px rgba(0,0,0,0.2); /* Rich brown shadow */
			}
			
			.card i {
			    font-size: 26px;
			    margin-bottom: 15px;
			    color: #4E342E;
			    transition: transform 0.4s ease, color 0.3s ease;
			}
			
			.card span {
			    font-size: 16px;
			    font-weight: bold;
			    color: #4E342E;
			    transition: color 0.3s ease;
			}
			
			.card:hover {
			    /*background: linear-gradient(135deg, #f7c04a, #fff7ed);*/
			    background: #f2dcc2;
			    /*background: #c4a56a;*/
			    border-color: #3E2723; /* Keeps dark border on hover */
			    
			    transform: scale(1.02) ;
			    box-shadow: 0 20px 24px rgba(78, 52, 46, 0.5); /* Soft deeper shadow */
			}
			
			.card:hover i,
			.card:hover span {
			    color: #1B1B1B; /* Deep black for contrast */
			}
			
			.card:hover i {
			    transform: scale(1.15) rotate(8deg);
			}
			
			
			
			/* Grid Positioning */
			.card1 { grid-column: 1 / 3; grid-row: 1 / 2; }
			.card2 { grid-column: 3 / 4; grid-row: 1 / 2; }
			.card3 { grid-column: 1 / 2; grid-row: 2 / 3; }
			.card4 { grid-column: 2 / 4; grid-row: 2 / 3; }
			
			.logout-form {
			    position: absolute;
			    top: 20px;
			    right: 30px;
			}
			
			.logout-form button {
			    background-color: #f7c04a;
			    color: #1B1B1B;
			    border: 0.5px solid #3E2723;
			    padding: 8px 15px;
			    font-size: 12px;
			    font-weight: bold;
			    border-radius: 5px;
			    cursor: pointer;
			    transition: all 0.3s ease;
			}
			
			.logout-form button:hover {
			    background-color: #3E2723;
			    color: #fff;
			    transform: scale(1.05);
			}
			
			.dark-toggle-btn {
			    position: absolute;
			    top: 34px;
			    right: 80px; /* Positioned just to the left of logout */
			    background-color: #f7c04a;
			    color: #1B1B1B;
			    border: 0.5px solid #3E2723;
			    padding: 5.5px 12px;
			    font-size: 14px;
			    font-weight: bold;
			    border-radius: 5px;
			    cursor: pointer;
			    transition: all 0.3s ease;
			}
			
			.dark-toggle-btn:hover {
			    background-color: #3E2723;
			    color: #fff;
			    transform: scale(1.05);
}
			
	
	</style>
	
</head>
<body>

    <div class="header">ADMIN DASHBOARD
    <form action="LogoutServlet" method="post" class="logout-form">
        <button type="submit" title="Logout"><i class="fas fa-sign-out-alt"></i></button>
    </form>
    <button id="darkModeToggle" class="dark-toggle-btn" title="Toggle Dark Mode">
        🌙
    </button>
</div>
    

    <div class="dashboard-container">
        <div class="dashboard">
            <a href="insert.jsp" class="card card1">
                <i class="fas fa-user-plus"></i>
                <span>Create New Staff</span>
            </a>

            <a href="eventDetails.jsp" class="card card2">
                <i class="fas fa-users"></i>
                <span>Display Staff Records</span>
            </a>

            <a href="profile.jsp" class="card card3">
                <i class="fas fa-user-circle"></i>
                <span>User Profile</span>
            </a>

            <a href="#" class="card card4">
                <i class="fas fa-calendar-alt"></i>
                <span>Display Events</span>
            </a>
        </div>
    </div>

</body>
</html>
