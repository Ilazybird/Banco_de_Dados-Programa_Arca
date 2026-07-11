SELECT 
    EXTRACT(YEAR FROM r.data_requerimento) AS ano,
    EXTRACT(MONTH FROM r.data_requerimento) AS mes,
    COUNT(CASE WHEN a.tipo = 'C' THEN 1 END) AS adocoes_caes,
    COUNT(CASE WHEN a.tipo = 'G' THEN 1 END) AS adocoes_gatos,
    COUNT(*) AS total_do_mes
FROM requerimento r
JOIN animais a ON r.id_animais = a.id
WHERE r.codigo_servico = 3
GROUP BY ano, mes
ORDER BY ano DESC, mes DESC;

SELECT 
    s.tipo AS servico_solicitado,
    COUNT(*) AS total_de_pedidos,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM requerimento WHERE codigo_servico IN (1, 2))), 2) || '%' AS percentual_da_demanda
FROM requerimento r
JOIN servicos s ON r.codigo_servico = s.codigo
WHERE r.codigo_servico IN (1, 2)
GROUP BY s.tipo;

SELECT 
    ROUND(AVG(total_mes), 2) AS media_mensal_geral_de_adocoes
FROM (
    SELECT 
        EXTRACT(YEAR FROM data_requerimento) AS ano,
        EXTRACT(MONTH FROM data_requerimento) AS mes,
        COUNT(*) AS total_mes
    FROM requerimento
    WHERE codigo_servico = 3
    GROUP BY ano, mes
) AS subquery_adocoes;

SELECT 
    ano,
    ROUND(AVG(total_mensal), 2) AS media_mensal_de_adocoes
FROM (
    SELECT 
        EXTRACT(YEAR FROM data_requerimento) AS ano,
        EXTRACT(MONTH FROM data_requerimento) AS mes,
        COUNT(*) AS total_mensal
    FROM requerimento
    WHERE codigo_servico = 3
    GROUP BY 
        EXTRACT(YEAR FROM data_requerimento), 
        EXTRACT(MONTH FROM data_requerimento)
) AS contagem_mensal
GROUP BY ano
ORDER BY ano DESC;

SELECT 
    st.status,
    COUNT(r.codigo) AS quantidade,
    ROUND((COUNT(r.codigo) * 100.0 / (SELECT COUNT(*) FROM requerimento)), 2) || '%' AS percentual
FROM requerimento r
JOIN status st ON r.id_status = st.id
GROUP BY st.status
ORDER BY quantidade DESC;