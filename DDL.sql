create table endereco (
	id serial,
	cep varchar(8),
	rua varchar(100),
	bairro varchar(100),
	numero int,
	constraint pk_endereco primary key (id)
);

create table telefone (
	id serial,
	DDD varchar(3),
	numero varchar(9),
	constraint pk_telefone primary key (id)
);

create table tutor (
	id serial,
	email varchar(100),
	senha varchar(16),
	cpf varchar(11),
	nome varchar(100),
	url_identidade text,
	id_endereco int,
	constraint pk_tutor primary key (id)
);

create table animais (
	id serial,
	nome varchar(50),
	sexo char(1),
	idade int,
	tipo char(1),
	alergias text,
	id_tutor int,
	constraint pk_animais primary key (id)
);

create table telefone_tutor (
	id_tutor int,
	id_telefone int,
	constraint pk_telefone_tutor primary key (id_tutor, id_telefone)
);

create table empresas (
	id serial,
	cnpj varchar(14),
	nome varchar(100),
	descricao_atv_economica text,
	id_endereco int,
	constraint pk_empresas primary key (id)
);

create table telefone_empresas (
	id_empresas int,
	id_telefone int,
	constraint pk_telefone_empresas primary key (id_empresas, id_telefone)
);

create table tipo_eventos (
	id serial,
	tipo text,
	constraint pk_tipo_eventos primary key (id)
);

create table eventos (
	id serial,
	nome text,
	data_inicio date,
	data_termino date,
	id_endereco int,
	id_tipo_evento int,
	constraint pk_eventos primary key (id)
);

create table eventos_empresas (
	id_empresas int,
	id_eventos int,
	constraint pk_eventos_empresas primary key (id_empresas, id_eventos)
);

create table cronograma (
	id serial,
	nome_atividade varchar(100),
	descricao text,
	id_eventos int,
	constraint pk_cronograma primary key (id)
);

create table status (
	id serial,
	status text,
	constraint pk_status primary key (id)
);

create table servicos (
	codigo serial,
	tipo text, 
	constraint pk_servicos primary key (codigo)
);

create table clinicas (
	id serial,
	nome varchar(100),
	veterinario_responsavel varchar(20), 
	id_endereco int,
	constraint pk_clinicas primary key (id)
);

create table telefone_clinica (
	id_telefone int,
	id_clinica int,
	constraint pk_telefone_clinica primary key (id_clinica, id_telefone)
);

create table requerimento (
	codigo serial,
	caso_pai int,
	id_reabertura int,
	id_status int,
	id_tutor int,
	id_animais int,
	id_empresas int,
	codigo_servico int,
	id_clinicas int, 
	data_requerimento date, 
	constraint pk_requerimento primary key (codigo)
);

create table formulario (
	id serial,
	codigo_requerimento int,
	constraint pk_formulario primary key (id)
);

create table denuncia (
	id_formulario int,
	descricao text,
	id_endereco int,
	constraint pk_denuncia primary key (id_formulario)
);

create table tipo_entidade (
	id serial,
	entidade text,
	constraint pk_tipo_entidade primary key (id)
);

create table denuncia_tipo_entidade (
	id_formulario int,
	id_tipo_entidade int,
	constraint pk_denuncia_tipo_entidade primary key (id_formulario, id_tipo_entidade)
);

create table agendamento (
	id_formulario int,
	data date,
	hora time,
	constraint pk_agendamento primary key (id_formulario)
);

create table satisfacao (
	id_formulario int,
	sugestao text,
	nota1 int,
	nota2 int,
	constraint pk_satisfacao primary key (id_formulario)
);

alter table animais add constraint fk_animais_tutor foreign key (id_tutor) references tutor(id);
alter table tutor add constraint fk_tutor_endereco foreign key (id_endereco) references endereco(id);
alter table telefone_tutor add constraint fk_tutor_telefone_tutor foreign key (id_tutor) references tutor(id);
alter table telefone_tutor add constraint fk_telefone_telefone_tutor foreign key (id_telefone) references telefone(id);

alter table empresas add constraint fk_empresas_endereco foreign key (id_endereco) references endereco(id);
alter table telefone_empresas add constraint fk_empresa_telefone_empresas foreign key (id_empresas) references empresas(id);
alter table telefone_empresas add constraint fk_telefone_telefone_empresas foreign key (id_telefone) references telefone(id);
alter table eventos_empresas add constraint fk_empresas_eventos_empresas foreign key (id_empresas) references empresas(id);
alter table eventos_empresas add constraint fk_eventos_eventos_empresas foreign key (id_eventos) references eventos(id);
alter table eventos add constraint fk_endereco_eventos foreign key (id_endereco) references endereco(id);
alter table eventos add constraint fk_tipo_evento_eventos foreign key (id_tipo_evento) references tipo_eventos(id);
alter table cronograma add constraint fk_eventos_cronograma foreign key (id_eventos) references eventos(id);

alter table clinicas add constraint fk_endereco_clinica foreign key (id_endereco) references endereco(id);
alter table telefone_clinica add constraint fk_clinica_telefone_clinica foreign key (id_clinica) references clinicas(id);
alter table telefone_clinica add constraint fk_telefone_telefone_clinica foreign key (id_telefone) references telefone(id);

alter table requerimento add constraint fk_requerimento_tutor foreign key (id_tutor) references tutor(id);
alter table requerimento add constraint fk_requerimento_animal foreign key (id_animais) references animais(id);
alter table requerimento add constraint fk_requerimento_empresas foreign key (id_empresas) references empresas(id);
alter table requerimento add constraint fk_status_requerimento foreign key (id_status) references status(id);
alter table requerimento add constraint fk_servicos_requerimento foreign key (codigo_servico) references servicos(codigo);
alter table requerimento add constraint fk_requerimento_clinica foreign key (id_clinicas) references clinicas(id);

alter table formulario add constraint fk_formulario_requerimento foreign key (codigo_requerimento) references requerimento(codigo);
alter table denuncia add constraint fk_denuncia_formulario foreign key (id_formulario) references formulario(id);
alter table denuncia add constraint fk_denuncia_endereco foreign key (id_endereco) references endereco(id);
alter table denuncia_tipo_entidade add constraint fk_denuncia_tipo_entidade_form foreign key (id_formulario) references formulario(id);
alter table denuncia_tipo_entidade add constraint fk_denuncia_tipo_entidade_tipo foreign key (id_tipo_entidade) references tipo_entidade(id);
alter table agendamento add constraint fk_agendamento_formulario foreign key (id_formulario) references formulario(id);
alter table satisfacao add constraint fk_satisfacao_formulario foreign key (id_formulario) references formulario(id);