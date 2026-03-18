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
        
    </style>
</head>