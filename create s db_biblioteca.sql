create database db_biblioteca_jp;

create table tb_livro(
id int primary key auto_increment,
titulo varchar(80),
autor varchar(50),
publicacao int,
disponivel boolean
); 

create table tb_usuario(
id int primary key auto_increment,
nome varchar(45)
);
create table tb_funcionario(
id int primary key auto_increment,
nome_fun varchar(45)
);
CREATE TABLE tb_emprestimos (  
id_emprestimo INT PRIMARY KEY AUTO_INCREMENT, 
id_livro INT NOT NULL,
id_usuario INT NOT NULL,
id_funcionario INT,
data_emprestimo DATE NOT NULL,
data_prevista DATE,
data_devolucao DATE, /*Pode ser NULL se o livro ainda não foi devolvido*/
FOREIGN KEY (id_livro) 
REFERENCES tb_livro(id), 
FOREIGN KEY (id_usuario) 
REFERENCES tb_usuario(id), 
FOREIGN KEY (id_funcionario)
REFERENCES tb_funcionario(id)
 );
