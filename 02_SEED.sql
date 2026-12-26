-- rode logo após rodar 01_SCHEMA.sql em um banco vazio
USE biblioteca;
START TRANSACTION;
-- sembrando categorías
INSERT INTO categorias (nome, descricao) VALUES ('Ficção científica', NULL),
('Classicos', 'Livros considerados atemporais'),
('Romance', NULL);
-- sembrando autores
INSERT INTO autores (nome, nacionalidade, data_nascimento, biografia) VALUES
 ('Machado de Assis', NULL, NULL, NULL),
 ('Miguel de Cervantes', 'Espanhol', NULL, NULL),
 ('Leon Trotsky', 'Multiplas', '1940-08-21', NULL),
('Gabriel Garcia Márquez', 'Colombiano', '1927-03-06', 'Gabriel José García Márquez[1] (Aracataca, 6 de março de 1927 — Cidade do México, 17 de abril de 2014)[2] foi um escritor, jornalista, editor, ativista e político colombiano. Considerado um dos autores mais importantes do século XX, foi um dos escritores mais admirados e traduzidos no mundo, com mais de 40 milhões de livros vendidos em 36 idiomas.[3]

Foi laureado com o Prémio Internacional Neustadt de Literatura em 1972, e o Nobel de Literatura de 1982 pelo conjunto de sua obra que, entre outros livros, inclui o aclamado Cem Anos de Solidão. Foi o maior representante do que ficou conhecido como realismo mágico na literatura latino-americana. Viajou muito pela Europa e viveu até à morte no México. Era pai do cineasta Rodrigo García.

García Márquez foi um "esquerdista convicto" ao longo de toda a sua vida, aderindo a crenças socialistas.[4]

Primeiros dias
Gabriel García Márquez, também conhecido por Gabo, nasceu em 6 de março de 1927, na cidade de Aracataca, Colômbia, filho de Gabriel Eligio García e de Luisa Santiaga Márquez,[5][6] que tiveram ao todo onze filhos. Logo depois que García Márquez nasceu, seu pai se tornou um farmacêutico. Em janeiro de 1929, seus pais se mudaram para Barranquilla,[7][8] enquanto García Marquez permaneceu em Aracataca. Foi criado por seus avós maternos, Doña Tranquilina Iguarán e o coronel Nicolás Ricardo Márquez Mejía.[7][9] Quando ele tinha oito anos, seu avô morreu, e ele se mudou para a casa de seus pais em Barranquilla, onde seu pai era proprietário de uma farmácia.

Seu avô materno Nicolás Márquez, que era um veterano da Guerra dos Mil Dias, cujas histórias encantavam o menino, e sua avó materna Tranquilina Iguarán, exerceram forte influência nas histórias do autor. Um exemplo são os personagens de Cem Anos de Solidão.

Gabriel estudou em Barranquilla e no Liceu Nacional de Zipaquirá. Passou a juventude ouvindo contos das Mil e Uma Noites; sua adolescência foi marcada por livros, em especial A Metamorfose, de Franz Kafka. Ao ler a primeira frase do livro, "Quando certa manhã Gregor Samsa acordou de sonhos intranquilos, encontrou-se em sua cama metamorfoseado num inseto monstruoso", pensou "então eu posso fazer isso com as personagens? Criar situações impossíveis?". Em 1947 muda-se para Bogotá para estudar direito e ciências políticas na Universidade Nacional da Colômbia, mas abandonou os estudos antes da graduação. Em 1948 vai para Cartagena das Índias, Colômbia, e começa seu trabalho como jornalista.

Jornalismo
Seu trabalho como jornalista foi para o Jornal El Universal. Em 1949, foi para Barranquilla e trabalhou como repórter para o jornal El Heraldo. Nesse mesmo período participou num grupo de escritores para estimular a literatura. Em 1954, passou a trabalhar no El Espectador como repórter e crítico.

Em 1958, trabalhou como correspondente internacional na Europa, retornou a Barranquilla e casou-se com Mercedes Barcha, com quem teve dois filhos: Rodrigo e Gonzalo. Em 1961, foi para Nova Iorque trabalhar como correspondente internacional, mudando-se depois para o México.'),
('Stephen King', NULL, NULL, NULL),
 ('Owen King', NULL, NULL, NULL);

-- sembrando libros

INSERT INTO livros(titulo, isbn, ano, numero_paginas, preco_reposicao, quantidade_estoque, status) VALUES
('Dom Casmurro', '9788594318602',NULL, NULL,NULL, 3, DEFAULT),
('Helena', '9788582850282', 1876, 280,NULL, 1, DEFAULT),
('Dom Quixote', '9788594318671', 1605, 304, 20.99, 20, 'manutencao'),
('A revoada', '9788501011817', 1955, 144, 34.99, 0, 'descontinuado'),
('Belas Adormecidas', '9788556510518', NULL, NULL,NULL, 3, DEFAULT);
-- sembrando tabla autores_livros
INSERT INTO autores_livros(autor_id, livro_id) VALUES 
(5,5),
(6,5),
(1,1),
(1,2),
(2,3),
(4,4);
-- sembrando tabla categorias_livros
INSERT INTO categorias_livros(categoria_id, livro_id) VALUES
(2,1),
(2,2),
(2,3),
(2,4),
(3,1),
(3,2),  
(3,3);
-- sembrando miembros

INSERT INTO membros(documento, nome, email, telefone) VALUES
  ('123456', 'Frida Kahlo', 'frida@hotmail.com', null),
  ('654321','Benito Antonio', 'badbunny@dtmf.com', '12125550123'),
  ('001234', 'João', 'email@email.com', NULL);
-- sembrando préstamos
INSERT INTO emprestimos(livro_id, membro_id, data_prevista_devolucao, data_hora, data_devolucao, multa) VALUES 
(1,1, '2027-01-12', DEFAULT, NULL, DEFAULT),
(1,2,'2027-01-10', '2026-10-31 12:27:54', '2027-01-20', 10.00),
(2,2, '2027-12-27', DEFAULT, NULL, DEFAULT);
-- sembrando reservas

INSERT INTO reservas(livro_id, membro_id, data_hora_reserva,situacao) VALUES
  (3,1, DEFAULT, DEFAULT),
  (4,2, '2026-12-26 14:34:00', 'cancelada'),
  (4,1, DEFAULT, 'atendida');
COMMIT;