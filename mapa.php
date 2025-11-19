<!DOCTYPE html>
<?php
    include("inc/conec.php");
?>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>MapTest</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Leaflet CSS -->
  <link rel="stylesheet" href="https://unpkg.com/leaflet@1.6.0/dist/leaflet.css" integrity="sha512-xwE/Az9zrjBIphAcBb3F6JVqxf46+CDLwfLMHloNu6KEQCAWi6HcDUbeOfBIptF7tcCzusKFjFw2yuvEpDL9wQ==" crossorigin="" />
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Luckiest+Guy&display=swap" rel="stylesheet">
  <style>
        .luckiest {
      font-family: 'Luckiest Guy', cursive;
      letter-spacing: 2px;
    }
        #map {
      flex: 1;
      width: 100%;
    }
        .navbar-logo {
      height: 48px;
      width: auto;
      margin-right: 14px;
      transition: all 0.3s ease;
    }
    html, body {
      height: 100%;
      margin: 0;
      padding: 0;
    }

    body {
      display: flex;
      flex-direction: column;
    }

    .navbar-custom-bg {
      background-color: #FFF4DA !important;
    }

    .logo {
      width: 28px;
      height: 28px;
      border: 2px solid #86b28d;
      border-radius: 50%;
      display: inline-block;
      margin-right: 10px;
      vertical-align: middle;
    }
    /* --- ESTILOS DA NAVBAR --- */

/* Cor de fundo da Navbar */
.navbar-custom-bg {
    background-color: #477e50 !important;
      border:black !important; 
}

/* Estilo e cor do Brand (logo/nome) */
.navbar-brand {
    display: flex;
    align-items: center;
    color: #FFFDF7; /* Cor do texto */
}

/* Efeito hover no Brand */
.navbar-brand:hover {
    color: #FFFDF7;
}

/* Estilo do elemento de 'logo' dentro do Brand */
.logo {
    width: 28px;
    height: 28px;
    border: 2px solid #86b28d;
    border-radius: 50%;
    display: inline-block;
    margin-right: 10px;
    vertical-align: middle;
}

/* Alinhamento geral dos itens (links) da Navbar */
.navbar-nav {
    display: flex;
    align-items: center;
    
 
}

/* Cor e alinhamento dos textos dos links da Navbar */
.nav-link {
    color: #FFFDF7 !important;
    display: flex;
    align-items: center;
    padding: 0px 0px; 

     
}

/* Ajuste de margem para os itens no modo desktop/mobile */
.alinhar {
    margin-top: 0px !important;
    margin-left: 10px;
    margin-right: 10px;
}

/* Linha debaixo da palavra 'CIDADE' (ativa) */
.linha {
    position: absolute;
    bottom: -5px;
    left: 15%;
    width: 70%;
    height: 5px;
    background-color: #FFFDF7;
    border: none;
    border-radius: 10px;
    opacity: 1; 
    margin: 0;
    padding: 0;
}

/* Linha debaixo das palavras 'INÍCIO' e 'MAPA' (invisível inicialmente) */
.linha1 {
    position: absolute;
    bottom: -5px;
    left: 15%;
    width: 70%;
    height: 5px;
    background-color: #FFFDF7;
    border: none;
    border-radius: 10px;
    opacity: 0; 
    margin: 0;
    padding: 0;
}

/* Efeito: Ao passar o mouse, a linha INÍCIO/MAPA aparece */
.nav-item:hover .linha1 {
    opacity: 1;
    transition: 0.3s ease;
}


/* Efeito: Ao passar o mouse, a linha CIDADE fica transparente */
.nav-item:hover .linha {
    opacity: 0.2;
    transition: 0.3s ease;
}

/* Responsividade: Estilos para telas menores que 991px (mobile) */
@media (max-width: 991px) {
    /* Alinha os textos da navbar à esquerda no modo hambúrguer */
    .navbar-nav {
        align-items: flex-start;
    }

    /* Dá espaçamento vertical aos links no modo hambúrguer */
    .nav-link {
        text-align: flex-start;
        padding: 12px 0;
    }

    /* Deixa o item "Cidade" mais à esquerda no modo mobile */
    .tela-menor {
        align-items: flex-start;
        margin-left: 5px;
    }
}


  </style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-custom-bg border-bottom fixed-top">
    <div class="container">
        <a class="navbar-brand luckiest" href="#">
            <img src="imagem/logo.png" alt="Logo SOCIALTEC" class="navbar-logo">
                SOCIALTEC
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar"
            aria-controls="mainNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>


        <div class="collapse navbar-collapse justify-content-end francois-one-regular" id="mainNavbar">
            <ul class="navbar-nav mb-2 mb-lg-0">
                <li class="nav-item position-relative active alinhar">
                    <a class="nav-link" href="index.html">INÍCIO</a>
                    <hr class="linha1">
                </li>
                <li class="nav-item position-relative alinhar tela-menor">
                    <a class="nav-link" href="cidades.html">CIDADE</a>
                    <hr class="linha1">
                </li>
                <li class="nav-item position-relative alinhar">
                    <a class="nav-link" href="#">MAPA</a>
                    <hr class="linha">
                </li>
            </ul>

        </div>
    </div>
</nav>

  <!-- Mapa em tela cheia -->
  <div id="map"></div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Leaflet JS -->
  <script src="https://unpkg.com/leaflet@1.6.0/dist/leaflet.js" integrity="sha512-gZwIG9x3wUXg2hdXF6+rVkLF/0Vi9U8D2Ntg4Ga5I5BZpVkVxlJWbSQtXPSiUTtC0TjtGOmxa1AJPuV0CPthew==" crossorigin=""></script>

  <script>
    // Dou echo no JSON
    var dadosLocais = <?php echo $local; ?>;
    var map = L.map('map').setView([-24.1687902, -46.7854311], 13);
    //forEach para colocar todas as coordenadas que estão nos blocos
    dadosLocais.forEach(function(local) 
    {
            L.marker([local.ds_latitude_instituicao, local.ds_longitude_instituicao]).addTo(map)
                .bindPopup(local.nm_instituicao)
                .openPopup();
    });
    L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>'
    }).addTo(map);

    L.marker([-24.1687902, -46.7854311]).addTo(map)
      .bindPopup('ETEC de Itanhaém')
      .openPopup();
  </script>
</body>
</html>
