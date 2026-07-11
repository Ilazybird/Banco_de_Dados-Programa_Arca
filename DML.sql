INSERT INTO status (status) VALUES ('Aberto'), ('Em Análise'), ('Aprovado'), ('Rejeitado'), ('Concluído');

INSERT INTO tipo_entidade (entidade) VALUES ('Bombeiros'), ('Polícia'), ('Ambulância');

INSERT INTO tipo_eventos (tipo) VALUES ('Feira de Adoção'), ('Campanha de Vacinação'), ('Castração Comunitária');

INSERT INTO telefone (DDD, numero)
SELECT 
    ((ARRAY['11','19','21','31','41','48','51','61'])[floor(random()*8)+1]), 
    '9' || (10000000 + (random() * 89999999))::int::text 
FROM generate_series(1, 12000);

BEGIN;

CREATE TEMP TABLE temp_bairros_serra (
    id SERIAL,
    bairro VARCHAR(100),
    rua VARCHAR(100),
    prefixo_cep VARCHAR(5)
);

INSERT INTO temp_bairros_serra (bairro, rua, prefixo_cep) VALUES
('Laranjeiras', 'Avenida Central', '29165'),
('Laranjeiras', 'Avenida Segunda Avenida', '29165'),
('Laranjeiras', 'Rua Euclides da Cunha', '29165'),
('Jacaraípe', 'Avenida Abido Saad', '29172'),
('Jacaraípe', 'Rua Todos os Santos', '29173'),
('Jacaraípe', 'Avenida Minas Gerais', '29172'),
('Novo Horizonte', 'Avenida Brasil', '29161'),
('Novo Horizonte', 'Rua Equador', '29162'),
('Feu Rosa', 'Avenida Talma Rodrigues Ribeiro', '29172'),
('Feu Rosa', 'Rua das Flores', '29172'),
('Feu Rosa', 'Rua Flor de Cactus', '29172'),
('Barcelona', 'Avenida Região Sudeste', '29166'),
('Barcelona', 'Rua Blumenau', '29166'),
('Porto Canoa', 'Avenida Brasília', '29168'),
('Porto Canoa', 'Rua Barão de Loreto', '29168'),
('Serra Sede', 'Avenida Getúlio Vargas', '29176'),
('Serra Sede', 'Rua Maestro Mauro', '29176'),
('Serra Sede', 'Avenida Cassiano Castelo', '29176'),
('Colina de Laranjeiras', 'Avenida Braúna', '29167'),
('Colina de Laranjeiras', 'Rua Monte Hermon', '29167'),
('Manguinhos', 'Avenida Atalaia', '29173'),
('Manguinhos', 'Rua Elza Almeida', '29173'),
('Valparaíso', 'Avenida Maringá', '29165'),
('Valparaíso', 'Rua Dos Rouxinois', '29165'),
('Carapina Grande', 'Avenida Almirante Tamandaré', '29160'),
('Bairro de Fátima', 'Avenida José Rato', '29160'),
('Jardim Limoeiro', 'Avenida Lourival Nunes', '29164'),
('Jardim Limoeiro', 'Rua Guimarães Júnior', '29164'),
('Morada de Laranjeiras', 'Avenida Copacabana', '29166'),
('Morada de Laranjeiras', 'Avenida Paulo Pereira Gomes', '29166'),
('Vila Nova de Colares', 'Avenida Principal', '29172'),
('Vila Nova de Colares', 'Rua Alfredo Galba', '29172'),
('Planalto Serrano', 'Avenida Principal', '29178'),
('Planalto Serrano', 'Rua Carioca', '29178'),
('Nova Almeida', 'Avenida Doutor Milton David', '29182'),
('Nova Almeida', 'Rua Capitão Balthazar', '29182');

INSERT INTO endereco (cep, rua, bairro, numero)
SELECT 
    sorteio.prefixo_cep || (100 + floor(random() * 899))::text AS cep,
    sorteio.rua,
    sorteio.bairro,
    (random() * 1500)::int + 1 AS numero
FROM generate_series(1, 10000) AS s(i)
CROSS JOIN LATERAL (
    SELECT prefixo_cep, rua, bairro 
    FROM temp_bairros_serra 
    WHERE id = (i % 36) + 1 
) AS sorteio;

DROP TABLE temp_bairros_serra;

COMMIT;


BEGIN;

INSERT INTO tutor (email, senha, cpf, nome, url_identidade, id_endereco)
SELECT 
    'tutor' || i || '@gmail.com',
    'senha' || (100+i),
    (10000000000::bigint + i)::text,
    (ARRAY['Carlos', 'Ana', 'Bruno', 'Camila', 'Diego', 'Elena', 'Fábio', 'Gabriela', 'Gustavo', 'Isabela', 'João', 'Juliana', 'Lucas', 'Larissa', 'Marcelo', 'Mariana', 'Pedro', 'Patricia', 'Rodrigo', 'Rafaela', 'Ricardo', 'Sofia', 'Thiago', 'Vanessa', 'Marcos', 'Fernanda', 'André', 'Beatriz', 'Luiz', 'Letícia'])[floor(random() * 30) + 1] || ' ' ||
    (ARRAY['Silva', 'Santos', 'Oliveira', 'Souza', 'Rodrigues', 'Ferreira', 'Alves', 'Pereira', 'Lima', 'Gomes', 'Costa', 'Ribeiro', 'Martins', 'Carvalho', 'Almeida', 'Lopes', 'Soares', 'Fernandes', 'Vieira', 'Barbosa', 'Rocha', 'Dias', 'Nascimento', 'Andrade', 'Moreira', 'Nunes', 'Marques', 'Machado', 'Mendes', 'Freitas'])[floor(random() * 30) + 1],
    'http://documentos.sistema/id/' || i || '.pdf',
    (i % 10000) + 1 
FROM generate_series(1, 5000) s(i);

INSERT INTO animais (nome, sexo, idade, tipo, alergias, id_tutor)
SELECT 
    (ARRAY['Zeus', 'Mel', 'Thor', 'Luna', 'Bob', 'Nina', 'Fred', 'Amora', 'Max', 'Pipoca', 'Billy', 'Maia', 'Marley', 'Cacau', 'Bela', 'Luke', 'Frida', 'Toby', 'Pretinha', 'Chico', 'Apolo', 'Mia', 'Simba', 'Jade', 'Cookie', 'Pandora', 'Oliver', 'Nala', 'Bruce', 'Tom'])[floor(random() * 30) + 1],
    (ARRAY['M', 'F'])[floor(random()*2)+1],
    (random() * 15)::int,
    (ARRAY['C', 'G'])[floor(random()*2)+1], 
    (ARRAY[NULL, 'Alergia a ração comum', 'Alergia a dipirona'])[floor(random()*3)+1],
    (i % 5000) + 1 
FROM generate_series(1, 8000) s(i);

INSERT INTO empresas (cnpj, nome, descricao_atv_economica, id_endereco)
SELECT (10000000000000::bigint + i)::text, 'Empresa Parceira ' || i, 'Atividade Comercial e Apoio do Setor ' || i, (i % 10000) + 1
FROM generate_series(1, 500) s(i);

INSERT INTO clinicas (nome, veterinario_responsavel, id_endereco)
SELECT 'Clínica Vet ' || i, 'CRMV-' || ((1000+i)::text), ((i + 500) % 10000) + 1
FROM generate_series(1, 100) s(i);

COMMIT;

BEGIN;

INSERT INTO servicos (tipo) VALUES 
('Castração Canina'),          
('Castração Felina'),          
('Adoção de Animais'),         
('Denúncia de Maus-Tratos'),   
('Vacinação Antirrábica'),     
('Atendimento de Urgência');  

COMMIT;

BEGIN;

INSERT INTO telefone_tutor (id_tutor, id_telefone)
SELECT i, i FROM generate_series(1, 5000) s(i);

INSERT INTO telefone_clinica (id_clinica, id_telefone)
SELECT i, i + 5000 FROM generate_series(1, 100) s(i);

COMMIT;

BEGIN;

INSERT INTO requerimento (caso_pai, id_reabertura, id_status, id_tutor, id_animais, id_empresas, codigo_servico, id_clinicas, data_requerimento)
SELECT 
    NULL,
    NULL,
    (random() * 4)::int + 1,       
    (i % 5000) + 1,                
    (i % 8000) + 1,                
    (ARRAY[NULL, (i % 500) + 1])[floor(random()*2)+1], 
    (i % 6) + 1,   
    (i % 100) + 1,
    CURRENT_DATE - (random() * 2200)::int AS data_requerimento
FROM generate_series(1, 20000) s(i);

INSERT INTO formulario (codigo_requerimento)
SELECT i FROM generate_series(1, 20000) s(i);

INSERT INTO denuncia (id_formulario, descricao, id_endereco)
SELECT i, 'Denúncia anônima referente a maus tratos cadastrada no lote ' || i, (i % 10000) + 1
FROM generate_series(1, 5000) s(i);

INSERT INTO denuncia_tipo_entidade (id_formulario, id_tipo_entidade)
SELECT i, (i % 3) + 1 FROM generate_series(1, 5000) s(i);

INSERT INTO agendamento (id_formulario, data, hora)
SELECT 
    i, 
    CURRENT_DATE + ((random() * 30)::int), 
    (ARRAY['09:00:00'::time, '10:30:00'::time, '14:00:00'::time, '16:00:00'::time])[floor(random()*4)+1]
FROM generate_series(5001, 17000) s(i);

INSERT INTO satisfacao (id_formulario, sugestao, nota1, nota2)
SELECT 
    i, 
    'Sem sugestões, ótimo atendimento número ' || i, 
    (random() * 5)::int + 5, 
    (random() * 5)::int + 5
FROM generate_series(17001, 20000) s(i);

COMMIT;