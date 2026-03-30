const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');

const app = express();
app.use(cors({ origin: '*', methods: ['GET', 'POST', 'DELETE', 'OPTIONS'], allowedHeaders: ['Content-Type'] }));
app.use(express.json());

const pool = new Pool({
    host: '10.1.1.100', 
    database: 'learndb',
    user: 'postgres',
    password: 'Nexus0401!', 
    port: 5432,
});

pool.connect((err) => {
    if (err) return console.error('❌ Erro no Postgres:', err.stack);
    console.log('-----------------------------------------\n🐘 [DB] CONECTADO COM SUCESSO!\n-----------------------------------------');
});

// Diagnóstico
app.get('/ping', (req, res) => res.send("OK"));

// Buscar Funcionários
app.get('/funcionarios', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM colaboradores ORDER BY nome ASC');
        res.json(result.rows);
    } catch (err) { res.status(500).json({ erro: "Erro ao buscar" }); }
});

// Buscar Histórico (Logs)
app.get('/historico/:id', async (req, res) => {
    try {
        const result = await pool.query(
            'SELECT * FROM historico_colaboradores WHERE colaborador_id = $1::text ORDER BY data_alteracao DESC', 
            [req.params.id]
        );
        res.json(result.rows);
    } catch (err) { res.status(500).json({ erro: "Erro ao buscar histórico" }); }
});

// Salvar Funcionário (Com RH e Logs)
app.post('/salvar', async (req, res) => {
    const { 
        id, nome, cargo, valor, status, inicio, creditos, debitos, vales, 
        data_contratacao, data_nascimento, data_admissao, status_rh 
    } = req.body;
    
    const client = await pool.connect();
    try {
        await client.query('BEGIN');
        const resAtual = await client.query('SELECT * FROM colaboradores WHERE id = $1::text', [id]);
        const dadosAntigos = resAtual.rows[0];

        if (dadosAntigos) {
            const monitorar = {
                'valor': 'SALÁRIO', 'cargo': 'CARGO', 'status': 'STATUS',
                'vales': 'VALE', 'creditos': 'BÔNUS', 'debitos': 'DESCONTO', 'status_rh': 'STATUS RH'
            };
            for (let campo in monitorar) {
                if (String(dadosAntigos[campo] || '0') !== String(req.body[campo] || '0')) {
                    await client.query(
                        'INSERT INTO historico_colaboradores (colaborador_id, campo_alterado, valor_antigo, valor_novo) VALUES ($1, $2, $3, $4)',
                        [id, monitorar[campo], String(dadosAntigos[campo] || '0'), String(req.body[campo])]
                    );
                }
            }
        }

        const query = `
            INSERT INTO colaboradores (
                id, nome, cargo, valor, status, inicio, creditos, debitos, vales, 
                data_contratacao, data_nascimento, data_admissao, status_rh
            )
            VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13)
            ON CONFLICT (id) DO UPDATE SET 
            nome=EXCLUDED.nome, cargo=EXCLUDED.cargo, valor=EXCLUDED.valor, 
            status=EXCLUDED.status, creditos=EXCLUDED.creditos, debitos=EXCLUDED.debitos, 
            vales=EXCLUDED.vales, data_contratacao=EXCLUDED.data_contratacao,
            data_nascimento=EXCLUDED.data_nascimento, data_admissao=EXCLUDED.data_admissao,
            status_rh=EXCLUDED.status_rh;
        `;
        await client.query(query, [id, nome, cargo, valor, status, inicio, creditos, debitos, vales, data_contratacao, data_nascimento, data_admissao, status_rh]);
        await client.query('COMMIT');
        res.json({ mensagem: "Sucesso!" });
    } catch (err) {
        await client.query('ROLLBACK');
        console.error(err);
        res.status(500).json({ erro: "Erro ao salvar" });
    } finally { client.release(); }
});

// Exportar CSV
app.get('/exportar/csv', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM colaboradores');
        let csv = 'Nome;Cargo;Salario Base;Status RH\n';
        result.rows.forEach(f => { csv += `${f.nome};${f.cargo};${f.valor};${f.status_rh}\n`; });
        res.header('Content-Type', 'text/csv');
        res.attachment('relatorio_bmt.csv');
        res.send(csv);
    } catch (err) { res.status(500).json({ erro: "Erro ao exportar" }); }
});

// Deletar (Agora sem tentar apagar a tabela de ponto)
app.delete('/deletar/:id', async (req, res) => {
    try {
        // Remove apenas o histórico e o colaborador
        await pool.query('DELETE FROM historico_colaboradores WHERE colaborador_id = $1::text', [req.params.id]);
        await pool.query('DELETE FROM colaboradores WHERE id = $1::text', [req.params.id]);
        res.json({ mensagem: "Excluído!" });
    } catch (err) { 
        console.error(err);
        res.status(500).json({ erro: "Erro ao excluir" }); 
    }
});

app.listen(8000, '127.0.0.1', () => { console.log('🚀 BMT API: ONLINE EM http://127.0.0.1:8000'); });