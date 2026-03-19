drop database if exists absolute_cinema_db;
create database absolute_cinema_db;
use absolute_cinema_db;

create table pelicula (
    id_pelicula int auto_increment primary key,
    titulo varchar(200) not null,
    sinopsis text,
    duracion int,
    ano int,
    pais varchar(100),
    director varchar(150),
    genero varchar(100),
    clasificacion_edad varchar(20),
    poster varchar(300)
);

create table sala (
    id_sala int auto_increment primary key,
    n_sala int not null,
    n_butacas int not null,
    tipo varchar(50)
);

create table promocion (
    id_promocion int auto_increment primary key,
    nombre varchar(100) not null,
    descripcon text,
    codigo varchar(50),
    valor_descuento decimal(5,2),
    fecha_inicio date,
    fecha_fin date,
    activa boolean
);

create table bar (
    id_bar int auto_increment primary key,
    producto varchar(100) not null,
    tamano varchar(50),
    cantidad int,
    precio_unitario decimal(7,2)
);

create table usuario (
    id_usuario int auto_increment primary key,
    nombre varchar(100) not null,
    apellidos varchar(150),
    email varchar(150) unique,
    password varchar(200),
    fecha_registro date
);

create table bono (
    id_bono int auto_increment primary key,
    nombre varchar(100),
    precio decimal(7,2),
    descripcion text,
    duracion int,
    tipo varchar(50),
    entradas_incluidas int
);

create table sesion (
    id_sesion int auto_increment primary key,
    fecha date,
    hora time,
    version varchar(50),
    id_sala int,
    id_pelicula int,
    foreign key (id_sala) references sala(id_sala),
    foreign key (id_pelicula) references pelicula(id_pelicula)
);

create table butaca (
    id_butaca int auto_increment primary key,
    fila varchar(10),
    numero int,
    tipo varchar(50),
    id_sala int,
    foreign key (id_sala) references sala(id_sala)
);

create table entrada (
    id_entrada int auto_increment primary key,
    fecha date,
    tipo_entrada varchar(50),
    precio_final decimal(7,2),
    localizador varchar(100),
    id_usuario int,
    id_sesion int,
    id_butaca int,
    id_sala int,
    foreign key (id_usuario) references usuario(id_usuario),
    foreign key (id_sesion) references sesion(id_sesion),
    foreign key (id_butaca) references butaca(id_butaca),
    foreign key (id_sala) references sala(id_sala)
);

create table mensaje_contacto (
    id_mensaje_contacto int auto_increment primary key,
    email varchar(150),
    asunto varchar(150),
    mensaje text,
    fecha date,
    estado varchar(50),
    id_usuario int,
    foreign key (id_usuario) references usuario(id_usuario)
);

create table bono_usuario (
    id_bono_usuario int auto_increment primary key,
    entradas_restantes int,
    fecha_compra date,
    fecha_caducidad date,
    activo boolean,
    id_usuario int,
    id_bono int,
    foreign key (id_usuario) references usuario(id_usuario),
    foreign key (id_bono) references bono(id_bono)
);

create table bar_entrada (
    id_bar int,
    id_entrada int,
    cantidad int,
    precio_total decimal(7,2),
    primary key (id_bar, id_entrada),
    foreign key (id_bar) references bar(id_bar),
    foreign key (id_entrada) references entrada(id_entrada)
);
