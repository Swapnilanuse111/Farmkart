<head>
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" />
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">

    <!-- jQuery first (full version, not slim) -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <!-- Popper and Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>

    <!-- Custom CSS for uniform product images and hover effect -->
    <style>
        /* Ensure all cards in a row have equal height */
        .card {
            height: 100%;
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }

        /* Make all product images the same size */
        .card-img-top {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        /* NEW: smaller buttons */
        .card-body .btn {
            font-size: 0.75rem;
            padding: 0.2rem 0.4rem;
        }
        .card-body .d-flex {
            gap: 5px;
        }
        /* Category Cards Styling */
.category-card {
    background: linear-gradient(145deg, #ffffff, #f8f9fa);
    border-radius: 20px;
    padding: 25px 15px;
    text-align: center;
    box-shadow: 0 8px 20px rgba(0,0,0,0.05);
    transition: all 0.3s ease;
    border: 1px solid rgba(0,0,0,0.03);
    margin-bottom: 20px;
    height: 100%;
}

.category-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 30px rgba(0,123,255,0.15);
    border-color: #007bff20;
    background: white;
}

.icon-wrapper {
    width: 70px;
    height: 70px;
    margin: 0 auto 15px;
    background: linear-gradient(135deg, #007bff20, #00d4ff20);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 30px;
    color: #007bff;
    transition: all 0.3s ease;
}

.category-card:hover .icon-wrapper {
    background: linear-gradient(135deg, #007bff, #00d4ff);
    color: white;
    transform: scale(1.1) rotate(5deg);
}

.category-card h5 {
    font-size: 1.1rem;
    font-weight: 600;
    margin-bottom: 5px;
    color: #333;
}

.category-card p {
    font-size: 0.9rem;
    margin-bottom: 0;
    color: #666;
}

/* Section Title */
.section-title {
    font-size: 2rem;
    font-weight: 700;
    color: #2c3e50;
    position: relative;
    padding-bottom: 15px;
    margin-bottom: 40px;
}

.section-title::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 50%;
    transform: translateX(-50%);
    width: 80px;
    height: 4px;
    background: linear-gradient(to right, #007bff, #00d4ff);
    border-radius: 2px;
}

/* Responsive adjustments */
@media (max-width: 768px) {
    .category-card {
        padding: 20px 10px;
    }
    .icon-wrapper {
        width: 60px;
        height: 60px;
        font-size: 26px;
    }
}
/* Search Bar Styling */
.search-container {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 40px 20px;
    border-radius: 15px;
    margin: 20px auto;
    box-shadow: 0 10px 30px rgba(102,126,234,0.3);
}

.search-form {
    display: flex;
    justify-content: center;
    align-items: center;
    max-width: 600px;
    margin: 0 auto;
}

.search-form input {
    flex: 1;
    height: 50px;
    border: none;
    border-radius: 30px 0 0 30px;
    padding: 0 20px;
    font-size: 1rem;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.search-form button {
    height: 50px;
    border: none;
    border-radius: 0 30px 30px 0;
    padding: 0 30px;
    background: #2c3e50;
    color: white;
    font-weight: 600;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
    cursor: pointer;
}

.search-form button:hover {
    background: #34495e;
}
    </style>
</head>