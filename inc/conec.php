<?php 
$host = 'localhost';
$nome = 'root';
$senha = '';
$db = 'SocialTec';
$conn = new mysqli($host, $nome, $senha, $db);
$resultado = $conn->query('SELECT nm_instituicao, ds_latitude_instituicao, ds_longitude_instituicao FROM tb_instituicoes;');
while ($conjson = $resultado->fetch_assoc()) 
    {
      $local[] = $conjson;
    }
    $local = json_encode($local);

?>