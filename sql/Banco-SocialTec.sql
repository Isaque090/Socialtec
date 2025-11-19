CREATE DATABASE SocialTec;
USE SocialTec;

CREATE TABLE tb_cidades (
    cd_cidade INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nm_cidade VARCHAR(45) NOT NULL
);


CREATE TABLE tb_categorias (
    cd_categoria INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nm_categoria VARCHAR(45) NOT NULL
);

CREATE TABLE tb_instituicoes (
    cd_instituicao INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nm_instituicao VARCHAR(100) NOT NULL,
    ds_horario_funcionamento_instituicao VARCHAR(50),
    ds_telefone_instituicao VARCHAR(20),
    ds_email_instituicao VARCHAR(85),
    ds_instagram_instituicao VARCHAR(80),
    ds_endereco_instituicao VARCHAR(100),
    ds_pix_instituicao VARCHAR(45),
    ds_longitude_instituicao VARCHAR(80),
    ds_latitude_instituicao VARCHAR(80),
    ds_site_instituicao VARCHAR(200),
    id_cidade INT NOT NULL,
    /* Adicionei a próxima linha */
    FOREIGN KEY (id_cidade) REFERENCES tb_cidades(cd_cidade)
);

SELECT * FROM tb_instituicoes AS i JOIN tb_cidades AS c ON i.id_cidade = c.cd_cidade;

INSERT INTO tb_cidades (nm_cidade) VALUES ('Itanhaém');
INSERT INTO tb_cidades (nm_cidade) VALUES ('Mongaguá');
INSERT INTO tb_cidades (nm_cidade) VALUES ('Peruíbe');
INSERT INTO tb_cidades (nm_cidade) VALUES ('Praia Grande');
INSERT INTO tb_cidades (nm_cidade) VALUES ('São Vicente');
INSERT INTO tb_cidades (nm_cidade) VALUES ('Santos');
SELECT * FROM tb_cidades;


CREATE TABLE tb_relacao_instituicoes_categorias (
    cd_instituicao_categoria INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_instituicao INT NOT NULL,
    id_categoria INT NOT NULL,
    /* Criei uma chave primária a parte 
    PRIMARY KEY (id_instituicao, id_categoria), */
    FOREIGN KEY (id_instituicao) REFERENCES tb_instituicoes(cd_instituicao),
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(cd_categoria)
);


-- itanhaem id=1
INSERT INTO tb_instituicoes (
    nm_instituicao,
    ds_horario_funcionamento_instituicao,
    ds_telefone_instituicao,
    ds_instagram_instituicao,
    ds_endereco_instituicao,
    ds_pix_instituicao,
    ds_longitude_instituicao,
    ds_latitude_instituicao,
    ds_site_instituicao,
    id_cidade)
VALUES 
('Lar dos Franciscanos',
'24H',
'(13)3427-1329',
'@crianfranciscana_22',
'R. Alípio Simões, 495 - Savoy, Itanhaém - SP, 11742-646',
'CNPJ: 10.864.893.0001/77',
'-46.77998554',
'-24.16282738',
'https://casadacriancalardosfranciscanos.org/',
1),

('Associação Beneficente de Amparo e Solidariedade',
'Das 7h às 17h',
'(13) 3426-1080',
'@creche_elza_galvao',
'R. Elza Galvão Branco, 365 - Jardim Suarão - Interior, Itanhaém - SP, 11740-000',
'CNPJ: 54.342.729/0001-56',
'-46.75510371',
'-24.16145157',
'https://elzagalvaobranco.com.br/',
1),

('Associação Amigos do Bem de Itanhaém',
'Informação indisponível.',
'Não há telefone.',
'@aab.itanhaem',
'R. Cuba, 175 - Mosteiro, Itanhaém - SP, 11740-000',
'EMAIL: aab.itanhaem@gmail.com',
'-46.78762592',
'-24.18058495',
'https://linkbio.co/aabitanhaem',
1),

('Instituto Gremar',
'Informação indisponível.',
'(13) 3426-8168',
'@institutogremar',
'Rua Cesário Bastos, 262, Jardim Mosteiro, Itanhaém - São Paulo, 11755-018, Brasil',
'Informação indisponível.',
'-46.786521',
'-24.184453',
'https://gremar.org.br/',
1);

-- mongaguá id=2

INSERT INTO tb_instituicoes (
    nm_instituicao,
    ds_horario_funcionamento_instituicao,
    ds_telefone_instituicao,
    ds_instagram_instituicao,
    ds_endereco_instituicao,
    ds_pix_instituicao,
    ds_longitude_instituicao,
    ds_latitude_instituicao,
    ds_site_instituicao,
    id_cidade)
VALUES 
('APAE Mongaguá',
'Das 8h às 18h',
'(13) 3448-2008',
'@apaemongagua',
'Rua Porto Alegre 791, Mongaguá, SP, 11730-000',
'EMAIL: apaemongagua@gmail.com',
'-46.613798',
'-24.089167',
'https://www.apaemongagua.org.br/',
2),

('Associação Amor é Vida',
'seg à sex 08:00–17:00, sáb 09:00–14:00',
'(13) 3303-6155',
'@amorevidamongagua',
'Av. Manoel Gomes Seabra, 747 - Vila Seabra, Mongaguá - SP, 11730-000',
'Email: associacaoamorevida@hotmail.com',
'-46.6560023',
'-24.1069053',
'https://www.ongassociacaoamorevida.com.br/',
2),

('Associação Sete Montanhas de Beneficência',
'seg à dom 19:00–23:00',
'(13) 3448-1157',
'FACE: associação sete montanhas de beneficência',
'Av. Jussara, 647 - Balneario Jussara, Mongaguá - SP, 11730-000',
'Não Encontrado',
'-46.6842301',
'-24.1203746',
'Não possuem site',
2),

('Ong Coletivo Reciclamar',
'apenas dom 10:00–00:00',
'(13) 98116-1749',
'FACE: Coletivo Reciclamar',
'Av. Dr. Luís Pereira Barreto, 136 - Vila Vera Cruz, Mongaguá - SP, 11730-000',
'CPF: 342.531.688-50',
'-46.6397',
'-24.104357',
'Não possuem site',
2);

-- peruíbe id=3

INSERT INTO tb_instituicoes (
    nm_instituicao,
    ds_horario_funcionamento_instituicao,
    ds_telefone_instituicao,
    ds_instagram_instituicao,
    ds_endereco_instituicao,
    ds_pix_instituicao,
    ds_longitude_instituicao,
    ds_latitude_instituicao,
    ds_site_instituicao,
    id_cidade)
VALUES 
('Ação Social Peruíbe',
'Informação indisponível.',
'(13) 3455-2266',
'@crechedaacaosocialdeperuibe',
'Rua Tucuruvi 100, Peruíbe, SP, 11750-000',
'CNPJ: 49.644.883/0001-61',
'-46.99912',
'-24.320338',
'https://acaosocialdeperuibe.org/',
3),

('Projeto Anjinhos da Rua',
'seg à dom, das 10h às 17h',
'(13) 3456-3201',
'@projetoanjinhosdarua',
'Estrada Armando Cunha, 3000, Centro, Peruíbe – SP, 11750-000',
'CNPJ: 09.332.142/0001-20',
'-46.98659',
'-24.25866',
'https://projetoanjinhosdarua.com.br/',
3),

('Instituto Relfe',
'Das 8h às 17:30h',
'(13) 3458-5384',
'@institutorelfe',
'Rua Dezessete, 130 - Vila Erminda, Peruíbe - SP, 11750-000',
'CNPJ: 12.947.128/0001-46',
'-46.94931738',
'-24.2603746',
'https://institutorelfe.org.br/',
3),

('ONG Vida & Surf',
'seg à qua, 8h às 11h, 13h às 17h',
'(13)99745-8737',
'@ongvidaesurf',
'Esquina com a - Rua das Rosas, Rua dos Sabiás (praia, 115 - Q.ta do Guarau, Peruíbe - SP, 11785-026',
'CNPJ: 21.984.337/0001-50',
'-47.01498196',
'-24.36880413',
'http://www.vidaesurf.org/',
3);

-- praia grande id=4

INSERT INTO tb_instituicoes (
    nm_instituicao,
    ds_horario_funcionamento_instituicao,
    ds_telefone_instituicao,
    ds_instagram_instituicao,
    ds_endereco_instituicao,
    ds_pix_instituicao,
    ds_longitude_instituicao,
    ds_latitude_instituicao,
    ds_site_instituicao,
    id_cidade)
VALUES 
('ONG Cristal de Rocha',
'Informação indisponível.',
'(13) 3594-8648',
'@ongcristalderocha',
'R. Cort. Álvaro Siqueira Granado, 157 - Jardim Samambaia, Praia Grande - SP, 11712-440',
'Informação indisponível.',
'-46.52477695',
'-24.03777343',
'Não possuem site',
4),

('Instituto Help',
'Informação indisponível.',
'(13) 99801-9054',
'@institutohelp.praiagrande',
'R. Eurípedes Barsanulfo, 57 - Aviação, Praia Grande - SP,11717-260',
'Informação indisponível.',
'-46.44057702',
'-24.01077607',
'Site está fora do ar.',
4),

('Instituto PG Social',
'seg à dom, 06:00–17:00',
'(13) 3495-3263',
'@institutopgsocial',
'R. Manoel Rodrigues dos Reis, 399 - Vila Sonia, Praia Grande - SP, 11722-110',
'Informação indisponível.',
'-46.450157',
'-24.002545',
'http://www.institutopgsocial.org.br/',
4),

('Associação de Amparo aos Animais de Praia Grande',
'seg à sex, 08:30–21:00. sab à dom, 09:00 - 17:00',
'(13) 3479-2288',
'@	aaapgoficial',
'Av. Lasar Segall, 388 - Jardim Samambaia, Praia Grande - SP, 11713-000',
'EMAIL: amparoanimalpg@gmail.com',
'-46.522818',
'-24.036596',
'http://www.institutopgsocial.org.br/',
4);

-- são vicente id=5

INSERT INTO tb_instituicoes (
    nm_instituicao,
    ds_horario_funcionamento_instituicao,
    ds_telefone_instituicao,
    ds_instagram_instituicao,
    ds_endereco_instituicao,
    ds_pix_instituicao,
    ds_longitude_instituicao,
    ds_latitude_instituicao,
    ds_site_instituicao,
    id_cidade)
VALUES 
('Sociedade de São Vicente de Paulo',
'Das 8h às 17h',
'(13)98206-0032',
'@ssvp.brasil',
'R. Marquês de São Vicente, 178 - Centro, São Vicente - SP, 11310-180',
'Pix gerado na hora',
'-46.39187868',
'-23.96291492',
'https://www.ssvpbrasil.org.br/',
5),

('ONG Frutos do Amanhã',
'seg à sáb, das 09h às 12h, 14h às 18h',
'(13) 98858-5602',
'@ongfrutosdoamanha',
'R. Geralda Martins de Oliveira, 355 - Vila Matias, São Vicente - SP, 11345-230',
'CNPJ: 14.538.126/0001-29',
'-46.49013',
'-23.99174',
'Site está fora do ar.',
5),

('ONG Nós por Nós',
'seg, qua, sex das 08h às 16h',
'(13) 99625-7509',
'@nosongnospor',
'Lagoa Irmã Dolores - Jardim Irmã Dolores, São Vicente - SP',
'CNPJ: 49.427.244/0001-44',
'-46.45478',
'-23.97889',
'https://www.atados.com.br/ong/acao-nos-por-nos',
5),

('Ong Bonequinha de Ouro',
'seg à sex 09:00–17:00, sáb 09:00–14:00',
'(13) 3329-8125',
'@ongbonequinhadeouro',
'Av. Prefeito José Monteiro, 304 - Jardim Independência, São Vicente - SP, 11380-000',
'CNPJ: 37.249.482.0001-28',
'-46.37534971',
'-23.9629774',
'Não possuem site',
5);

-- santos id=6

INSERT INTO tb_instituicoes (
    nm_instituicao,
    ds_horario_funcionamento_instituicao,
    ds_telefone_instituicao,
    ds_instagram_instituicao,
    ds_endereco_instituicao,
    ds_pix_instituicao,
    ds_longitude_instituicao,
    ds_latitude_instituicao,
    ds_site_instituicao,
    id_cidade)
VALUES 
('Associação Casa da Criança de Santos',
'Das 9h às 18h',
'(13)3222-4500',
'@casadacriancasantos',
'Av. Conselheiro Rodrigues Alves, 120 - Macuco, Santos - SP, 11015-200',
'CNPJ: 58.218.215/0001-63',
'-46.31266028',
'-23.95630659',
'http://casadacriancasantos.org.br/',
6),

('Instituto Elos',
'Das 9h às 19h',
'(13) 2138-4390',
'@elosbrasil',
'Rua Mal. Hermes 37, Santos, SP, 11025-040',
'Pix gerado na hora',
'-46.321134',
'-23.959859',
'https://institutoelos.org/',
6),

('Patinhas que Brilham',
'Das 8h às 17:30h',
'(13) 99782-5737',
'@ongpatinhasquebrilham',
'Rua Saturnino de Brito, 138, Marapé, Santos - São Paulo, 11070-001',
'CNPJ: 30.851.251/0001-40',
'-46.34591',
'-23.954821',
'https://www.ongpatinhasquebrilham.com.br/',
6),

('Casa da Vó Benedita',
'Das 9h às 17h',
'(13) 3299-5415',
'@casavobenedita',
'Av. Conselheiro Nébias, 126 - Paquetá, Santos - SP, 11015-000',
'CNPJ: 55.674.980/0001-08',
'-46.3210716',
'-23.93808276',
'https://casavobenedita.org.br/',
6);


CREATE TABLE tb_imagens (
	cd_imagem_instituicao INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ds_endereco_imagem VARCHAR(255) NOT NULL,
    id_instituicao INT NOT NULL,
     FOREIGN KEY (id_instituicao) REFERENCES tb_instituicoes(cd_instituicao)
     );