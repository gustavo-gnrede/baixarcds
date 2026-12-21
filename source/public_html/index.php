<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>BaixarCDS - Catálogo de CDs e Músicas</title>
  <meta name="description" content="Catálogo de CDs, Álbuns e Músicas para download e streaming">
  <link rel="stylesheet" href="/assets/css/style.css">
  <link rel="stylesheet" href="/assets/css/owl.carousel.min.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel/1.3.3/owl.theme.default.min.css">
</head>
<body>
  <!-- Header -->
  <header class="navbar">
    <div class="container">
      <a href="/" class="logo">
        <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <rect x="3" y="3" width="7" height="7"></rect>
          <rect x="14" y="3" width="7" height="7"></rect>
          <rect x="3" y="14" width="7" height="7"></rect>
          <rect x="14" y="14" width="7" height="7"></rect>
          <line x1="3" y1="9" x2="21" y2="9"></line>
          <line x1="3" y1="15" x2="21" y2="15"></line>
          <line x1="9" y1="3" x2="9" y2="21"></line>
          <line x1="15" y1="3" x2="15" y2="21"></line>
        </svg>
        <span>baixarCDS</span>
      </a>
      <nav>
        <ul>
          <li><a href="/">Início</a></li>
          <li><a href="/artistas">Artistas</a></li>
          <li><a href="/albuns">Álbuns</a></li>
          <li><a href="/musicas">Músicas</a></li>
          <li><a href="/categorias">Gêneros</a></li>
          <li><a href="/login">Entrar</a></li>
          <li><a href="/registrar">Cadastro</a></li>
        </ul>
      </nav>
      <a href="#" class="btn-search">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"></circle>
          <path d="m21 21-4.35-4.35"></path>
        </svg>
      </a>
    </div>
  </header>

  <!-- Hero Section -->
  <section class="hero">
    <div class="container">
      <div class="hero-content">
        <div class="hero-text">
          <h1>BaixarCDS</h1>
          <p>O maior catálogo de CDs e músicas para download e streaming</p>
          <div class="search-box">
            <input type="text" placeholder="Buscar por artista, álbum ou música...">
            <button><svg width="20" height="20"><use href="#search"></use></svg></button>
          </div>
        </div>
        <div class="hero-img">
          <div class="card cd-card">
            <div class="cd-img">
              <img src="/assets/images/cd-default.jpg" alt="CD Exemplo">
            </div>
            <div class="cd-info">
              <h3>Nome do CD</h3>
              <p>Artista Popular</p>
              <span class="cd-ano">2024</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Categories -->
  <section class="categories">
    <div class="container">
      <div class="section-title">
        <h2>Gêneros Musicais</h2>
      </div>
      <div class="categories-grid">
        <a href="/categorias/forro" class="cat-item">
          <span>Forró</span>
          <span>🎵</span>
        </a>
        <a href="/categorias/sertanejo" class="cat-item">
          <span>Sertanejo</span>
          <span>🎸</span>
        </a>
        <a href="/categorias/pagode" class="cat-item">
          <span>Pagode</span>
          <span>🥁</span>
        </a>
        <a href="/categorias/funk" class="cat-item">
          <span>Funk</span>
          <span>💿</span>
        </a>
        <a href="/categorias/axe" class="cat-item">
          <span>Axé</span>
          <span>🌴</span>
        </a>
        <a href="/categorias/pop" class="cat-item">
          <span>Pop</span>
          <span>⭐</span>
        </a>
      </div>
    </div>
  </section>

  <!-- Top Álbuns -->
  <section class="top-albuns">
    <div class="container">
      <div class="section-title">
        <h2>Álbuns em Destaque</h2>
      </div>
      <div class="owl-carousel owl-theme top-albums-carousel">
        <!-- Album items will be loaded by PHP -->
        <div class="item">
          <div class="album-img">
            <img src="/assets/images/cd1.jpg" alt="Album 1">
          </div>
          <div class="album-info">
            <h3>CD Title</h3>
            <p>Artist Name</p>
            <span>Ano: 2024</span>
          </div>
          <div class="album-actions">
            <a href="/album/xyz" class="btn-play">Ouvir</a>
            <a href="/album/xyz/download" class="btn-download">Download</a>
          </div>
        </div>
        <div class="item">
          <div class="album-img">
            <img src="/assets/images/cd2.jpg" alt="Album 2">
          </div>
          <div class="album-info">
            <h3>CD Title</h3>
            <p>Artist Name</p>
            <span>Ano: 2023</span>
          </div>
          <div class="album-actions">
            <a href="/album/xyz" class="btn-play">Ouvir</a>
            <a href="/album/xyz/download" class="btn-download">Download</a>
          </div>
        </div>
        <div class="item">
          <div class="album-img">
            <img src="/assets/images/cd3.jpg" alt="Album 3">
          </div>
          <div class="album-info">
            <h3>CD Title</h3>
            <p>Artist Name</p>
            <span>Ano: 2024</span>
          </div>
          <div class="album-actions">
            <a href="/album/xyz" class="btn-play">Ouvir</a>
            <a href="/album/xyz/download" class="btn-download">Download</a>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Recent Músicas -->
  <section class="recentes">
    <div class="container">
      <div class="section-title">
        <h2>Músicas Recentes</h2>
      </div>
      <div class="grid grid-3">
        <!-- Music items -->
        <article class="music-card">
          <div class="music-img">
            <img src="/assets/images/music1.jpg" alt="Music">
          </div>
          <div class="music-info">
            <h3>Música</h3>
            <p>Artista</p>
          </div>
          <a href="/musica/xyz" class="btn-play-small">▶</a>
        </article>
        <article class="music-card">
          <div class="music-img">
            <img src="/assets/images/music2.jpg" alt="Music">
          </div>
          <div class="music-info">
            <h3>Música</h3>
            <p>Artista</p>
          </div>
          <a href="/musica/xyz" class="btn-play-small">▶</a>
        </article>
        <article class="music-card">
          <div class="music-img">
            <img src="/assets/images/music3.jpg" alt="Music">
          </div>
          <div class="music-info">
            <h3>Música</h3>
            <p>Artista</p>
          </div>
          <a href="/musica/xyz" class="btn-play-small">▶</a>
        </article>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer class="footer">
    <div class="container">
      <div class="footer-grid">
        <div class="footer-col">
          <h4>BaixarCDS</h4>
          <p>Catálogo de CDs e músicas desde 2024</p>
        </div>
        <div class="footer-col">
          <h4>Navegação</h4>
          <ul>
            <li><a href="/artistas">Artistas</a></li>
            <li><a href="/albuns">Álbuns</a></li>
            <li><a href="/musicas">Músicas</a></li>
            <li><a href="/categorias">Gêneros</a></li>
          </ul>
        </div>
        <div class="footer-col">
          <h4>Redes Sociais</h4>
          <div class="social-links">
            <a href="#"><svg><use href="#facebook"></use></svg></a>
            <a href="#"><svg><use href="#instagram"></use></svg></a>
            <a href="#"><svg><use href="#youtube"></use></svg></a>
          </div>
        </div>
      </div>
      <p class="footer-bottom">2024 BaixarCDS. Todos os direitos reservados.</p>
    </div>
  </footer>

  <!-- Mobile Menu -->
  <a href="#" class="mobile-menu-btn">☰ Menu</a>

  <script src="/assets/js/jquery.min.js"></script>
  <script src="/assets/js/owl.carousel.min.js"></script>
  <script>
    $(document).ready(function() {
      $('.owl-carousel').owlCarousel({
        loop: true,
        margin: 10,
        nav: true,
        responsive: {
          0: { items: 1 },
          600: { items: 3 },
          1000: { items: 5 }
        }
      });
    });
  </script>
</body>
</html>
