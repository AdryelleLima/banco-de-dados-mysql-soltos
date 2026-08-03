create database db_jp;
create database dp_jp_vendas;

create table tb_categoria(
	id int primary key auto_increment,
	nome varchar (45) );

create table tb_produtos(
	id int primary key auto_increment,
	descricao varchar(45),
	preco decimal(8,8),
	tb_categoria_id int,
	foreign key(tb_categoria_id)references tb_categoria(id) );

create table tb_produtos_pedidos(
	id int primary key auto_increment,
	precoItem decimal(8.2),
	quatidade int,
	tb_pedidos_id int,
	foreign key(tb_pedidos_id)references tb_pedidos(id) );

create table tb_pedidos(
	id int primary key auto_increment,
	data date );

create table tb_carrinho(
	produtos_id int,
	pedidos_id int,
	precoItem decimal(8,2),
	quantidade int,
	foreign key(produtos_id) references tb_produtos(id) );

CREATE TABLE tb_clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    email VARCHAR(45),
    enderenco VARCHAR(85),
    pedidos_id INT,
    FOREIGN KEY (pedidos_id)
        REFERENCES tb_pedidos (id)
);

CREATE TABLE tb_cupom (
    id INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(85),
    preco DECIMAL(8 , 2 ),
    quantidade INT,
    subtotal DECIMAL(8 , 2 )
);

DELIMITER $$
CREATE PROCEDURE listarLivros (IN livro_id INT)
BEGIN
	IF livro_id > 0 THEN
		SELECT * FROM tb_livros WHERE id = livro_id;
	ELSE
		SELECT * FROM tb_livro;
	END IF;
END $$
DELIMITER ;

CALL listarLivros();




