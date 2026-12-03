-- ====================================================================
-- DADOS FAKE INICIAIS DO BANCO RELACIONAL (H2) - VIAJA JUNTO API
-- ====================================================================
-- Carregado só no perfil "dev" (spring.sql.init.mode=always em application-dev.yaml).
-- As avaliações moram no DynamoDB: os contadores (avaliacao_media/total_avaliacoes) partem de 0
-- e o AvaliacaoSeedRunner (perfil "dev") os recalcula a partir das avaliações de exemplo.

-- 1. USUÁRIOS (users)
-- Não há senha: a autenticação é do Firebase. O firebase_uid fixo de cada usuário é o "sub" que os
-- testes usam para gerar tokens. São usuários só de desenvolvimento: como o uid já está definido, uma
-- conta Firebase real com o mesmo e-mail não os assume (a API responde 401).
INSERT INTO users (id, nome, email, firebase_uid, avatar_url, data_criacao)
VALUES (1, 'Ana Silva', 'ana.silva@email.com', 'dev-firebase-uid-ana', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330', CURRENT_TIMESTAMP());

INSERT INTO users (id, nome, email, firebase_uid, avatar_url, data_criacao)
VALUES (2, 'Carlos Eduardo', 'carlos.eduardo@email.com', 'dev-firebase-uid-carlos', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d', CURRENT_TIMESTAMP());

INSERT INTO users (id, nome, email, firebase_uid, avatar_url, data_criacao)
VALUES (3, 'Beatriz Souza', 'beatriz.souza@email.com', 'dev-firebase-uid-beatriz', 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80', CURRENT_TIMESTAMP());


-- 2. CATÁLOGO DE DESTINOS (destinos_catalogo)
INSERT INTO destinos_catalogo (id, nome, pais, codigo_pais_iso, cidade, estado, descricao, categoria, foto_url, avaliacao_media, total_avaliacoes) 
VALUES (1, 'Paris', 'França', 'FRA', 'Paris', 'Île-de-France', 'A incrível Cidade Luz com a Torre Eiffel e museu do Louvre.', 'cultural', 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34', 0.0, 0);

INSERT INTO destinos_catalogo (id, nome, pais, codigo_pais_iso, cidade, estado, descricao, categoria, foto_url, avaliacao_media, total_avaliacoes) 
VALUES (2, 'Rio de Janeiro', 'Brasil', 'BRA', 'Rio de Janeiro', 'RJ', 'Cidade Maravilhosa repleta de praias icônicas e o Cristo Redentor.', 'praia', 'https://images.unsplash.com/photo-1483729558449-99ef09a8c325', 0.0, 0);

INSERT INTO destinos_catalogo (id, nome, pais, codigo_pais_iso, cidade, estado, descricao, categoria, foto_url, avaliacao_media, total_avaliacoes) 
VALUES (3, 'Tóquio', 'Japão', 'JPN', 'Tóquio', 'Kanto', 'Metrópole vibrante mesclando tecnologia futurista e tradição millenar.', 'cidade', 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf', 0.0, 0);

INSERT INTO destinos_catalogo (id, nome, pais, codigo_pais_iso, cidade, estado, descricao, categoria, foto_url, avaliacao_media, total_avaliacoes) 
VALUES (4, 'Bariloche', 'Argentina', 'ARG', 'San Carlos de Bariloche', 'Río Negro', 'Famosa por suas montanhas com neve, lagos cristalinos e chocolates.', 'natureza', 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Vista_panor%C3%A1mica_de_San_Carlos_de_Bariloche.jpg/960px-Vista_panor%C3%A1mica_de_San_Carlos_de_Bariloche.jpg', 0.0, 0);


-- Destinos da América do Sul e Lisboa. Fotos do Wikimedia Commons (licenças livres; autor e licença
-- na página do arquivo). As atrações e hospedagens deles estão no fim da seção 3.
INSERT INTO destinos_catalogo (id, nome, pais, codigo_pais_iso, cidade, estado, descricao, categoria, foto_url, avaliacao_media, total_avaliacoes) VALUES
(5, 'Porto Alegre', 'Brasil', 'BRA', 'Porto Alegre', 'RS', 'Capital gaúcha às margens do Guaíba, com pôr do sol famoso, parques arborizados e o Mercado Público.', 'cidade', 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Orla_do_Gua%C3%ADba_2.jpg/960px-Orla_do_Gua%C3%ADba_2.jpg', 0.0, 0),
(6, 'Montevidéu', 'Uruguai', 'URY', 'Montevidéu', 'Montevidéu', 'Capital uruguaia tranquila, com a Rambla de 22 km à beira do Rio da Prata e a charmosa Ciudad Vieja.', 'cidade', 'https://upload.wikimedia.org/wikipedia/commons/8/87/Rambla_de_montevideo.jpg', 0.0, 0),
(7, 'Buenos Aires', 'Argentina', 'ARG', 'Buenos Aires', 'Buenos Aires', 'Cidade do tango, dos cafés históricos e das parrillas, com bairros cheios de personalidade.', 'cultural', 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/32/Obelisco_de_Buenos_Aires_visto_desde_Avenida_9_de_Julio_y_Lavalle.jpg/960px-Obelisco_de_Buenos_Aires_visto_desde_Avenida_9_de_Julio_y_Lavalle.jpg', 0.0, 0),
(8, 'Santiago', 'Chile', 'CHL', 'Santiago', 'Região Metropolitana', 'Capital chilena aos pés da Cordilheira dos Andes, porta de entrada para vinícolas e estações de esqui.', 'cidade', 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b6/Sanhattan_desde_el_Cerro_San_Crist%C3%B3bal%2C_Santiago_de_Chile.jpg/960px-Sanhattan_desde_el_Cerro_San_Crist%C3%B3bal%2C_Santiago_de_Chile.jpg', 0.0, 0),
(9, 'Lisboa', 'Portugal', 'PRT', 'Lisboa', 'Lisboa', 'Cidade das sete colinas, com bondinhos amarelos, miradouros, fado e pastéis de nata.', 'cultural', 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Vistas_de_Lisboa_desde_Miradouro_da_Gra%C3%A7a%2C_Portugal%2C_2012-05-12%2C_DD_02.JPG/960px-Vistas_de_Lisboa_desde_Miradouro_da_Gra%C3%A7a%2C_Portugal%2C_2012-05-12%2C_DD_02.JPG', 0.0, 0);


-- 3. CATÁLOGO DE ATIVIDADES (catalogo_atividades)
INSERT INTO catalogo_atividades (id, nome, tipo, localizacao, cidade, pais, descricao, foto_url, preco_medio, avaliacao_media, total_avaliacoes)
VALUES (1, 'Visita à Torre Eiffel', 'Passeio', 'Champ de Mars', 'Paris', 'França', 'Ingresso com acesso ao topo da famosa estrutura de ferro.', 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f', 150.00, 0.0, 0);

INSERT INTO catalogo_atividades (id, nome, tipo, localizacao, cidade, pais, descricao, foto_url, preco_medio, avaliacao_media, total_avaliacoes)
VALUES (2, 'Passeio de Bondinho no Pão de Açúcar', 'Passeio', 'Urca', 'Rio de Janeiro', 'Brasil', 'Teleférico com vista panorâmica espetacular da baía de Guanabara.', 'https://images.unsplash.com/photo-1516306580123-e6e52b1b7b5f', 120.00, 0.0, 0);

INSERT INTO catalogo_atividades (id, nome, tipo, localizacao, cidade, pais, descricao, foto_url, preco_medio, avaliacao_media, total_avaliacoes)
VALUES (3, 'Jantar Tradicional de Lamen em Shibuya', 'Gastronomia', 'Shibuya Crossing', 'Tóquio', 'Japão', 'Experiência gastronômica autêntica nos becos de Tóquio.', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624', 60.00, 0.0, 0);

INSERT INTO catalogo_atividades (id, nome, tipo, localizacao, cidade, pais, descricao, foto_url, preco_medio, avaliacao_media, total_avaliacoes)
VALUES (4, 'Aula de Esqui Cerro Catedral', 'Passeio', 'Cerro Catedral', 'Bariloche', 'Argentina', 'Aula prática de esqui na neve com equipamento incluso.', 'https://images.unsplash.com/photo-1551698618-1dfe5d97d256', 300.00, 0.0, 0);

-- Mais atrações e as hospedagens de cada destino. Hospedagem também é uma atividade do catálogo
-- (tipo 'Hospedagem'); nela, preco_medio é o preço médio da diária. Os hotéis são fictícios: as fotos deles
-- mostram o bairro, não um hotel real. Fotos do Wikimedia Commons (CC BY, CC BY-SA, CC0 ou domínio público);
-- autor e licença de cada uma estão na página do arquivo (commons.wikimedia.org/wiki/File:<nome do arquivo>).
INSERT INTO catalogo_atividades (id, nome, tipo, localizacao, cidade, pais, descricao, foto_url, preco_medio, avaliacao_media, total_avaliacoes) VALUES
-- Rio de Janeiro
(5,  'Cristo Redentor', 'Passeio', 'Corcovado', 'Rio de Janeiro', 'Brasil', 'Subida de trem pelo Corcovado até a estátua, com vista de toda a cidade.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4f/Christ_the_Redeemer_-_Cristo_Redentor.jpg/960px-Christ_the_Redeemer_-_Cristo_Redentor.jpg', 110.00, 0.0, 0),
(6,  'Museu do Amanhã', 'Cultura', 'Praça Mauá', 'Rio de Janeiro', 'Brasil', 'Museu de ciências sobre o futuro do planeta, na zona portuária revitalizada.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/63/Museu_do_Amanh%C3%A3_rio.jpg/960px-Museu_do_Amanh%C3%A3_rio.jpg', 30.00, 0.0, 0),
(7,  'Escadaria Selarón', 'Cultura', 'Lapa', 'Rio de Janeiro', 'Brasil', 'Os 215 degraus de azulejos coloridos que ligam a Lapa a Santa Teresa.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fc/Escadaria_Selar%C3%B3n_-_Rio_de_Janeiro_-_20240417062601.jpg/960px-Escadaria_Selar%C3%B3n_-_Rio_de_Janeiro_-_20240417062601.jpg', 0.00, 0.0, 0),
(8,  'Hotel Vista Copacabana', 'Hospedagem', 'Avenida Atlântica, Copacabana', 'Rio de Janeiro', 'Brasil', 'Hotel de frente para a praia, com café da manhã e piscina na cobertura.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a3/Avenida_Atl%C3%A2ntica_em_Copacabana.jpg/960px-Avenida_Atl%C3%A2ntica_em_Copacabana.jpg', 650.00, 0.0, 0),
(9,  'Hostel Ipanema Beach', 'Hospedagem', 'Ipanema', 'Rio de Janeiro', 'Brasil', 'Quartos compartilhados e privativos a duas quadras da praia de Ipanema.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/32/Rua_Vinicius_de_Moraes%2C_Ipanema%2C_Rio_de_Janeiro.jpg/960px-Rua_Vinicius_de_Moraes%2C_Ipanema%2C_Rio_de_Janeiro.jpg', 140.00, 0.0, 0),
-- Paris
(10, 'Museu do Louvre', 'Cultura', '1º arrondissement', 'Paris', 'França', 'O maior museu de arte do mundo, casa da Mona Lisa.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/Louvre_Museum_Wikimedia_Commons.jpg/960px-Louvre_Museum_Wikimedia_Commons.jpg', 120.00, 0.0, 0),
(11, 'Cruzeiro no Rio Sena', 'Passeio', 'Port de la Bourdonnais', 'Paris', 'França', 'Passeio de barco de uma hora passando pelos principais monumentos.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ec/Bateau-mouche_et_Tour_Eiffel_%2832635502162%29.jpg/960px-Bateau-mouche_et_Tour_Eiffel_%2832635502162%29.jpg', 90.00, 0.0, 0),
(12, 'Hôtel Petit Marais', 'Hospedagem', 'Le Marais', 'Paris', 'França', 'Hotel boutique em prédio histórico, perto da Place des Vosges.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Place_des_Vosges%2C_Paris%2C_porte_du_n%C2%B0_15.JPG/960px-Place_des_Vosges%2C_Paris%2C_porte_du_n%C2%B0_15.JPG', 980.00, 0.0, 0),
(13, 'Auberge Montmartre', 'Hospedagem', 'Montmartre', 'Paris', 'França', 'Albergue simples e animado aos pés da Sacré-Cœur.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/78/L%27escalier_de_droite_menant_%C3%A0_la_Basilique_de_Montmartre_-_GT_03_-_2024.jpg/960px-L%27escalier_de_droite_menant_%C3%A0_la_Basilique_de_Montmartre_-_GT_03_-_2024.jpg', 260.00, 0.0, 0),
-- Tóquio
(14, 'Templo Senso-ji', 'Cultura', 'Asakusa', 'Tóquio', 'Japão', 'O templo budista mais antigo de Tóquio e a rua de lojas Nakamise.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/09/20181123_Sens%C5%8D-ji-3.jpg/960px-20181123_Sens%C5%8D-ji-3.jpg', 0.00, 0.0, 0),
(15, 'Mirante Shibuya Sky', 'Passeio', 'Shibuya', 'Tóquio', 'Japão', 'Terraço a 230 metros de altura com vista do cruzamento de Shibuya.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a1/Shibuya_Sky_Observation_Deck_%2853415730632%29.jpg/960px-Shibuya_Sky_Observation_Deck_%2853415730632%29.jpg', 110.00, 0.0, 0),
(16, 'Hotel Sakura Shinjuku', 'Hospedagem', 'Shinjuku', 'Tóquio', 'Japão', 'Hotel compacto ao lado da estação de Shinjuku.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d8/Buildings_with_colorful_neon_street_signs_at_blue_hour%2C_Shinjuku%2C_Tokyo.jpg/960px-Buildings_with_colorful_neon_street_signs_at_blue_hour%2C_Shinjuku%2C_Tokyo.jpg', 720.00, 0.0, 0),
(17, 'Cápsula Akihabara', 'Hospedagem', 'Akihabara', 'Tóquio', 'Japão', 'Hotel cápsula barato e central, perfeito para quem só vai dormir.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0c/Akihabara_Night.jpg/960px-Akihabara_Night.jpg', 210.00, 0.0, 0),
-- Bariloche
(18, 'Circuito Chico', 'Passeio', 'Avenida Bustillo', 'Bariloche', 'Argentina', 'Passeio pelos lagos e mirantes mais bonitos dos arredores da cidade.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d6/Argentina_Bariloche_CircuitoChico.jpg/960px-Argentina_Bariloche_CircuitoChico.jpg', 95.00, 0.0, 0),
(19, 'Chocolates da Calle Mitre', 'Gastronomia', 'Calle Mitre', 'Bariloche', 'Argentina', 'Roteiro de degustação pelas chocolaterias tradicionais do centro.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2f/C._Mitre%2C_Bariloche.jpg/960px-C._Mitre%2C_Bariloche.jpg', 60.00, 0.0, 0),
(20, 'Cabanas Nahuel Huapi', 'Hospedagem', 'Beira do Lago Nahuel Huapi', 'Bariloche', 'Argentina', 'Cabanas de madeira com lareira e vista para o lago.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/48/La_vida_tranquila_%2825922837736%29.jpg/960px-La_vida_tranquila_%2825922837736%29.jpg', 580.00, 0.0, 0),
(21, 'Hostel Centro Bariloche', 'Hospedagem', 'Centro Cívico', 'Bariloche', 'Argentina', 'Hostel perto do Centro Cívico e das paradas de ônibus para as estações de esqui.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b6/Centro_c%C3%ADvico_de_San_Carlos_de_Bariloche_en_2022.jpg/960px-Centro_c%C3%ADvico_de_San_Carlos_de_Bariloche_en_2022.jpg', 170.00, 0.0, 0);

-- Atrações e hospedagens de Porto Alegre, Montevidéu, Buenos Aires, Santiago e Lisboa (hotéis fictícios;
-- as fotos mostram o bairro).
INSERT INTO catalogo_atividades (id, nome, tipo, localizacao, cidade, pais, descricao, foto_url, preco_medio, avaliacao_media, total_avaliacoes) VALUES
-- Porto Alegre
(22, 'Usina do Gasômetro', 'Cultura', 'Centro Histórico', 'Porto Alegre', 'Brasil', 'Antiga usina transformada em centro cultural, com terraço de frente para o Guaíba.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/47/Usina_do_Gas%C3%B4metro_rooftop.jpg/960px-Usina_do_Gas%C3%B4metro_rooftop.jpg', 0.00, 0.0, 0),
(23, 'Mercado Público de Porto Alegre', 'Gastronomia', 'Centro Histórico', 'Porto Alegre', 'Brasil', 'Mercado de 1869 com bancas de erva-mate, peixarias e restaurantes tradicionais.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/00/Mercado_P%C3%BAblico_de_Porto_Alegre_2021_4.jpg/960px-Mercado_P%C3%BAblico_de_Porto_Alegre_2021_4.jpg', 50.00, 0.0, 0),
(24, 'Casa de Cultura Mario Quintana', 'Cultura', 'Rua dos Andradas', 'Porto Alegre', 'Brasil', 'Antigo Hotel Majestic, onde viveu o poeta, hoje com cinemas, exposições e café no terraço.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Casa_de_Cultura_Mario_Quintana_-_Antigo_Hotel_Majestic_01.jpg/960px-Casa_de_Cultura_Mario_Quintana_-_Antigo_Hotel_Majestic_01.jpg', 0.00, 0.0, 0),
(25, 'Hotel Moinhos Garden', 'Hospedagem', 'Moinhos de Vento', 'Porto Alegre', 'Brasil', 'Hotel em bairro arborizado, perto do Parcão e de bares e cafés.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Galeria_Moinhos_de_Vento%2C_Moinhos_de_Vento%2C_Porto_Alegre%2C_junho_de_2023_%281%29.jpg/960px-Galeria_Moinhos_de_Vento%2C_Moinhos_de_Vento%2C_Porto_Alegre%2C_junho_de_2023_%281%29.jpg', 420.00, 0.0, 0),
(26, 'Hostel Cais do Porto', 'Hospedagem', 'Centro Histórico', 'Porto Alegre', 'Brasil', 'Hostel simples a poucos passos do Cais Mauá e do Mercado Público.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/20/Cais_Mau%C3%A1_by_Renato_Soares_%28edited%29.jpg/960px-Cais_Mau%C3%A1_by_Renato_Soares_%28edited%29.jpg', 110.00, 0.0, 0),
-- Montevidéu
(27, 'Ciudad Vieja a pé', 'Passeio', 'Ciudad Vieja', 'Montevidéu', 'Uruguai', 'Caminhada pela Praça Independência, o Palácio Salvo e as ruas do centro histórico.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Ciudad_Vieja_de_Montevideo_a%C3%A9reo.jpg/960px-Ciudad_Vieja_de_Montevideo_a%C3%A9reo.jpg', 40.00, 0.0, 0),
(28, 'Mercado del Puerto', 'Gastronomia', 'Ciudad Vieja', 'Montevidéu', 'Uruguai', 'Parrillas tradicionais com assado na brasa num mercado de ferro do século XIX.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/2016_Mercado_del_Puerto_de_Montevideo.jpg/960px-2016_Mercado_del_Puerto_de_Montevideo.jpg', 120.00, 0.0, 0),
(29, 'Pôr do sol na Rambla', 'Passeio', 'Rambla de Pocitos', 'Montevidéu', 'Uruguai', 'Fim de tarde caminhando ou pedalando pela orla mais longa da cidade.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ae/Atardecer_en_Pocitos%2C_Montevideo%2C_Uruguay.jpg/960px-Atardecer_en_Pocitos%2C_Montevideo%2C_Uruguay.jpg', 0.00, 0.0, 0),
(30, 'Hostel Playa Pocitos', 'Hospedagem', 'Pocitos', 'Montevidéu', 'Uruguai', 'Hostel descontraído a uma quadra da praia de Pocitos.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/39/04._Playa_Pocitos_Pano.jpg/960px-04._Playa_Pocitos_Pano.jpg', 130.00, 0.0, 0),
(31, 'Hotel Rambla Sur', 'Hospedagem', 'Rambla Sur', 'Montevidéu', 'Uruguai', 'Hotel com vista para o Rio da Prata, entre a Ciudad Vieja e Punta Carretas.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/38/Montevideo_Rambla-20110506-RM-120836.jpg/960px-Montevideo_Rambla-20110506-RM-120836.jpg', 480.00, 0.0, 0),
-- Buenos Aires
(32, 'Caminito e La Boca', 'Passeio', 'La Boca', 'Buenos Aires', 'Argentina', 'As casas coloridas de chapa, os artistas de rua e o estádio La Bombonera.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ed/Casa_en_Caminito%2C_La_Boca%2C_Buenos_Aires.jpg/960px-Casa_en_Caminito%2C_La_Boca%2C_Buenos_Aires.jpg', 0.00, 0.0, 0),
(33, 'Teatro Colón', 'Cultura', 'Microcentro', 'Buenos Aires', 'Argentina', 'Visita guiada a uma das casas de ópera mais importantes do mundo.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b1/Teatro_Col%C3%B3n%2C_Buenos_Aires_01.jpg/960px-Teatro_Col%C3%B3n%2C_Buenos_Aires_01.jpg', 90.00, 0.0, 0),
(34, 'Show de tango em San Telmo', 'Cultura', 'San Telmo', 'Buenos Aires', 'Argentina', 'Jantar com show de tango num bar histórico do bairro.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ae/Bar_en_San_Telmo%2C_Buenos_Aires_ARG.jpg/960px-Bar_en_San_Telmo%2C_Buenos_Aires_ARG.jpg', 250.00, 0.0, 0),
(35, 'Hotel Dique Madero', 'Hospedagem', 'Puerto Madero', 'Buenos Aires', 'Argentina', 'Hotel moderno de frente para as docas, perto da Ponte da Mulher.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/72/Puerto_Madero%2C_dique_3.jpg/960px-Puerto_Madero%2C_dique_3.jpg', 690.00, 0.0, 0),
(36, 'Hostel Palermo Soho', 'Hospedagem', 'Palermo', 'Buenos Aires', 'Argentina', 'Hostel no bairro dos bares, brechós e restaurantes da moda.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Palermo_-_Buenos_Aires_-_Argentina_-_2023.jpg/960px-Palermo_-_Buenos_Aires_-_Argentina_-_2023.jpg', 120.00, 0.0, 0),
-- Santiago
(37, 'Teleférico do Cerro San Cristóbal', 'Passeio', 'Parque Metropolitano', 'Santiago', 'Chile', 'Subida de teleférico até o mirante com a cidade e os Andes ao fundo.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/21/Telef%C3%A9rico_de_Santiago_-_Junio_2017_-_01.jpg/960px-Telef%C3%A9rico_de_Santiago_-_Junio_2017_-_01.jpg', 45.00, 0.0, 0),
(38, 'Vinícola no Vale do Maipo', 'Gastronomia', 'Pirque', 'Santiago', 'Chile', 'Visita com degustação de vinhos numa vinícola tradicional ao sul da cidade.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e3/Vineyard%2C_Concha_y_Toro%2C_Chile_-_panoramio.jpg/960px-Vineyard%2C_Concha_y_Toro%2C_Chile_-_panoramio.jpg', 180.00, 0.0, 0),
(39, 'Cerro Santa Lucía', 'Passeio', 'Centro', 'Santiago', 'Chile', 'Morro ajardinado no centro, com escadarias, fontes e vista panorâmica.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a1/Vista_de_Santiago_desde_el_cerro_Santa_Luc%C3%ADa.jpg/960px-Vista_de_Santiago_desde_el_cerro_Santa_Luc%C3%ADa.jpg', 0.00, 0.0, 0),
(40, 'Hotel Boutique Lastarria', 'Hospedagem', 'Barrio Lastarria', 'Santiago', 'Chile', 'Hotel charmoso no bairro boêmio, cercado de cafés, livrarias e museus.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ed/Barrio_Lastarria_Santiago.jpg/960px-Barrio_Lastarria_Santiago.jpg', 540.00, 0.0, 0),
(41, 'Hostel Bellavista Andes', 'Hospedagem', 'Providencia', 'Santiago', 'Chile', 'Hostel com terraço e vista para a cordilheira, perto do metrô.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fb/Providencia_and_the_Andes_viewed_from_Bellavista%2C_Santiago_%285126208048%29.jpg/960px-Providencia_and_the_Andes_viewed_from_Bellavista%2C_Santiago_%285126208048%29.jpg', 140.00, 0.0, 0),
-- Lisboa
(42, 'Torre de Belém', 'Cultura', 'Belém', 'Lisboa', 'Portugal', 'Fortaleza manuelina do século XVI à beira do Tejo, símbolo das navegações.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/Torre_Bel%C3%A9m_April_2009-4a.jpg/960px-Torre_Bel%C3%A9m_April_2009-4a.jpg', 60.00, 0.0, 0),
(43, 'Elétrico 28', 'Passeio', 'Graça → Estrela', 'Lisboa', 'Portugal', 'O bondinho amarelo que sobe e desce as colinas passando por Alfama e Baixa.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/Tram_28_Lisbon_Portuguese.jpg/960px-Tram_28_Lisbon_Portuguese.jpg', 20.00, 0.0, 0),
(44, 'Pastéis de Belém', 'Gastronomia', 'Belém', 'Lisboa', 'Portugal', 'A confeitaria que faz os pastéis de nata pela receita original desde 1837.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/ff/Pastel_de_Nata_Past%C3%A9is_de_Bel%C3%A9m_%283780458880%29.jpg/960px-Pastel_de_Nata_Past%C3%A9is_de_Bel%C3%A9m_%283780458880%29.jpg', 15.00, 0.0, 0),
(45, 'Hotel Miradouro Alfama', 'Hospedagem', 'Alfama', 'Lisboa', 'Portugal', 'Hotel pequeno nas vielas de Alfama, perto das casas de fado.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/07/Alfama_0001.jpg/960px-Alfama_0001.jpg', 750.00, 0.0, 0),
(46, 'Hostel Bairro Alto', 'Hospedagem', 'Bairro Alto', 'Lisboa', 'Portugal', 'Hostel animado no bairro da noite lisboeta, perto do Chiado.', 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Lisboa_-_Bairro_Alto_%2853860263796%29.jpg/960px-Lisboa_-_Bairro_Alto_%2853860263796%29.jpg', 160.00, 0.0, 0);


-- 4. VIAGENS (viagens)
INSERT INTO viagens (id, nome, descricao, data_inicio, data_fim, status, codigo_convite, criador_id, data_criacao, data_atualizacao)
VALUES (1, 'Férias na Europa 2026', 'Mochilão cultural pela Europa explorando Paris e arredores.', '2026-11-10', '2026-11-20', 'EM_PLANEJAMENTO', 'EUR2026CODE1', 1, CURRENT_TIMESTAMP(), CURRENT_TIMESTAMP());

INSERT INTO viagens (id, nome, descricao, data_inicio, data_fim, status, codigo_convite, criador_id, data_criacao, data_atualizacao)
VALUES (2, 'Ano Novo no Rio', 'Celebração de réveillon com amigos nas praias de Copacabana.', '2026-12-28', '2027-01-03', 'CONFIRMADA', 'RIO2027CODE2', 2, CURRENT_TIMESTAMP(), CURRENT_TIMESTAMP());


-- 5. MEMBROS DA VIAGEM (membros_viagem)
INSERT INTO membros_viagem (id, viagem_id, usuario_id, permissao, data_entrada)
VALUES (1, 1, 1, 'CRIADOR', CURRENT_TIMESTAMP());

INSERT INTO membros_viagem (id, viagem_id, usuario_id, permissao, data_entrada)
VALUES (2, 1, 3, 'EDITOR', CURRENT_TIMESTAMP());

INSERT INTO membros_viagem (id, viagem_id, usuario_id, permissao, data_entrada)
VALUES (3, 2, 2, 'CRIADOR', CURRENT_TIMESTAMP());

INSERT INTO membros_viagem (id, viagem_id, usuario_id, permissao, data_entrada)
VALUES (4, 2, 1, 'VISUALIZADOR', CURRENT_TIMESTAMP());


-- 6. DESTINOS DA VIAGEM (destinos_viagem)
INSERT INTO destinos_viagem (id, viagem_id, destino_catalogo_id, nome, pais, codigo_pais_iso, localizacao, foto_url, descricao, categoria, data_chegada, data_saida, ordem_visita)
VALUES (1, 1, 1, 'Paris', 'França', 'FRA', 'Centro de Paris', 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34', 'Parada principal do itinerário.', 'cultural', '2026-11-10', '2026-11-16', 1);

INSERT INTO destinos_viagem (id, viagem_id, destino_catalogo_id, nome, pais, codigo_pais_iso, localizacao, foto_url, descricao, categoria, data_chegada, data_saida, ordem_visita)
VALUES (2, 2, 2, 'Rio de Janeiro', 'Brasil', 'BRA', 'Copacabana', 'https://images.unsplash.com/photo-1483729558449-99ef09a8c325', 'Estadia em hotel frente mar.', 'praia', '2026-12-28', '2027-01-03', 1);


-- 7. ATIVIDADES DA VIAGEM (atividades_viagem)
INSERT INTO atividades_viagem (id, destino_viagem_id, catalogo_atividade_id, nome, tipo, local, foto_url, descricao, data_horario, duracao_minutos, custo_previsto, status)
VALUES (1, 1, 1, 'Subir na Torre Eiffel', 'Passeio', 'Torre Eiffel', 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f', 'Visita no fim da tarde para ver o pôr do sol.', '2026-11-12T16:00:00', 120, 150.00, 'CONFIRMADA');

INSERT INTO atividades_viagem (id, destino_viagem_id, catalogo_atividade_id, nome, tipo, local, foto_url, descricao, data_horario, duracao_minutos, custo_previsto, status)
VALUES (2, 2, 2, 'Bondinho Pão de Açúcar', 'Passeio', 'Morro da Urca', 'https://images.unsplash.com/photo-1516306580123-e6e52b1b7b5f', 'Passeio de bondinho pela manhã.', '2026-12-29T10:00:00', 180, 120.00, 'PENDENTE');


-- 8. ORÇAMENTOS (orcamentos)
INSERT INTO orcamentos (id, viagem_id, orcamento_total)
VALUES (1, 1, 15000.00);

INSERT INTO orcamentos (id, viagem_id, orcamento_total)
VALUES (2, 2, 5000.00);


-- ====================================================================
-- ATUALIZAR RESTART DAS SEQUÊNCIAS AUTO_INCREMENT DO H2
-- Impede colisão de IDs quando novos registros são salvos via API/JPA
-- ====================================================================
ALTER TABLE users ALTER COLUMN id RESTART WITH 10;
ALTER TABLE destinos_catalogo ALTER COLUMN id RESTART WITH 10;
ALTER TABLE catalogo_atividades ALTER COLUMN id RESTART WITH 100;
ALTER TABLE viagens ALTER COLUMN id RESTART WITH 10;
ALTER TABLE membros_viagem ALTER COLUMN id RESTART WITH 10;
ALTER TABLE destinos_viagem ALTER COLUMN id RESTART WITH 10;
ALTER TABLE atividades_viagem ALTER COLUMN id RESTART WITH 10;
ALTER TABLE orcamentos ALTER COLUMN id RESTART WITH 10;
