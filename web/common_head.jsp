<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
<style>
    :root { --premium-gold: #c5a059; --dark-bg: #1a1a1a; }
    body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
    .navbar { background-color: var(--dark-bg); }
    .btn-premium { background-color: var(--premium-gold); border-color: var(--premium-gold); color: white; transition: 0.3s; }
    .btn-premium:hover { background-color: #b39151; color: white; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(197, 160, 89, 0.4); }
    .card-premium { border: none; border-radius: 15px; transition: 0.3s; overflow: hidden; }
    .card-premium:hover { transform: translateY(-10px); box-shadow: 0 15px 30px rgba(0,0,0,0.1); }
    .bg-premium { background-color: var(--premium-gold); color: white; }
    .text-premium { color: var(--premium-gold); }

    /* Slider Styles */
    .hero-slider .carousel-item { height: 500px; background-size: cover; background-position: center; border-radius: 0 0 50px 50px; }
    .hero-slider .carousel-caption { background: rgba(0,0,0,0.4); backdrop-filter: blur(5px); border-radius: 20px; padding: 30px; bottom: 15%; text-align: left; max-width: 500px; }
    .hero-slider .carousel-caption h2 { font-size: 3rem; font-weight: 700; color: var(--premium-gold); }

    /* Banner Styles */
    .banner-section { padding: 60px 0; }
    .single-banner { position: relative; overflow: hidden; border-radius: 20px; margin-bottom: 30px; height: 250px; }
    .single-banner img { width: 100%; height: 100%; object-fit: cover; transition: 0.5s; }
    .single-banner:hover img { transform: scale(1.1); }
    .banner-content { position: absolute; top: 50%; left: 10%; transform: translateY(-50%); color: white; z-index: 2; }
    .banner-content h3 { font-size: 1.2rem; font-weight: 300; margin-bottom: 5px; }
    .banner-content h2 { font-size: 2.5rem; font-weight: 800; color: var(--premium-gold); }
    .banner-content p { font-size: 1rem; opacity: 0.9; }
    .single-banner::after { content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: linear-gradient(90deg, rgba(0,0,0,0.7) 0%, transparent 70%); }

    /* Pagination Styles */
    .pagination .page-link { color: #1a1a1a; border-radius: 5px; margin: 0 3px; border-color: #dee2e6; }
    .pagination .page-item.active .page-link { background-color: var(--premium-gold) !important; border-color: var(--premium-gold) !important; color: white !important; }
    .pagination .page-link:hover { background-color: #f0f0f0; color: var(--premium-gold); }
</style>
