# Lista de Exercícios — Normalização de Bancos de Dados e SQL
 
### Orientações
 
- Utilize o SQL Editor do Supabase para os exercícios práticos.
- Apresente as justificativas dos exercícios conceituais.
- Nos exercícios de normalização, apresente o modelo lógico antes e depois da normalização.
- Utilize `CREATE TABLE`, `INSERT INTO`, `SELECT`, `UPDATE`, `DELETE` e `ALTER TABLE`, quando necessário.
- Não utilize funções de agregação (`COUNT`, `SUM`, `AVG`, `MAX`, `MIN`).
- Não é necessário utilizar `JOIN`.
- Execute cada cenário em tabelas próprias, para evitar conflitos entre os exercícios.
---
 
# Parte 1 — Identificação de problemas de normalização
 
## Exercício 1 — Identificando redundâncias
 
Uma instituição de ensino utiliza a seguinte tabela para armazenar informações sobre alunos e cursos:
 
**ALUNO_CURSO**
 
| id_aluno | nome_aluno | id_curso | nome_curso | coordenador |
|---|---|---|---|---|
| 1 | Ana | 10 | Sistemas de Informação | Carlos |
| 2 | Bruno | 10 | Sistemas de Informação | Carlos |
| 3 | Maria | 20 | Ciência da Computação | Fernanda |
| 4 | Pedro | 10 | Sistemas de Informação | Carlos |
| 5 | Julia | 20 | Ciência da Computação | Fernanda |
 
Considere que cada aluno está matriculado em apenas um curso e que cada curso possui um coordenador.
 
**Atividades:**
 
a) Identifique quais informações estão sendo armazenadas repetidamente.
    
    R: As informações armazenadas repetidamente são os campos de 'nome_curso' e 'coordenador'.
 
b) Explique por que essa repetição pode causar problemas.
    
    R: A repetição dessas informações pode causar anomalias ao realizar alterações, exclusões e inserções na tabela.
 
c) O que aconteceria se o coordenador do curso de Sistemas de Informação fosse alterado?
   
    R: Depende, caso o coordenador tenha sido alterado em uma linha especifica da tabela, somente aquela tabela teria o novo coordenador, 
    de modo que todas as outras linhas que possuam o mesmo curso ficariam desatualizadas na coluna de coordenador. Já se o coordenador fosse alterado em todas as linhas da tabela ela tecnicamente ficaria correta, porém ainda teria uma estrutura inadequada, permitindo que inserções futuras tenham valores diferentes dos valores armazenados anteriormente. 
 
d) O que aconteceria se o único aluno de determinado curso fosse excluído?
    
    R: As informações de curso e coordenador seriam perdidas e deixaria de existir no banco.
 
e) Seria possível cadastrar um curso sem alunos nessa estrutura? Justifique.
    
    R: Não, todo curso está relacionado ao cadastro de um aluno, de modo que o cadastro de um novo curso se dá somente pela inserção de um novo aluno integrante à esse curso.
 
f) Identifique quais entidades poderiam ser representadas separadamente.
   
    R: entidade 'aluno' e entidade 'curso'.
 
---
 
## Exercício 2 — Anomalias de manipulação de dados
 
Considere a relação:
 
```text
FUNCIONARIO_DEPARTAMENTO(
    id_funcionario PK,
    nome_funcionario,
    salario,
    id_departamento,
    nome_departamento,
    gerente_departamento
)
```
 
Considere as seguintes regras de negócio:
 
- Cada funcionário pertence a um único departamento.
- Um departamento pode possuir vários funcionários.
- Cada departamento possui um nome e um gerente.
- O identificador do departamento determina seu nome e seu gerente.
**Atividades:**
 
a) Apresente um exemplo de anomalia de inserção.
 
    R: Não é possível cadastrar um departamento que não tenha funcionários.
 
b) Apresente um exemplo de anomalia de atualização.
 
    R: Caso seja alterado o nome do gerente de algum departamento, diversas linhas deverão ser alteradas 
 
c) Apresente um exemplo de anomalia de exclusão.
 
    R: Caso eu tenha um departamento que possue um único funcionário, e porventura eu exclua esse funcionário da tabela, o departamento deixará de existir no banco.
 
d) Identifique as informações que pertencem à entidade `FUNCIONARIO`.
 
    R: 'id_funcionario', 'nome_funcionario', 'salario', 'id_departamento' 
 
e) Identifique as informações que pertencem à entidade `DEPARTAMENTO`.
 
    R: 'id_departamento', 'nome_departamento' e 'gerente_departamento'
 
f) Proponha uma estrutura que reduza os problemas identificados.
 
    R:  
    FUNCIONARIO(id_funcionario PK, nome_funcionario, salario, id_departamento FK)
    DEPARTAMENTO(id_departamento PK, nome_departamento, gerente_departamento)
---
 
# Parte 2 — Dependências funcionais
 
## Exercício 3 — Identificando dependências funcionais
 
Considere a relação:
 
```text
PRODUTO(
    id_produto PK,
    nome_produto,
    preco,
    id_categoria,
    nome_categoria
)
```
 
**Regras de negócio:**
 
- Cada produto possui um identificador único.
- Cada produto pertence a uma única categoria.
- Cada categoria possui um identificador e um nome.
- Uma categoria pode possuir vários produtos.
**Atividades:**
 
a) Identifique a chave primária da relação.
 
    R: 'id_produto'
 
b) Escreva as dependências funcionais existentes.
 
    R:
    - id_produto → nome_produto
    - id_produto → preco
    - id_produto → id_categoria
    - id_categoria → nome_categoria
    - id_produto → nome_categoria
 
Utilize a notação:
 
```text
X → Y
```
 
c) O identificador do produto determina o nome da categoria? Explique.
 
    R: Sim. pois id_produto → id_categoria → nome_categoria, 
    por transitividade: id_produto → nome_categoria
 
d) O identificador da categoria determina o nome do produto? Justifique.
 
    R: Não, o nome do produto só é determinado pelo id do produto
 
    id_produto → id_categoria
    id_produto → nome_produto
 
e) Existe alguma dependência transitiva envolvendo a chave primária? Identifique-a.
 
    R: Sim, como dito antes, a dependência entre id_produto, id_categoria e nome_categoria
 
f) A relação apresenta problemas de normalização? Justifique.
 
    R: Sim. Problemas de normalização 3FN. Para que uma tabela esteja normalizada em 3FN todos os elementos não chave devem depender somente do elemento chave, o que não ocorre já que nome_categoria depende de id_categoria que é atributo não-chave da tabela PRODUTO
 
---
 
## Exercício 4 — Chaves candidatas e atributos primos
 
Considere a relação:
 
```text
ALUNO(
    id_aluno,
    cpf,
    nome,
    email
)
```
 
**Regras de negócio:**
 
- `id_aluno` identifica exclusivamente cada aluno.
- `cpf` também identifica exclusivamente cada aluno.
- O CPF é obrigatório.
- O nome pode se repetir.
- O e-mail não possui garantia de unicidade.
**Atividades:**
 
a) Identifique todas as chaves candidatas.
 
    R: As chaves candidatas são 'id_aluno' e 'cpf', pois cada uma identifica exclusivamente um aluno e nenhuma delas pode ser reduzida (ambas já são formadas por um único atributo).
 
b) Escolha uma chave primária.
 
    R: 'id_aluno'. É um identificador criado apenas para essa finalidade, que não muda e não depende de formatação ou de correção de digitação, ao contrário do CPF.
 
c) Identifique os atributos primos.
 
    R: 'id_aluno' e 'cpf', pois ambos participam de uma chave candidata.
 
d) Identifique os atributos não primos.
 
    R: 'nome' e 'email', pois não participam de nenhuma chave candidata.
 
e) Explique por que um atributo pode ser primo sem ser a chave primária.
 
    R: Porque ser primo depende de fazer parte de alguma chave candidata, e não de ter sido escolhido como chave primária.
    O 'cpf' é chave candidata, então é um atributo primo, mas a chave primária escolhida foi o 'id_aluno'. A escolha da chave primária é uma decisão de projeto; a classificação em primo ou não primo depende apenas das chaves candidatas.
 
f) Implemente a tabela utilizando SQL, considerando `id_aluno` como chave primária e `cpf` como identificador alternativo.
 
``` sql
CREATE TABLE aluno (
    id_aluno BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    nome varchar(30) NOT NULL,
    email varchar(40)
);
```
 
---
 
# Parte 3 — Primeira Forma Normal (1FN)
 
## Exercício 5 — Aplicando a Primeira Forma Normal
 
Uma empresa armazena os telefones de seus clientes na seguinte tabela:
 
**CLIENTE**
 
| id_cliente | nome_cliente | telefones |
|---|---|---|
| 1 | Ana | 9999-1111, 9888-2222 |
| 2 | Bruno | 9777-3333 |
| 3 | Carlos | 9666-4444, 9555-5555, 9444-6666 |
 
Considere que a empresa precisa consultar, cadastrar e excluir telefones individualmente.
 
**Atividades:**
 
a) Explique por que a estrutura não atende à 1FN para o domínio considerado.
 
    R: A coluna 'telefones' guarda mais de um valor na mesma célula ('9999-1111, 9888-2222'), ou seja, o valor não é atômico.
    Como a empresa precisa consultar, cadastrar e excluir telefones individualmente, o domínio exige que cada telefone seja um valor separado, o que essa estrutura não permite.
 
b) Identifique o atributo problemático.
 
    R: 'telefones' (atributo multivalorado).
 
c) Proponha uma estrutura normalizada.
 
    R: Separar os telefones em uma tabela própria, com uma linha para cada telefone, ligada ao cliente por uma chave estrangeira.
 
d) Identifique as chaves primárias.
 
    R: Em CLIENTE: 'id_cliente'.
    Em TELEFONE: 'id_telefone'. Como identificador alternativo, a combinação 'id_cliente' + 'numero' (UNIQUE), para impedir o mesmo número repetido para o mesmo cliente.
 
e) Identifique as chaves estrangeiras.
 
    R: 'id_cliente' em TELEFONE, referenciando CLIENTE(id_cliente).
 
f) Determine a cardinalidade entre clientes e telefones.
 
    R: 1:N (um para muitos). Um cliente pode ter vários telefones, e cada telefone pertence a um único cliente.
 
g) Apresente o modelo lógico relacional normalizado.
 
    R: Antes:
    CLIENTE(id_cliente PK, nome_cliente, telefones)
 
    Depois:
    CLIENTE(id_cliente PK, nome_cliente)
    TELEFONE(id_telefone PK, numero, id_cliente FK)
 
### Parte prática — SQL
 
h) Implemente as tabelas normalizadas utilizando `CREATE TABLE`.
 
``` sql
CREATE TABLE cliente_ex5 (
    id_cliente BIGINT PRIMARY KEY,
    nome_cliente VARCHAR(100) NOT NULL
);
 
CREATE TABLE telefone_ex5 (
    id_telefone BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    numero VARCHAR(20) NOT NULL,
    id_cliente BIGINT NOT NULL,
 
    CONSTRAINT uq_telefone_ex5 UNIQUE (id_cliente, numero),
 
    CONSTRAINT fk_telefone_ex5_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente_ex5(id_cliente)
);
```
 
i) Insira os três clientes apresentados.
 
``` sql
INSERT INTO cliente_ex5 (id_cliente, nome_cliente)
VALUES
(1, 'Ana'),
(2, 'Bruno'),
(3, 'Carlos');
```
 
j) Insira todos os telefones nas respectivas tabelas.
 
``` sql
INSERT INTO telefone_ex5 (numero, id_cliente)
VALUES
('9999-1111', 1),
('9888-2222', 1),
('9777-3333', 2),
('9666-4444', 3),
('9555-5555', 3),
('9444-6666', 3);
```
 
k) Consulte todos os clientes.
 
``` sql
SELECT * FROM cliente_ex5;
```
 
l) Consulte todos os telefones pertencentes ao cliente de identificador 1.
 
``` sql
SELECT * FROM telefone_ex5
WHERE id_cliente = 1;
```
 
m) Cadastre um novo telefone para o cliente de identificador 2.
 
``` sql
INSERT INTO telefone_ex5 (numero, id_cliente)
VALUES ('9333-7777', 2);
```
 
n) Exclua apenas um dos telefones do cliente de identificador 3, preservando os demais.
 
``` sql
DELETE FROM telefone_ex5
WHERE id_cliente = 3
  AND numero = '9555-5555';
```
 
---
 
## Exercício 6 — Grupos repetitivos
 
Uma escola desenvolveu a seguinte estrutura:
 
```text
ALUNO(
    id_aluno PK,
    nome_aluno,
    disciplina_1,
    disciplina_2,
    disciplina_3
)
```
 
**Exemplo:**
 
| id_aluno | nome_aluno | disciplina_1 | disciplina_2 | disciplina_3 |
|---|---|---|---|---|
| 1 | Ana | Banco de Dados | Algoritmos | Engenharia de Software |
| 2 | Bruno | Banco de Dados | Redes | NULL |
| 3 | Maria | Algoritmos | NULL | NULL |
 
**Atividades:**
 
a) Identifique o problema dessa estrutura.
 
    R: Grupo repetitivo: as colunas 'disciplina_1', 'disciplina_2' e 'disciplina_3' armazenam o mesmo tipo de informação repetido em colunas diferentes.
    Isso viola a 1FN, limita o aluno a três disciplinas e gera valores NULL quando ele cursa menos que isso.
 
b) Explique por que a existência das colunas `disciplina_1`, `disciplina_2` e `disciplina_3` dificulta a manutenção do banco.
 
    R: - Para saber quem cursa 'Algoritmos' é preciso consultar as três colunas, e não apenas uma.
    - Uma disciplina pode estar escrita de formas diferentes em colunas diferentes, gerando inconsistências.
    - Existem muitos valores NULL ocupando espaço sem informação.
    - Alterar o nome de uma disciplina exige atualizar várias colunas e várias linhas.
    - Cada nova disciplina possível exige mudar a estrutura da tabela.
 
c) O que aconteceria se um aluno precisasse cursar cinco disciplinas?
 
    R: Seria necessário alterar a estrutura com 'ALTER TABLE', adicionando 'disciplina_4' e 'disciplina_5', e reescrever todas as consultas que usam essas colunas.
    A cada novo limite o problema reaparece. Na estrutura normalizada, cinco disciplinas são apenas cinco linhas na tabela de matrícula, sem alterar a estrutura.
 
d) Proponha um modelo lógico que represente adequadamente alunos e disciplinas.
 
    R: Antes:
    ALUNO(id_aluno PK, nome_aluno, disciplina_1, disciplina_2, disciplina_3)
 
    Depois:
    ALUNO(id_aluno PK, nome_aluno)
    DISCIPLINA(id_disciplina PK, nome_disciplina)
    MATRICULA(id_aluno PK/FK, id_disciplina PK/FK)
 
e) Considere que uma disciplina pode possuir vários alunos e que um aluno pode cursar várias disciplinas. Identifique a cardinalidade.
 
    R: N:N (muitos para muitos). Como o modelo relacional não representa esse tipo de relacionamento diretamente, ele é desmembrado em dois relacionamentos 1:N por meio da tabela MATRICULA:
    ALUNO 1:N MATRICULA e DISCIPLINA 1:N MATRICULA.
 
f) Implemente a solução em SQL.
 
``` sql
CREATE TABLE aluno_ex6 (
    id_aluno BIGINT PRIMARY KEY,
    nome_aluno VARCHAR(100) NOT NULL
);
 
CREATE TABLE disciplina_ex6 (
    id_disciplina BIGINT PRIMARY KEY,
    nome_disciplina VARCHAR(100) NOT NULL
);
 
CREATE TABLE matricula_ex6 (
    id_aluno BIGINT NOT NULL,
    id_disciplina BIGINT NOT NULL,
 
    PRIMARY KEY (id_aluno, id_disciplina),
 
    FOREIGN KEY (id_aluno) REFERENCES aluno_ex6(id_aluno),
    FOREIGN KEY (id_disciplina) REFERENCES disciplina_ex6(id_disciplina)
);
```
 
g) Cadastre três alunos e quatro disciplinas.
 
``` sql
INSERT INTO aluno_ex6 (id_aluno, nome_aluno)
VALUES
(1, 'Ana'),
(2, 'Bruno'),
(3, 'Maria');
 
INSERT INTO disciplina_ex6 (id_disciplina, nome_disciplina)
VALUES
(1, 'Banco de Dados'),
(2, 'Algoritmos'),
(3, 'Engenharia de Software'),
(4, 'Redes');
```
 
h) Registre as matrículas dos alunos.
 
``` sql
INSERT INTO matricula_ex6 (id_aluno, id_disciplina)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 4),
(3, 2);
```
 
i) Escreva uma consulta que apresente todas as matrículas do aluno de identificador 1.
 
``` sql
SELECT * FROM matricula_ex6
WHERE id_aluno = 1;
```
 
    R: Para exibir o nome das disciplinas em vez dos identificadores, sem usar JOIN:
 
``` sql
SELECT id_disciplina, nome_disciplina
FROM disciplina_ex6
WHERE id_disciplina IN (
    SELECT id_disciplina
    FROM matricula_ex6
    WHERE id_aluno = 1
);
```
 
---
 
# Parte 4 — Segunda Forma Normal (2FN)
 
## Exercício 7 — Dependência parcial
 
Uma loja utiliza a seguinte relação:
 
```text
ITEM_PEDIDO(
    id_pedido,
    id_produto,
    nome_produto,
    quantidade
)
```
 
A chave primária é composta:
 
```text
(id_pedido, id_produto)
```
 
Considere as regras:
 
- Um pedido pode conter vários produtos.
- Um produto pode aparecer em vários pedidos.
- Cada produto possui um nome.
- A quantidade depende do produto dentro de determinado pedido.
**Dados:**
 
| id_pedido | id_produto | nome_produto | quantidade |
|---|---|---|---|
| 1 | 10 | Mouse | 2 |
| 1 | 20 | Teclado | 1 |
| 2 | 10 | Mouse | 3 |
| 3 | 10 | Mouse | 1 |
 
**Atividades:**
 
a) Identifique a chave primária composta.
 
    R: (id_pedido, id_produto)
 
b) Escreva a dependência funcional que determina `quantidade`.
 
    R: (id_pedido, id_produto) → quantidade
 
c) Escreva a dependência funcional que determina `nome_produto`.
 
    R: id_produto → nome_produto
 
d) Explique por que `nome_produto` depende apenas de parte da chave primária.
 
    R: Porque o nome do produto é determinado somente pelo 'id_produto', que é apenas uma das colunas da chave composta. O 'id_pedido' não influencia o nome: o produto 10 é 'Mouse' em qualquer pedido.
 
e) A relação está na 1FN? Justifique.
 
    R: Sim. Todos os valores são atômicos, não há grupos repetitivos e existe uma chave primária definida.
 
f) A relação está na 2FN? Justifique.
 
    R: Não. 'nome_produto' depende apenas de parte da chave primária composta (id_produto), caracterizando uma dependência parcial. Isso também gera redundância: 'Mouse' aparece três vezes.
 
g) Normalize a relação até a 2FN.
 
    R: Separar o que depende só de 'id_produto' e o que depende só de 'id_pedido':
    - ITEM_PEDIDO mantém apenas o que depende da chave completa (quantidade).
    - PRODUTO recebe 'nome_produto', que depende apenas de 'id_produto'.
    - PEDIDO passa a existir como entidade própria, identificada por 'id_pedido'.
 
h) Apresente o modelo lógico resultante, incluindo uma relação para representar os pedidos.
 
    R: Antes:
    ITEM_PEDIDO(id_pedido PK, id_produto PK, nome_produto, quantidade)
 
    Depois:
    PEDIDO(id_pedido PK)
    PRODUTO(id_produto PK, nome_produto)
    ITEM_PEDIDO(id_pedido PK/FK, id_produto PK/FK, quantidade)
 
### Parte prática — SQL
 
i) Implemente as tabelas normalizadas.
 
``` sql
CREATE TABLE pedido_ex7 (
    id_pedido BIGINT PRIMARY KEY
);
 
CREATE TABLE produto_ex7 (
    id_produto BIGINT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL
);
 
CREATE TABLE item_pedido_ex7 (
    id_pedido BIGINT NOT NULL,
    id_produto BIGINT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
 
    CONSTRAINT pk_item_pedido_ex7
        PRIMARY KEY (id_pedido, id_produto),
 
    CONSTRAINT fk_item_pedido_ex7_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedido_ex7(id_pedido),
 
    CONSTRAINT fk_item_pedido_ex7_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto_ex7(id_produto)
);
```
 
j) Defina a chave primária composta na tabela de itens.
 
    R: Já definida no CREATE TABLE do item anterior, na tabela de itens:
    CONSTRAINT pk_item_pedido_ex7 PRIMARY KEY (id_pedido, id_produto)
 
k) Defina as chaves estrangeiras.
 
    R: Também definidas no CREATE TABLE do item i:
    - fk_item_pedido_ex7_pedido: item_pedido_ex7(id_pedido) → pedido_ex7(id_pedido)
    - fk_item_pedido_ex7_produto: item_pedido_ex7(id_produto) → produto_ex7(id_produto)
 
l) Cadastre três pedidos.
 
``` sql
INSERT INTO pedido_ex7 (id_pedido)
VALUES (1), (2), (3);
```
 
m) Cadastre dois produtos.
 
``` sql
INSERT INTO produto_ex7 (id_produto, nome_produto)
VALUES
(10, 'Mouse'),
(20, 'Teclado');
```
 
n) Cadastre os itens apresentados na tabela original.
 
``` sql
INSERT INTO item_pedido_ex7 (id_pedido, id_produto, quantidade)
VALUES
(1, 10, 2),
(1, 20, 1),
(2, 10, 3),
(3, 10, 1);
```
 
o) Tente cadastrar o mesmo produto duas vezes no mesmo pedido, utilizando a mesma combinação de identificadores.
 
``` sql
INSERT INTO item_pedido_ex7 (id_pedido, id_produto, quantidade)
VALUES (1, 10, 5);
 
-- ERROR: duplicate key value violates unique constraint "pk_item_pedido_ex7"
```
 
p) Explique qual restrição impediu a operação.
 
    R: A chave primária composta 'pk_item_pedido_ex7', formada por (id_pedido, id_produto). A combinação (1, 10) já existe, e a chave primária não permite combinações repetidas.
    Para aumentar a quantidade de um produto já presente no pedido, deve-se fazer um UPDATE na linha existente, e não um novo INSERT.
 
---
 
## Exercício 8 — Analisando a 2FN
 
Considere a relação:
 
```text
VENDA(
    id_venda PK,
    data_venda,
    id_cliente,
    nome_cliente
)
```
 
**Regras:**
 
- Cada venda possui um identificador único.
- Cada venda pertence a um cliente.
- Um cliente pode realizar várias vendas.
- O identificador do cliente determina seu nome.
**Atividades:**
 
a) Identifique a chave primária.
 
    R: 'id_venda'
 
b) A chave primária é simples ou composta?
 
    R: Simples, pois é formada por uma única coluna.
 
c) A relação apresenta dependências parciais de uma chave candidata? Justifique.
 
    R: Não. Dependência parcial só ocorre quando a chave é composta e um atributo depende de apenas parte dela. Como a chave candidata é simples ('id_venda'), não existe 'parte' da chave para gerar dependência parcial.
 
d) Considerando que a relação está na 1FN e que sua única chave candidata é `id_venda`, ela atende à 2FN?
 
    R: Sim. Está na 1FN e não possui dependências parciais, então atende à 2FN.
 
e) A relação pode apresentar problemas mesmo estando na 2FN?
 
    R: Sim. 'nome_cliente' se repete em todas as vendas do mesmo cliente, o que permite anomalias de atualização (alterar o nome em uma venda e não nas outras), de inserção (não há como cadastrar um cliente sem venda) e de exclusão (excluir a única venda de um cliente apaga o cliente).
 
f) Identifique a dependência funcional responsável pelo problema.
 
    R: id_cliente → nome_cliente
    Como id_venda → id_cliente, isso forma uma dependência transitiva: id_venda → id_cliente → nome_cliente.
 
g) Indique qual forma normal deve ser analisada em seguida.
 
    R: A 3FN, que trata justamente das dependências transitivas.
 
**Atenção:** nem toda relação com informações repetidas viola a 2FN.
 
---
 
# Parte 5 — Terceira Forma Normal (3FN)
 
## Exercício 9 — Dependência transitiva
 
Considere novamente:
 
```text
ALUNO_CURSO(
    id_aluno PK,
    nome_aluno,
    id_curso,
    nome_curso,
    coordenador
)
```
 
**Regras:**
 
- Cada aluno pertence a um único curso.
- Cada curso pode possuir vários alunos.
- Cada curso possui um nome e um coordenador.
- A única chave candidata da relação é `id_aluno`.
**Atividades:**
 
a) Identifique a chave primária.
 
    R: 'id_aluno'
 
b) Escreva todas as dependências funcionais relevantes.
 
    R: - id_aluno → nome_aluno
    - id_aluno → id_curso
    - id_curso → nome_curso
    - id_curso → coordenador
    - id_aluno → nome_curso (por transitividade)
    - id_aluno → coordenador (por transitividade)
 
c) Identifique as dependências transitivas em relação à chave primária.
 
    R: - id_aluno → id_curso → nome_curso
    - id_aluno → id_curso → coordenador
 
d) Explique por que a relação está na 2FN.
 
    R: Porque está na 1FN (valores atômicos) e a chave primária é simples. Sem chave composta não há dependência parcial, e todos os atributos não chave dependem da chave inteira.
 
e) Explique por que a relação não está na 3FN.
 
    R: Porque 'nome_curso' e 'coordenador' dependem de 'id_curso', que é um atributo não chave. Eles dependem da chave primária apenas de forma indireta, caracterizando dependência transitiva.
 
f) Normalize a relação até a 3FN.
 
    R: Separar as informações do curso em uma tabela própria, removendo 'nome_curso' e 'coordenador' da tabela de alunos. O 'id_curso' permanece em ALUNO como chave estrangeira.
 
g) Apresente o modelo lógico normalizado.
 
    R: Antes:
    ALUNO_CURSO(id_aluno PK, nome_aluno, id_curso, nome_curso, coordenador)
 
    Depois:
    CURSO(id_curso PK, nome_curso, coordenador)
    ALUNO(id_aluno PK, nome_aluno, id_curso FK)
 
h) Identifique as chaves primárias e estrangeiras.
 
    R: Chaves primárias: 'id_curso' em CURSO e 'id_aluno' em ALUNO.
    Chave estrangeira: 'id_curso' em ALUNO, referenciando CURSO(id_curso).
 
### Parte prática — SQL
 
i) Implemente as tabelas normalizadas.
 
``` sql
CREATE TABLE curso_ex9 (
    id_curso BIGINT PRIMARY KEY,
    nome_curso VARCHAR(100) NOT NULL,
    coordenador VARCHAR(100) NOT NULL
);
 
CREATE TABLE aluno_ex9 (
    id_aluno BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    nome_aluno VARCHAR(100) NOT NULL,
    id_curso BIGINT NOT NULL,
 
    CONSTRAINT fk_aluno_ex9_curso
        FOREIGN KEY (id_curso)
        REFERENCES curso_ex9(id_curso)
);
```
 
j) Cadastre os seguintes cursos:
 
``` sql
INSERT INTO curso_ex9 (id_curso, nome_curso, coordenador)
VALUES
(10, 'Sistemas de Informação', 'Carlos'),
(20, 'Ciência da Computação', 'Fernanda'),
(30, 'Engenharia de Software', 'Roberto');
```
 
| id_curso | nome_curso | coordenador |
|---|---|---|
| 10 | Sistemas de Informação | Carlos |
| 20 | Ciência da Computação | Fernanda |
| 30 | Engenharia de Software | Roberto |
 
k) Cadastre cinco alunos, distribuídos entre os cursos.
 
``` sql
INSERT INTO aluno_ex9 (nome_aluno, id_curso)
VALUES
('Ana', 10),
('Bruno', 10),
('Maria', 20),
('Pedro', 30),
('Julia', 20);
```
 
l) Altere o coordenador do curso de Sistemas de Informação para `Marcos`.
 
``` sql
UPDATE curso_ex9
SET coordenador = 'Marcos'
WHERE id_curso = 10;
```
 
m) Consulte o curso alterado.
 
``` sql
SELECT * FROM curso_ex9
WHERE id_curso = 10;
```
 
n) Explique por que não foi necessário atualizar os registros dos alunos.
 
    R: Porque a tabela de alunos guarda apenas o 'id_curso', que não mudou. O coordenador está armazenado em um único lugar (a tabela CURSO), então a alteração de uma única linha vale para todos os alunos do curso.
 
---
 
## Exercício 10 — Normalização de funcionários e departamentos
 
Considere:
 
```text
FUNCIONARIO_DEPARTAMENTO(
    id_funcionario PK,
    nome_funcionario,
    salario,
    id_departamento,
    nome_departamento,
    gerente_departamento
)
```
 
**Dados:**
 
| id_funcionario | nome_funcionario | salario | id_departamento | nome_departamento | gerente_departamento |
|---|---|---:|---|---|---|
| 1 | Ana | 3500 | 10 | TI | Carlos |
| 2 | Bruno | 4200 | 10 | TI | Carlos |
| 3 | Maria | 3100 | 20 | Financeiro | Fernanda |
| 4 | Pedro | 3900 | 10 | TI | Carlos |
| 5 | Julia | 3700 | 20 | Financeiro | Fernanda |
 
**Atividades:**
 
a) Identifique as dependências funcionais.
 
    R: - id_funcionario → nome_funcionario
    - id_funcionario → salario
    - id_funcionario → id_departamento
    - id_departamento → nome_departamento
    - id_departamento → gerente_departamento
    - id_funcionario → nome_departamento e id_funcionario → gerente_departamento (por transitividade)
 
b) Verifique se a relação atende à 1FN.
 
    R: Sim. Todos os valores são atômicos, não há grupos repetitivos e existe chave primária.
 
c) Verifique se a relação atende à 2FN.
 
    R: Sim. A chave primária é simples ('id_funcionario'), então não há dependência parcial.
 
d) Verifique se a relação atende à 3FN.
 
    R: Não. 'nome_departamento' e 'gerente_departamento' dependem de 'id_departamento', que é um atributo não chave. Isso é uma dependência transitiva a partir de 'id_funcionario'.
 
e) Identifique possíveis anomalias de manipulação.
 
    R: - Inserção: não é possível cadastrar um departamento que ainda não tenha funcionários.
    - Atualização: trocar o gerente do departamento TI exige alterar três linhas (Ana, Bruno e Pedro); se uma for esquecida, o banco fica inconsistente.
    - Exclusão: se a Maria e a Julia forem excluídas, o departamento Financeiro e seu gerente deixam de existir no banco.
 
f) Normalize a estrutura até a 3FN.
 
    R: Separar as informações de departamento em uma tabela própria, mantendo em FUNCIONARIO apenas o 'id_departamento' como chave estrangeira.
 
g) Apresente o modelo lógico resultante.
 
    R: Antes:
    FUNCIONARIO_DEPARTAMENTO(id_funcionario PK, nome_funcionario, salario, id_departamento, nome_departamento, gerente_departamento)
 
    Depois:
    DEPARTAMENTO(id_departamento PK, nome_departamento, gerente_departamento)
    FUNCIONARIO(id_funcionario PK, nome_funcionario, salario, id_departamento FK)
 
### Parte prática — SQL
 
h) Implemente as tabelas normalizadas.
 
``` sql
CREATE TABLE departamento_ex10 (
    id_departamento BIGINT PRIMARY KEY,
    nome_departamento VARCHAR(100) NOT NULL,
    gerente_departamento VARCHAR(100) NOT NULL
);
 
CREATE TABLE funcionario_ex10 (
    id_funcionario BIGINT PRIMARY KEY,
    nome_funcionario VARCHAR(100) NOT NULL,
    salario NUMERIC(10,2) NOT NULL CHECK (salario >= 0),
    id_departamento BIGINT NOT NULL,
 
    CONSTRAINT fk_funcionario_ex10_departamento
        FOREIGN KEY (id_departamento)
        REFERENCES departamento_ex10(id_departamento)
);
```
 
i) Cadastre os departamentos.
 
``` sql
INSERT INTO departamento_ex10 (id_departamento, nome_departamento, gerente_departamento)
VALUES
(10, 'TI', 'Carlos'),
(20, 'Financeiro', 'Fernanda');
```
 
j) Cadastre os funcionários.
 
``` sql
INSERT INTO funcionario_ex10 (id_funcionario, nome_funcionario, salario, id_departamento)
VALUES
(1, 'Ana', 3500.00, 10),
(2, 'Bruno', 4200.00, 10),
(3, 'Maria', 3100.00, 20),
(4, 'Pedro', 3900.00, 10),
(5, 'Julia', 3700.00, 20);
```
 
k) Aumente em 10% o salário dos funcionários do departamento de TI.
 
``` sql
UPDATE funcionario_ex10
SET salario = salario * 1.10
WHERE id_departamento = 10;
```
 
l) Altere o gerente do departamento Financeiro.
 
``` sql
UPDATE departamento_ex10
SET gerente_departamento = 'Paulo'
WHERE id_departamento = 20;
```
 
m) Consulte os dados dos departamentos.
 
``` sql
SELECT * FROM departamento_ex10;
```
 
n) Consulte os funcionários que pertencem ao departamento de TI.
 
``` sql
SELECT * FROM funcionario_ex10
WHERE id_departamento = 10;
```
 
o) Tente cadastrar um funcionário associado a um departamento inexistente.
 
``` sql
INSERT INTO funcionario_ex10 (id_funcionario, nome_funcionario, salario, id_departamento)
VALUES (6, 'Lucas', 3000.00, 99);
 
-- ERROR: insert or update on table "funcionario_ex10" violates foreign key constraint "fk_funcionario_ex10_departamento"
```
 
p) Explique o resultado obtido.
 
    R: O banco recusou o cadastro, pois o departamento 99 não existe em 'departamento_ex10'. A chave estrangeira garante que todo funcionário pertença a um departamento cadastrado.
    Para cadastrar esse funcionário, é preciso primeiro cadastrar o departamento 99 ou usar um departamento existente.
 
---
 
# Parte 6 — Normalização e SQL
 
## Exercício 11 — Comparando uma estrutura não normalizada com uma normalizada
 
Neste exercício, você deverá implementar duas versões de um banco de dados.
 
### Cenário
 
Uma loja deseja armazenar produtos e suas categorias.
 
**Versão A — Estrutura não normalizada até a 3FN**
 
```text
PRODUTO_CATEGORIA(
    id_produto PK,
    nome_produto,
    preco,
    id_categoria,
    nome_categoria
)
```
 
**Versão B — Estrutura normalizada**
 
```text
CATEGORIA(
    id_categoria PK,
    nome_categoria
)
 
PRODUTO(
    id_produto PK,
    nome_produto,
    preco,
    id_categoria FK
)
```
 
### Atividades
 
a) Implemente a versão A utilizando SQL.
 
``` sql
CREATE TABLE produto_categoria_ex11 (
    id_produto BIGINT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    id_categoria BIGINT NOT NULL,
    nome_categoria VARCHAR(100) NOT NULL
);
```
 
b) Cadastre cinco produtos distribuídos em duas categorias.
 
``` sql
INSERT INTO produto_categoria_ex11
(id_produto, nome_produto, preco, id_categoria, nome_categoria)
VALUES
(1, 'Notebook', 3500.00, 10, 'Informática'),
(2, 'Mouse', 80.00, 10, 'Informática'),
(3, 'Teclado', 150.00, 10, 'Informática'),
(4, 'Cadeira', 600.00, 20, 'Móveis'),
(5, 'Mesa', 900.00, 20, 'Móveis');
```
 
c) Execute uma consulta para apresentar todos os registros.
 
``` sql
SELECT * FROM produto_categoria_ex11;
```
 
d) Altere o nome de uma categoria em apenas um dos produtos.
 
``` sql
UPDATE produto_categoria_ex11
SET nome_categoria = 'Tecnologia'
WHERE id_produto = 1;
```
 
e) Consulte novamente os registros.
 
``` sql
SELECT * FROM produto_categoria_ex11
ORDER BY id_produto;
```
 
f) Identifique a inconsistência gerada.
 
    R: A categoria 10 passou a ter dois nomes: o produto 1 aparece como 'Tecnologia' e os produtos 2 e 3 continuam como 'Informática'. O banco aceitou a alteração porque nada liga o 'id_categoria' a um único 'nome_categoria'.
 
g) Implemente a versão B.
 
``` sql
CREATE TABLE categoria_ex11 (
    id_categoria BIGINT PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL
);
 
CREATE TABLE produto_ex11 (
    id_produto BIGINT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    id_categoria BIGINT NOT NULL,
 
    CONSTRAINT fk_produto_ex11_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categoria_ex11(id_categoria)
);
```
 
h) Cadastre as categorias.
 
``` sql
INSERT INTO categoria_ex11 (id_categoria, nome_categoria)
VALUES
(10, 'Informática'),
(20, 'Móveis');
```
 
i) Cadastre os mesmos produtos.
 
``` sql
INSERT INTO produto_ex11 (id_produto, nome_produto, preco, id_categoria)
VALUES
(1, 'Notebook', 3500.00, 10),
(2, 'Mouse', 80.00, 10),
(3, 'Teclado', 150.00, 10),
(4, 'Cadeira', 600.00, 20),
(5, 'Mesa', 900.00, 20);
```
 
j) Altere o nome de uma categoria.
 
``` sql
UPDATE categoria_ex11
SET nome_categoria = 'Tecnologia'
WHERE id_categoria = 10;
```
 
k) Consulte os registros da tabela `CATEGORIA`.
 
``` sql
SELECT * FROM categoria_ex11;
```
 
l) Explique por que a versão B reduz o risco de inconsistências.
 
    R: Porque o nome da categoria é armazenado em um único lugar, e os produtos apenas referenciam a categoria pelo 'id_categoria'. Não existe cópia do nome para ficar desatualizada, então a alteração feita em uma linha vale para todos os produtos da categoria. Além disso, a chave estrangeira impede que um produto aponte para uma categoria inexistente.
 
m) Compare a quantidade de registros que precisam ser alterados nas duas versões.
 
    R: Versão A: três registros (um para cada produto da categoria Informática), e esse número cresce conforme a categoria ganha produtos. Se algum registro for esquecido, os dados ficam inconsistentes.
    Versão B: apenas um registro (a linha da categoria na tabela CATEGORIA), independente da quantidade de produtos.
 
**Questão para discussão:**
 
> A normalização elimina todos os problemas de integridade de dados ou ainda precisamos utilizar restrições SQL?
 
Justifique.
 
    R: Não. A normalização reduz a redundância e evita anomalias de atualização, inserção e exclusão, mas não garante sozinha a integridade dos dados. Ainda é preciso utilizar restrições SQL, por exemplo:
    - PRIMARY KEY e UNIQUE, para impedir identificadores e valores duplicados (como o CPF de um aluno).
    - FOREIGN KEY, para impedir um produto com categoria inexistente.
    - NOT NULL, para impedir a falta de informações obrigatórias.
    - CHECK, para validar valores (como preço >= 0 ou quantidade > 0).
    A normalização organiza a estrutura; as restrições fazem o banco impor as regras de negócio.
 
---
 
## Exercício 12 — Migrando dados de uma tabela não normalizada
 
Considere a seguinte tabela:
 
```sql
CREATE TABLE produto_original (
    id_produto BIGINT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL,
    id_categoria BIGINT NOT NULL,
    nome_categoria VARCHAR(100) NOT NULL
);
```
 
Insira os registros:
 
```sql
INSERT INTO produto_original
(id_produto, nome_produto, preco, id_categoria, nome_categoria)
VALUES
(1, 'Notebook', 3500.00, 10, 'Informática'),
(2, 'Mouse', 80.00, 10, 'Informática'),
(3, 'Teclado', 150.00, 10, 'Informática'),
(4, 'Monitor', 1200.00, 20, 'Eletrônicos'),
(5, 'Webcam', 180.00, 20, 'Eletrônicos'),
(6, 'Impressora', 900.00, 30, 'Escritório');
```
 
### Atividades
 
a) Identifique os problemas de normalização da tabela.
 
    R: - 'nome_categoria' depende de 'id_categoria', que é atributo não chave (dependência transitiva), então a tabela não está na 3FN.
    - Redundância: 'Informática' aparece três vezes e 'Eletrônicos' duas vezes.
    - Anomalias: não é possível cadastrar uma categoria sem produtos, e alterar o nome de uma categoria exige alterar várias linhas.
 
b) Identifique as dependências funcionais.
 
    R: - id_produto → nome_produto
    - id_produto → preco
    - id_produto → id_categoria
    - id_categoria → nome_categoria
    - id_produto → nome_categoria (por transitividade)
 
c) Proponha o modelo lógico normalizado até a 3FN.
 
    R: Antes:
    PRODUTO_ORIGINAL(id_produto PK, nome_produto, preco, id_categoria, nome_categoria)
 
    Depois:
    CATEGORIA_NORMALIZADA(id_categoria PK, nome_categoria)
    PRODUTO_NORMALIZADO(id_produto PK, nome_produto, preco, id_categoria FK)
 
d) Crie as tabelas `categoria_normalizada` e `produto_normalizado`.
 
``` sql
CREATE TABLE categoria_normalizada (
    id_categoria BIGINT PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL
);
 
CREATE TABLE produto_normalizado (
    id_produto BIGINT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    id_categoria BIGINT NOT NULL,
 
    CONSTRAINT fk_produto_normalizado_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categoria_normalizada(id_categoria)
);
```
 
e) Utilize `INSERT INTO ... SELECT` para transferir as categorias da tabela original para a tabela normalizada.
 
**Dica:** investigue o funcionamento de `DISTINCT` para evitar inserir categorias repetidas.
 
    R: O 'DISTINCT' elimina as linhas repetidas do resultado do SELECT. Sem ele, a categoria 10 seria inserida três vezes e a inserção falharia por chave primária duplicada.
 
``` sql
INSERT INTO categoria_normalizada (id_categoria, nome_categoria)
SELECT DISTINCT id_categoria, nome_categoria
FROM produto_original;
```
 
f) Utilize `INSERT INTO ... SELECT` para transferir os produtos.
 
``` sql
INSERT INTO produto_normalizado (id_produto, nome_produto, preco, id_categoria)
SELECT id_produto, nome_produto, preco, id_categoria
FROM produto_original;
```
 
g) Consulte os dados das novas tabelas.
 
``` sql
SELECT * FROM categoria_normalizada;
 
SELECT * FROM produto_normalizado;
```
 
h) Verifique se todos os produtos foram preservados.
 
    R: Comparando as duas tabelas com EXCEPT. Se não retornar nenhuma linha, nenhum produto foi perdido nem alterado:
 
``` sql
SELECT id_produto, nome_produto, preco, id_categoria
FROM produto_original
EXCEPT
SELECT id_produto, nome_produto, preco, id_categoria
FROM produto_normalizado;
```
 
    R: Também é possível conferir o sentido contrário, para garantir que não existem produtos a mais na tabela nova:
 
``` sql
SELECT id_produto, nome_produto, preco, id_categoria
FROM produto_normalizado
EXCEPT
SELECT id_produto, nome_produto, preco, id_categoria
FROM produto_original;
```
 
i) Explique por que os identificadores originais das categorias devem ser preservados durante a migração.
 
    R: Porque os produtos já referenciam as categorias pelos identificadores originais (10, 20 e 30). Se novos identificadores fossem gerados, os produtos passariam a apontar para categorias erradas, a menos que todos fossem remapeados. Preservar os identificadores mantém os vínculos corretos e também preserva a compatibilidade com outros sistemas, relatórios e consultas que usam esses códigos.
 
j) Explique como a chave estrangeira contribui para a integridade dos dados após a normalização.
 
    R: A chave estrangeira garante que todo produto aponte para uma categoria existente. Com ela, o banco impede cadastrar um produto com 'id_categoria' inexistente e impede excluir uma categoria que ainda possui produtos, evitando registros órfãos.
 
**Importante:** não exclua a tabela original durante a atividade.
 
---
 
# Parte 7 — Desafio final de normalização
 
## Exercício 13 — Sistema de gerenciamento de pedidos
 
Uma empresa desenvolveu a seguinte relação para armazenar seus pedidos:
 
```text
PEDIDO_PRODUTO(
    id_pedido,
    id_produto,
    data_pedido,
    id_cliente,
    nome_cliente,
    telefone_cliente,
    nome_produto,
    preco_atual_produto,
    quantidade,
    preco_unitario_venda
)
```
 
A chave primária é composta:
 
```text
(id_pedido, id_produto)
```
 
### Regras de negócio
 
1. Cada pedido possui um identificador único.
2. Cada pedido pertence a um único cliente.
3. Um cliente pode realizar vários pedidos.
4. Cada cliente possui um identificador, nome e telefone.
5. Cada produto possui um identificador, nome e preço cadastral atual.
6. Um pedido pode conter vários produtos.
7. Um produto pode aparecer em vários pedidos.
8. A quantidade depende do produto dentro de determinado pedido.
9. O preço unitário de venda representa o valor cobrado pelo produto naquele pedido, podendo ser diferente do preço cadastral atual.
10. Cada produto aparece no máximo uma vez em cada pedido.
### Etapa 1 — Análise
 
a) Identifique todos os atributos.
 
    R: id_pedido, id_produto, data_pedido, id_cliente, nome_cliente, telefone_cliente, nome_produto, preco_atual_produto, quantidade, preco_unitario_venda
 
b) Identifique a chave primária.
 
    R: (id_pedido, id_produto)
 
c) Identifique as dependências funcionais.
 
    R: - (id_pedido, id_produto) → quantidade, preco_unitario_venda
    - id_pedido → data_pedido, id_cliente
    - id_cliente → nome_cliente, telefone_cliente
    - id_produto → nome_produto, preco_atual_produto
    - id_pedido → nome_cliente, telefone_cliente (por transitividade)
 
d) Identifique as dependências parciais.
 
    R: Dependem apenas de 'id_pedido':
    - id_pedido → data_pedido
    - id_pedido → id_cliente
    - id_pedido → nome_cliente e telefone_cliente (por transitividade)
 
    Dependem apenas de 'id_produto':
    - id_produto → nome_produto
    - id_produto → preco_atual_produto
 
e) Identifique as dependências transitivas.
 
    R: - id_pedido → id_cliente → nome_cliente
    - id_pedido → id_cliente → telefone_cliente
 
f) Explique por que a relação não está na 2FN.
 
    R: Porque vários atributos não chave dependem de apenas parte da chave primária composta. 'data_pedido', 'id_cliente', 'nome_cliente' e 'telefone_cliente' dependem só de 'id_pedido', e 'nome_produto' e 'preco_atual_produto' dependem só de 'id_produto'. Apenas 'quantidade' e 'preco_unitario_venda' dependem da chave completa.
 
g) Explique quais problemas impedem que a estrutura atenda à 3FN.
 
    R: 'nome_cliente' e 'telefone_cliente' dependem de 'id_cliente', que não é chave, caracterizando dependência transitiva. Os dados do cliente ficam repetidos em cada item de cada pedido, o que causa:
    - Atualização: mudar o telefone de um cliente exige alterar todas as linhas dos seus pedidos.
    - Inserção: não é possível cadastrar um cliente ou um produto sem um pedido.
    - Exclusão: excluir o único pedido de um cliente apaga os dados do cliente.
 
### Etapa 2 — Normalização
 
h) Normalize a relação até a 1FN.
 
    R: A relação já está na 1FN: todos os valores são atômicos, não há grupos repetitivos (cada cliente possui um único telefone, conforme a regra 4) e existe uma chave primária definida.
 
    PEDIDO_PRODUTO(id_pedido PK, id_produto PK, data_pedido, id_cliente, nome_cliente, telefone_cliente, nome_produto, preco_atual_produto, quantidade, preco_unitario_venda)
 
i) Normalize a relação até a 2FN.
 
    R: Eliminando as dependências parciais:
    PEDIDO(id_pedido PK, data_pedido, id_cliente, nome_cliente, telefone_cliente)
    PRODUTO(id_produto PK, nome_produto, preco_atual_produto)
    ITEM_PEDIDO(id_pedido PK/FK, id_produto PK/FK, quantidade, preco_unitario_venda)
 
j) Normalize a relação até a 3FN.
 
    R: Eliminando a dependência transitiva (dados do cliente passam para uma tabela própria):
    CLIENTE(id_cliente PK, nome_cliente, telefone_cliente)
    PEDIDO(id_pedido PK, data_pedido, id_cliente FK)
    PRODUTO(id_produto PK, nome_produto, preco_atual_produto)
    ITEM_PEDIDO(id_pedido PK/FK, id_produto PK/FK, quantidade, preco_unitario_venda)
 
k) Apresente o modelo lógico final.
 
    R: Antes:
    PEDIDO_PRODUTO(id_pedido, id_produto, data_pedido, id_cliente, nome_cliente, telefone_cliente, nome_produto, preco_atual_produto, quantidade, preco_unitario_venda)
 
    Depois:
    CLIENTE(id_cliente PK, nome_cliente, telefone_cliente)
    PEDIDO(id_pedido PK, data_pedido, id_cliente FK)
    PRODUTO(id_produto PK, nome_produto, preco_atual_produto)
    ITEM_PEDIDO(id_pedido PK/FK, id_produto PK/FK, quantidade, preco_unitario_venda)
 
l) Identifique as chaves primárias.
 
    R: - CLIENTE: id_cliente
    - PEDIDO: id_pedido
    - PRODUTO: id_produto
    - ITEM_PEDIDO: (id_pedido, id_produto), chave composta
 
m) Identifique as chaves estrangeiras.
 
    R: - PEDIDO.id_cliente → CLIENTE(id_cliente)
    - ITEM_PEDIDO.id_pedido → PEDIDO(id_pedido)
    - ITEM_PEDIDO.id_produto → PRODUTO(id_produto)
 
n) Determine as cardinalidades dos relacionamentos.
 
    R: - CLIENTE 1:N PEDIDO (um cliente realiza vários pedidos; cada pedido pertence a um cliente).
    - PEDIDO 1:N ITEM_PEDIDO (um pedido contém vários itens).
    - PRODUTO 1:N ITEM_PEDIDO (um produto aparece em vários itens).
    - PEDIDO N:N PRODUTO, representado pela tabela associativa ITEM_PEDIDO.
 
### Etapa 3 — Implementação SQL
 
o) Crie as tabelas normalizadas no Supabase.
 
``` sql
CREATE TABLE cliente_ex13 (
    id_cliente BIGINT PRIMARY KEY,
    nome_cliente VARCHAR(100) NOT NULL,
    telefone_cliente VARCHAR(20)
);
 
CREATE TABLE produto_ex13 (
    id_produto BIGINT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco_atual_produto NUMERIC(10,2) NOT NULL CHECK (preco_atual_produto >= 0)
);
 
CREATE TABLE pedido_ex13 (
    id_pedido BIGINT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    id_cliente BIGINT NOT NULL,
 
    CONSTRAINT fk_pedido_ex13_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente_ex13(id_cliente)
);
 
CREATE TABLE item_pedido_ex13 (
    id_pedido BIGINT NOT NULL,
    id_produto BIGINT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario_venda NUMERIC(10,2) NOT NULL CHECK (preco_unitario_venda >= 0),
 
    CONSTRAINT pk_item_pedido_ex13
        PRIMARY KEY (id_pedido, id_produto),
 
    CONSTRAINT fk_item_pedido_ex13_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedido_ex13(id_pedido),
 
    CONSTRAINT fk_item_pedido_ex13_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto_ex13(id_produto)
);
```
 
p) Defina as restrições de integridade necessárias.
 
    R: Já definidas nos CREATE TABLE do item anterior:
    - PRIMARY KEY em cada tabela, sendo composta em 'item_pedido_ex13' (impede o mesmo produto duas vezes no mesmo pedido).
    - FOREIGN KEY em 'pedido_ex13' (cliente) e em 'item_pedido_ex13' (pedido e produto).
    - NOT NULL nos campos obrigatórios.
    - CHECK para quantidade > 0 e preços >= 0.
 
q) Cadastre três clientes.
 
``` sql
INSERT INTO cliente_ex13 (id_cliente, nome_cliente, telefone_cliente)
VALUES
(1, 'Ana', '(44) 99999-1111'),
(2, 'Bruno', '(44) 98888-2222'),
(3, 'Carlos', '(44) 97777-3333');
```
 
r) Cadastre cinco produtos.
 
``` sql
INSERT INTO produto_ex13 (id_produto, nome_produto, preco_atual_produto)
VALUES
(1, 'Notebook', 3500.00),
(2, 'Mouse', 80.00),
(3, 'Teclado', 150.00),
(4, 'Monitor', 1200.00),
(5, 'Webcam', 180.00);
```
 
s) Cadastre quatro pedidos.
 
``` sql
INSERT INTO pedido_ex13 (id_pedido, data_pedido, id_cliente)
VALUES
(1, '2026-11-01', 1),
(2, '2026-11-05', 1),
(3, '2026-11-10', 2),
(4, '2026-11-15', 3);
```
 
t) Cadastre pelo menos oito itens de pedido, respeitando a chave primária composta.
 
``` sql
INSERT INTO item_pedido_ex13 (id_pedido, id_produto, quantidade, preco_unitario_venda)
VALUES
(1, 1, 1, 3400.00),
(1, 2, 2, 80.00),
(2, 3, 1, 150.00),
(2, 2, 1, 75.00),
(3, 4, 2, 1200.00),
(3, 5, 1, 170.00),
(4, 2, 3, 80.00),
(4, 3, 2, 150.00),
(4, 5, 1, 180.00);
```
 
u) Consulte todos os pedidos.
 
``` sql
SELECT * FROM pedido_ex13;
```
 
v) Consulte os itens pertencentes a um pedido específico.
 
``` sql
SELECT * FROM item_pedido_ex13
WHERE id_pedido = 1;
```
 
w) Atualize o telefone de um cliente.
 
``` sql
UPDATE cliente_ex13
SET telefone_cliente = '(44) 98888-0000'
WHERE id_cliente = 2;
```
 
x) Atualize o preço cadastral de um produto.
 
``` sql
UPDATE produto_ex13
SET preco_atual_produto = 3800.00
WHERE id_produto = 1;
```
 
y) Verifique se a alteração do preço cadastral preservou o preço unitário registrado nos pedidos anteriores.
 
``` sql
SELECT * FROM produto_ex13
WHERE id_produto = 1;
 
SELECT * FROM item_pedido_ex13
WHERE id_produto = 1;
```
 
    R: Sim. O 'preco_atual_produto' do Notebook passou a ser 3800.00, mas o item do pedido 1 continua com 'preco_unitario_venda' = 3400.00, o valor cobrado na época.
 
z) Explique por que essa separação é importante para manter o histórico das vendas.
 
    R: Porque o preço unitário de venda é um fato histórico do pedido, e não uma cópia do preço cadastral. Ele depende da combinação (id_pedido, id_produto), e não apenas de 'id_produto', então seu lugar correto é em ITEM_PEDIDO, e isso não viola a normalização.
    Se o item consultasse apenas o preço cadastral do produto, qualquer reajuste alteraria retroativamente o valor de todos os pedidos antigos, e relatórios, faturamento e histórico de vendas deixariam de refletir o que realmente foi cobrado.
 
---
