<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
<link href="https://fonts.googleapis.com/css?family=Montserrat:400,600,800&display=swap" rel="stylesheet" />

<style>
  .top-header {
    background-color: #FF4B2B; /* bright red */
    color: white;
    padding: 18px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-family: 'Montserrat', sans-serif;
    box-shadow: 0 3px 8px rgba(255, 75, 43, 0.5);
    flex-wrap: wrap;
  }

  .top-header .logo {
    font-weight: 800;
    font-size: 28px;
    cursor: pointer;
    letter-spacing: 1.5px;
    user-select: none;
    transition: color 0.3s ease;
  }
  .top-header .logo:hover {
    color: #ff7966;
  }
  .top-header .logo span {
    font-weight: 600;
    font-size: 18px;
    color: #fff3f1;
    margin-left: 6px;
  }

  /* Search Box */
  .top-header .search-box {
    flex: 1 1 450px;
    max-width: 550px;
    margin: 0 30px;
    position: relative;
  }
  .top-header .search-box input {
    width: 100%;
    padding: 12px 50px 12px 20px;
    border-radius: 30px;
    border: 2px solid white;
    font-size: 16px;
    outline: none;
    background-color: white;
    color: #FF4B2B;
    box-shadow: inset 0 0 6px rgba(255, 75, 43, 0.3);
    transition: border-color 0.3s ease;
  }
  .top-header .search-box input::placeholder {
    color: #e07b6e;
  }
  .top-header .search-box input:focus {
    border-color: #ff7966;
  }
  .top-header .search-box button {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    background: #fff;
    border: none;
    padding: 10px 14px;
    border-radius: 50%;
    cursor: pointer;
    font-size: 20px;
    color: #FF4B2B;
    box-shadow: 0 3px 10px rgba(255, 75, 43, 0.3);
    transition: background-color 0.3s ease, color 0.3s ease;
  }
  .top-header .search-box button:hover {
    background-color: #ff7966;
    color: #fff;
  }

  /* Menu */
  .top-header .menu {
    display: flex;
    align-items: center;
    gap: 26px;
  }
  .top-header .menu a {
    color: white;
    font-weight: 600;
    text-decoration: none;
    font-size: 16px;
    padding: 8px 12px;
    border-radius: 8px;
    display: flex;
    align-items: center;
    gap: 8px;
    transition: background-color 0.3s ease;
  }
  .top-header .menu a:hover,
  .top-header .menu a:focus {
    background-color: #ff7966;
    outline: none;
  }
  .top-header .menu a i {
    font-size: 18px;
  }

  /* Responsive */
  @media (max-width: 900px) {
    .top-header {
      flex-direction: column;
      align-items: stretch;
      padding: 22px 25px;
    }
    .top-header .search-box {
      margin: 16px 0;
      max-width: 100%;
      flex: 1 1 auto;
    }
    .top-header .menu {
      justify-content: center;
      gap: 22px;
      flex-wrap: wrap;
    }
  }
  @media (max-width: 480px) {
    .top-header .menu a {
      font-size: 14px;
      padding: 6px 10px;
    }
    .top-header .menu a i {
      font-size: 16px;
    }
  }
</style>

<div class="top-header">
  <div class="logo" onclick="location.href='customer_home.jsp'" role="button" tabindex="0" aria-label="Go to Home">
    𝒻𝓁𝒾𝓅𝓀𝒶𝓇𝓉
  </div>

  <div class="search-box">
    <form action="search.jsp" method="get" onsubmit="return validateSearch()">
      <input
        type="text"
        name="query"
        placeholder="Search for products, brands and more"
        aria-label="Search products"
        required
      />
      <button type="submit" aria-label="Search">
        <i class="fas fa-search"></i>
      </button>
    </form>
  </div>

  <div class="menu">
    <a href="CustHome.jsp" title="Home"><i class="fas fa-home"></i> Home</a>
    <a href="CustProfile.jsp" title="My Account"><i class="fas fa-user"></i> Profile</a>
    <a href="../home.jsp" title="Logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
  </div>
</div>

<script>
  function validateSearch() {
    const input = document.querySelector('.search-box input');
    if (input.value.trim().length < 2) {
      alert('Please enter at least 2 characters to search.');
      input.focus();
      return false;
    }
    return true;
  }
</script>
