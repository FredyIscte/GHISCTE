-- ===========================================
-- UTILIZADORES
-- ===========================================

INSERT INTO utilizador
(id_utilizador, nome, email, numero, tipo_utilizador, estado, data_estado)
VALUES
    (1, 'João Silva', 'joao.silva1@iscte.pt', 910000001, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (2, 'Maria Santos', 'maria.santos@iscte.pt', 910000002, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (3, 'Pedro Costa', 'pedro.costa@iscte.pt', 910000003, 'ALUNO', 'ATIVO', CURRENT_TIMESTAMP),
    (4, 'João Silva', 'joao.silva@iscte.pt', 910000004, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (5, 'Ana Ferreira', 'ana.ferreira@iscte.pt', 910000005, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (6, 'Pedro Santos', 'pedro.santos@iscte.pt', 910000006, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (7, 'Mariana Costa', 'mariana.costa@iscte.pt', 910000007, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (8, 'Ricardo Oliveira', 'ricardo.oliveira@iscte.pt', 910000008, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (9, 'Sofia Martins', 'sofia.martins@iscte.pt', 910000009, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (10, 'Tiago Rodrigues', 'tiago.rodrigues@iscte.pt', 910000010, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (11, 'Inês Almeida', 'ines.almeida@iscte.pt', 910000011, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (12, 'Miguel Carvalho', 'miguel.carvalho@iscte.pt', 910000012, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (13, 'Beatriz Lopes', 'beatriz.lopes@iscte.pt', 910000013, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (14, 'André Correia', 'andre.correia@iscte.pt', 910000014, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (15, 'Catarina Gomes', 'catarina.gomes@iscte.pt', 910000015, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (16, 'Diogo Pereira', 'diogo.pereira@iscte.pt', 910000016, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (17, 'Marta Ribeiro', 'marta.ribeiro@iscte.pt', 910000017, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (18, 'Nuno Fernandes', 'nuno.fernandes@iscte.pt', 910000018, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (19, 'Patrícia Sousa', 'patricia.sousa@iscte.pt', 910000019, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (20, 'Rui Carvalho', 'rui.carvalho@iscte.pt', 910000020, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (21, 'Daniela Pinto', 'daniela.pinto@iscte.pt', 910000021, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (22, 'Filipe Monteiro', 'filipe.monteiro@iscte.pt', 910000022, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (23, 'Helena Mendes', 'helena.mendes@iscte.pt', 910000023, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (24, 'Luís Rocha', 'luis.rocha@iscte.pt', 910000024, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (25, 'Carla Neves', 'carla.neves@iscte.pt', 910000025, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (26, 'Gonçalo Teixeira', 'goncalo.teixeira@iscte.pt', 910000026, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (27, 'Sara Cardoso', 'sara.cardoso@iscte.pt', 910000027, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (28, 'Bruno Azevedo', 'bruno.azevedo@iscte.pt', 910000028, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (29, 'Joana Matos', 'joana.matos@iscte.pt', 910000029, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP),
    (30, 'Vítor Bastos', 'vitor.bastos@iscte.pt', 910000030, 'PROFESSOR', 'ATIVO', CURRENT_TIMESTAMP);

-- ===========================================
-- CURSOS
-- ===========================================

INSERT INTO curso
(id_curso, codigo, descricao, id_professor_responsavel)
VALUES
    (1, 'LEI', 'Licenciatura em Engenharia Informática', 1),
    (2, 'LIGE', 'Licenciatura em Informática e Gestão de Empresas', 1),
    (3, 'MEI', 'Mestrado em Engenharia Informática', 2),
    (4, 'LEIC', 'Licenciatura em Engenharia Informática e de Computadores', 4),
    (5, 'LIGE2', 'Licenciatura em Informática e Gestão de Empresas', 5),
    (6, 'LEEC', 'Licenciatura em Engenharia Eletrotécnica e de Computadores', 6),
    (7, 'LCD', 'Licenciatura em Ciência de Dados', 7),
    (8, 'LSI', 'Licenciatura em Sistemas de Informação', 8),
    (9, 'MEI2', 'Mestrado em Engenharia Informática', 9),
    (10, 'MCD', 'Mestrado em Ciência de Dados', 10),
    (11, 'MSEG', 'Mestrado em Segurança Informática e Cibersegurança', 11),
    (12, 'MIA', 'Mestrado em Inteligência Artificial', 12),
    (13, 'MGTI', 'Mestrado em Gestão das Tecnologias de Informação', 13);

-- ===========================================
-- UNIDADES CURRICULARES
-- ===========================================

INSERT INTO unidade_curricular
(id_uc, codigo, nome, ects, semestre, ano_curricular,
 id_professor_responsavel, id_curso, horas_semana)
VALUES
    (1, 'BD', 'Bases de Dados', 6, 1, 2, 1, 1, 4),
    (2, 'POO', 'Programação Orientada por Objetos', 6, 1, 2, 1, 1, 4),
    (3, 'AR', 'Arquitetura de Redes', 6, 1, 3, 2, 1, 4),
    (4, 'EUVI', 'Experiência do Utilizador e Visualização de Informação', 6, 1, 1, 2, 3, 4),
    (5, 'LEIC111', 'Programação I', 6, 1, 1, 9, 4, 4),
    (6, 'LEIC112', 'Matemática Discreta', 6, 1, 1, 10, 4, 4),
    (7, 'LEIC113', 'Arquitetura de Computadores', 6, 1, 1, 11, 4, 4),
    (8, 'LEIC114', 'Introdução à Engenharia Informática', 6, 1, 1, 12, 4, 4),
    (9, 'LEIC115', 'Álgebra Linear', 6, 1, 1, 13, 4, 4),

    (10, 'LEIC121', 'Programação Orientada a Objetos', 6, 2, 1, 14, 4, 4),
    (11, 'LEIC122', 'Cálculo para Engenharia', 6, 2, 1, 15, 4, 4),
    (12, 'LEIC123', 'Sistemas Digitais', 6, 2, 1, 16, 4, 4),
    (13, 'LEIC124', 'Bases de Dados', 6, 2, 1, 17, 4, 4),
    (14, 'LEIC125', 'Probabilidades e Estatística', 6, 2, 1, 18, 4, 4),

    (15, 'LEIC211', 'Estruturas de Dados', 6, 1, 2, 19, 4, 4),
    (16, 'LEIC212', 'Sistemas Operativos', 6, 1, 2, 20, 4, 4),
    (17, 'LEIC213', 'Análise e Desenho de Algoritmos', 6, 1, 2, 21, 4, 4),
    (18, 'LEIC214', 'Redes de Computadores', 6, 1, 2, 22, 4, 4),
    (19, 'LEIC215', 'Engenharia de Software', 6, 1, 2, 23, 4, 4),

    (20, 'LEIC221', 'Desenvolvimento Web', 6, 2, 2, 24, 4, 4),
    (21, 'LEIC222', 'Sistemas Distribuídos', 6, 2, 2, 25, 4, 4),
    (22, 'LEIC223', 'Interação Pessoa-Máquina', 6, 2, 2, 26, 4, 4),
    (23, 'LEIC224', 'Computação Gráfica', 6, 2, 2, 27, 4, 4),
    (24, 'LEIC225', 'Segurança Informática', 6, 2, 2, 28, 4, 4),

    (25, 'LEIC311', 'Inteligência Artificial', 6, 1, 3, 29, 4, 4),
    (26, 'LEIC312', 'Aprendizagem Automática', 6, 1, 3, 30, 4, 4),
    (27, 'LEIC313', 'Computação Móvel', 6, 1, 3, 4, 4, 4),
    (28, 'LEIC314', 'Cloud Computing', 6, 1, 3, 5, 4, 4),
    (29, 'LEIC315', 'Gestão de Projetos Informáticos', 6, 1, 3, 6, 4, 4),

    (30, 'LEIC321', 'Projeto Integrador em Engenharia Informática', 6, 2, 3, 7, 4, 4),
    (31, 'LEIC322', 'DevOps e Integração Contínua', 6, 2, 3, 8, 4, 4),
    (32, 'LEIC323', 'Cibersegurança Avançada', 6, 2, 3, 9, 4, 4),
    (33, 'LEIC324', 'Ciência dos Dados', 6, 2, 3, 10, 4, 4),
    (34, 'LEIC325', 'Projeto Final de Curso', 6, 2, 3, 11, 4, 4),

    (35, 'LIGE2111', 'Introdução à Gestão', 6, 1, 1, 12, 5, 4),
    (36, 'LIGE2112', 'Microeconomia', 6, 1, 1, 13, 5, 4),
    (37, 'LIGE2113', 'Contabilidade Financeira', 6, 1, 1, 14, 5, 4),
    (38, 'LIGE2114', 'Matemática Empresarial', 6, 1, 1, 15, 5, 4),
    (39, 'LIGE2115', 'Programação para Gestão', 6, 1, 1, 16, 5, 4),

    (40, 'LIGE2121', 'Macroeconomia', 6, 2, 1, 17, 5, 4),
    (41, 'LIGE2122', 'Bases de Dados Empresariais', 6, 2, 1, 18, 5, 4),
    (42, 'LIGE2123', 'Estatística Aplicada', 6, 2, 1, 19, 5, 4),
    (43, 'LIGE2124', 'Gestão de Operações', 6, 2, 1, 20, 5, 4),
    (44, 'LIGE2125', 'Direito Empresarial', 6, 2, 1, 21, 5, 4),

    (45, 'LIGE2211', 'Sistemas de Informação', 6, 1, 2, 22, 5, 4),
    (46, 'LIGE2212', 'Marketing', 6, 1, 2, 23, 5, 4),
    (47, 'LIGE2213', 'Finanças Empresariais', 6, 1, 2, 24, 5, 4),
    (48, 'LIGE2214', 'Gestão Estratégica', 6, 1, 2, 25, 5, 4),
    (49, 'LIGE2215', 'Programação Web', 6, 1, 2, 26, 5, 4),

    (50, 'LIGE2221', 'Business Intelligence', 6, 2, 2, 27, 5, 4),
    (51, 'LIGE2222', 'Gestão de Projetos', 6, 2, 2, 28, 5, 4),
    (52, 'LIGE2223', 'ERP e Processos de Negócio', 6, 2, 2, 29, 5, 4),
    (53, 'LIGE2224', 'Comércio Eletrónico', 6, 2, 2, 30, 5, 4),
    (54, 'LIGE2225', 'Empreendedorismo e Inovação', 6, 2, 2, 4, 5, 4),

    (55, 'LIGE2311', 'Análise de Dados Empresariais', 6, 1, 3, 5, 5, 4),
    (56, 'LIGE2312', 'Gestão da Inovação', 6, 1, 3, 6, 5, 4),
    (57, 'LIGE2313', 'Inteligência Artificial para Negócios', 6, 1, 3, 7, 5, 4),
    (58, 'LIGE2314', 'Transformação Digital', 6, 1, 3, 8, 5, 4),
    (59, 'LIGE2315', 'Auditoria de Sistemas de Informação', 6, 1, 3, 9, 5, 4),

    (60, 'LIGE2321', 'Gestão de Serviços de TI', 6, 2, 3, 10, 5, 4),
    (61, 'LIGE2322', 'Business Analytics', 6, 2, 3, 11, 5, 4),
    (62, 'LIGE2323', 'CRM e Gestão de Clientes', 6, 2, 3, 12, 5, 4),
    (63, 'LIGE2324', 'Projeto Integrador', 6, 2, 3, 13, 5, 4),
    (64, 'LIGE2325', 'Estágio Curricular', 6, 2, 3, 14, 5, 4),

    (65, 'LEEC111', 'Circuitos Elétricos', 6, 1, 1, 15, 6, 4),
    (66, 'LEEC112', 'Física Aplicada', 6, 1, 1, 16, 6, 4),
    (67, 'LEEC113', 'Matemática para Engenharia', 6, 1, 1, 17, 6, 4),
    (68, 'LEEC114', 'Programação', 6, 1, 1, 18, 6, 4),
    (69, 'LEEC115', 'Sistemas Digitais', 6, 1, 1, 19, 6, 4),

    (70, 'LEEC121', 'Eletrónica Analógica', 6, 2, 1, 20, 6, 4),
    (71, 'LEEC122', 'Eletrónica Digital', 6, 2, 1, 21, 6, 4),
    (72, 'LEEC123', 'Sinais e Sistemas', 6, 2, 1, 22, 6, 4),
    (73, 'LEEC124', 'Instrumentação e Medidas', 6, 2, 1, 23, 6, 4),
    (74, 'LEEC125', 'Telecomunicações', 6, 2, 1, 24, 6, 4),

    (75, 'LEEC211', 'Máquinas Elétricas', 6, 1, 2, 25, 6, 4),
    (76, 'LEEC212', 'Controlo Automático', 6, 1, 2, 26, 6, 4),
    (77, 'LEEC213', 'Microprocessadores', 6, 1, 2, 27, 6, 4),
    (78, 'LEEC214', 'Redes Industriais', 6, 1, 2, 28, 6, 4),
    (79, 'LEEC215', 'Eletrónica de Potência', 6, 1, 2, 29, 6, 4),

    (80, 'LEEC221', 'Sistemas Embebidos', 6, 2, 2, 30, 6, 4),
    (81, 'LEEC222', 'Processamento Digital de Sinal', 6, 2, 2, 4, 6, 4),
    (82, 'LEEC223', 'Comunicações Móveis', 6, 2, 2, 5, 6, 4),
    (83, 'LEEC224', 'Robótica', 6, 2, 2, 6, 6, 4),
    (84, 'LEEC225', 'Energias Renováveis', 6, 2, 2, 7, 6, 4),

    (85, 'LEEC311', 'Sistemas de Controlo Avançado', 6, 1, 3, 8, 6, 4),
    (86, 'LEEC312', 'Visão Computacional', 6, 1, 3, 9, 6, 4),
    (87, 'LEEC313', 'Internet das Coisas', 6, 1, 3, 10, 6, 4),
    (88, 'LEEC314', 'Automação Industrial', 6, 1, 3, 11, 6, 4),
    (89, 'LEEC315', 'Projeto de Engenharia Eletrotécnica', 6, 1, 3, 12, 6, 4),

    (90, 'LEEC321', 'Sistemas Inteligentes', 6, 2, 3, 13, 6, 4),
    (91, 'LEEC322', 'Tecnologias 5G', 6, 2, 3, 14, 6, 4),
    (92, 'LEEC323', 'Smart Grids', 6, 2, 3, 15, 6, 4),
    (93, 'LEEC324', 'Projeto Final', 6, 2, 3, 16, 6, 4),
    (94, 'LEEC325', 'Estágio Curricular', 6, 2, 3, 17, 6, 4),

    (95, 'LCD111', 'Introdução à Ciência de Dados', 6, 1, 1, 18, 7, 4),
    (96, 'LCD112', 'Programação em Python', 6, 1, 1, 19, 7, 4),
    (97, 'LCD113', 'Estatística I', 6, 1, 1, 20, 7, 4),
    (98, 'LCD114', 'Álgebra Linear', 6, 1, 1, 21, 7, 4),
    (99, 'LCD115', 'Matemática Discreta', 6, 1, 1, 22, 7, 4),

    (100, 'LCD121', 'Bases de Dados', 6, 2, 1, 23, 7, 4),
    (101, 'LCD122', 'Estatística II', 6, 2, 1, 24, 7, 4),
    (102, 'LCD123', 'Visualização de Dados', 6, 2, 1, 25, 7, 4),
    (103, 'LCD124', 'Programação para Ciência de Dados', 6, 2, 1, 26, 7, 4),
    (104, 'LCD125', 'Inferência Estatística', 6, 2, 1, 27, 7, 4),

    (105, 'LCD211', 'Data Mining', 6, 1, 2, 28, 7, 4),
    (106, 'LCD212', 'Machine Learning', 6, 1, 2, 29, 7, 4),
    (107, 'LCD213', 'Engenharia de Dados', 6, 1, 2, 30, 7, 4),
    (108, 'LCD214', 'Big Data', 6, 1, 2, 4, 7, 4),
    (109, 'LCD215', 'Business Analytics', 6, 1, 2, 5, 7, 4),

    (110, 'LCD221', 'Deep Learning', 6, 2, 2, 6, 7, 4),
    (111, 'LCD222', 'Processamento de Linguagem Natural', 6, 2, 2, 7, 7, 4),
    (112, 'LCD223', 'Sistemas de Recomendação', 6, 2, 2, 8, 7, 4),
    (113, 'LCD224', 'Data Warehousing', 6, 2, 2, 9, 7, 4),
    (114, 'LCD225', 'Análise Preditiva', 6, 2, 2, 10, 7, 4),

    (115, 'LCD311', 'Inteligência Artificial Generativa', 6, 1, 3, 11, 7, 4),
    (116, 'LCD312', 'MLOps', 6, 1, 3, 12, 7, 4),
    (117, 'LCD313', 'Ciência dos Dados em Tempo Real', 6, 1, 3, 13, 7, 4),
    (118, 'LCD314', 'Ética e Privacidade dos Dados', 6, 1, 3, 14, 7, 4),
    (119, 'LCD315', 'Computação em Nuvem para Dados', 6, 1, 3, 15, 7, 4),

    (120, 'LCD321', 'Projeto de Ciência dos Dados', 6, 2, 3, 16, 7, 4),
    (121, 'LCD322', 'Visual Analytics', 6, 2, 3, 17, 7, 4),
    (122, 'LCD323', 'Aprendizagem Profunda Avançada', 6, 2, 3, 18, 7, 4),
    (123, 'LCD324', 'Tópicos Avançados em Ciência dos Dados', 6, 2, 3, 19, 7, 4),
    (124, 'LCD325', 'Estágio Curricular', 6, 2, 3, 20, 7, 4),

    (125, 'LSI111', 'Introdução aos Sistemas de Informação', 6, 1, 1, 21, 8, 4),
    (126, 'LSI112', 'Programação', 6, 1, 1, 22, 8, 4),
    (127, 'LSI113', 'Bases de Dados', 6, 1, 1, 23, 8, 4),
    (128, 'LSI114', 'Gestão Organizacional', 6, 1, 1, 24, 8, 4),
    (129, 'LSI115', 'Matemática para Sistemas de Informação', 6, 1, 1, 25, 8, 4),

    (130, 'LSI121', 'Sistemas Operativos', 6, 2, 1, 26, 8, 4),
    (131, 'LSI122', 'Desenvolvimento Web', 6, 2, 1, 27, 8, 4),
    (132, 'LSI123', 'Análise e Modelação de Sistemas', 6, 2, 1, 28, 8, 4),
    (133, 'LSI124', 'Redes de Computadores', 6, 2, 1, 29, 8, 4),
    (134, 'LSI125', 'Estatística Aplicada', 6, 2, 1, 30, 8, 4),

    (135, 'LSI211', 'Arquitetura Empresarial', 6, 1, 2, 4, 8, 4),
    (136, 'LSI212', 'ERP e Sistemas Integrados', 6, 1, 2, 5, 8, 4),
    (137, 'LSI213', 'Business Intelligence', 6, 1, 2, 6, 8, 4),
    (138, 'LSI214', 'Gestão de Processos de Negócio', 6, 1, 2, 7, 8, 4),
    (139, 'LSI215', 'Segurança da Informação', 6, 1, 2, 8, 8, 4),

    (140, 'LSI221', 'Gestão de Projetos Informáticos', 6, 2, 2, 9, 8, 4),
    (141, 'LSI222', 'CRM e Gestão de Clientes', 6, 2, 2, 10, 8, 4),
    (142, 'LSI223', 'Integração de Sistemas', 6, 2, 2, 11, 8, 4),
    (143, 'LSI224', 'Computação na Nuvem', 6, 2, 2, 12, 8, 4),
    (144, 'LSI225', 'Governação de Tecnologias de Informação', 6, 2, 2, 13, 8, 4),

    (145, 'LSI311', 'Gestão de Serviços de TI', 6, 1, 3, 14, 8, 4),
    (146, 'LSI312', 'Analytics Empresarial', 6, 1, 3, 15, 8, 4),
    (147, 'LSI313', 'Transformação Digital', 6, 1, 3, 16, 8, 4),
    (148, 'LSI314', 'Auditoria de Sistemas de Informação', 6, 1, 3, 17, 8, 4),
    (149, 'LSI315', 'Tecnologias Emergentes', 6, 1, 3, 18, 8, 4),

    (150, 'LSI321', 'Projeto Integrador em Sistemas de Informação', 6, 2, 3, 19, 8, 4),
    (151, 'LSI322', 'Estágio Curricular', 6, 2, 3, 20, 8, 4),
    (152, 'LSI323', 'Sistemas Inteligentes para Negócios', 6, 2, 3, 21, 8, 4),
    (153, 'LSI324', 'Tópicos Avançados em Sistemas de Informação', 6, 2, 3, 22, 8, 4),
    (154, 'LSI325', 'Projeto Final de Curso', 6, 2, 3, 23, 8, 4),

    (155, 'MEI2111', 'Algoritmos Avançados', 6, 1, 1, 24, 9, 4),
    (156, 'MEI2112', 'Arquiteturas de Software', 6, 1, 1, 25, 9, 4),
    (157, 'MEI2113', 'Computação Distribuída', 6, 1, 1, 26, 9, 4),
    (158, 'MEI2114', 'Métodos de Investigação em Engenharia Informática', 6, 1, 1, 27, 9, 4),
    (159, 'MEI2115', 'Sistemas Inteligentes', 6, 1, 1, 28, 9, 4),

    (160, 'MEI2121', 'Cloud Computing Avançado', 6, 2, 1, 29, 9, 4),
    (161, 'MEI2122', 'Desenvolvimento Mobile', 6, 2, 1, 30, 9, 4),
    (162, 'MEI2123', 'Engenharia de Dados', 6, 2, 1, 4, 9, 4),
    (163, 'MEI2124', 'DevOps e Automação', 6, 2, 1, 5, 9, 4),
    (164, 'MEI2125', 'Segurança Aplicacional', 6, 2, 1, 6, 9, 4),

    (165, 'MEI2211', 'Machine Learning Avançado', 6, 1, 2, 7, 9, 4),
    (166, 'MEI2212', 'Processamento de Linguagem Natural', 6, 1, 2, 8, 9, 4),
    (167, 'MEI2213', 'Sistemas Distribuídos Avançados', 6, 1, 2, 9, 9, 4),
    (168, 'MEI2214', 'Arquiteturas Cloud Native', 6, 1, 2, 10, 9, 4),
    (169, 'MEI2215', 'Blockchain e Aplicações Distribuídas', 6, 1, 2, 11, 9, 4),

    (170, 'MEI2221', 'Computação de Alto Desempenho', 6, 2, 2, 12, 9, 4),
    (171, 'MEI2222', 'Cibersegurança Avançada', 6, 2, 2, 13, 9, 4),
    (172, 'MEI2223', 'Internet das Coisas', 6, 2, 2, 14, 9, 4),
    (173, 'MEI2224', 'Projeto de Engenharia Informática', 6, 2, 2, 15, 9, 4),
    (174, 'MEI2225', 'Dissertação de Mestrado', 6, 2, 2, 16, 9, 4),

    (175, 'MCD111', 'Fundamentos de Ciência dos Dados', 6, 1, 1, 17, 10, 4),
    (176, 'MCD112', 'Estatística para Data Science', 6, 1, 1, 18, 10, 4),
    (177, 'MCD113', 'Programação para Análise de Dados', 6, 1, 1, 19, 10, 4),
    (178, 'MCD114', 'Visualização de Dados', 6, 1, 1, 20, 10, 4),
    (179, 'MCD115', 'Bases de Dados Analíticas', 6, 1, 1, 21, 10, 4),

    (180, 'MCD121', 'Machine Learning', 6, 2, 1, 22, 10, 4),
    (181, 'MCD122', 'Big Data Analytics', 6, 2, 1, 23, 10, 4),
    (182, 'MCD123', 'Data Mining', 6, 2, 1, 24, 10, 4),
    (183, 'MCD124', 'Inferência Estatística', 6, 2, 1, 25, 10, 4),
    (184, 'MCD125', 'Data Warehousing', 6, 2, 1, 26, 10, 4),

    (185, 'MCD211', 'Deep Learning', 6, 1, 2, 27, 10, 4),
    (186, 'MCD212', 'Processamento de Linguagem Natural', 6, 1, 2, 28, 10, 4),
    (187, 'MCD213', 'MLOps', 6, 1, 2, 29, 10, 4),
    (188, 'MCD214', 'Engenharia de Dados Avançada', 6, 1, 2, 30, 10, 4),
    (189, 'MCD215', 'Análise Preditiva', 6, 1, 2, 4, 10, 4),

    (190, 'MCD221', 'IA Generativa', 6, 2, 2, 5, 10, 4),
    (191, 'MCD222', 'Ciência dos Dados em Escala', 6, 2, 2, 6, 10, 4),
    (192, 'MCD223', 'Ética e Privacidade dos Dados', 6, 2, 2, 7, 10, 4),
    (193, 'MCD224', 'Projeto de Ciência dos Dados', 6, 2, 2, 8, 10, 4),
    (194, 'MCD225', 'Dissertação de Mestrado', 6, 2, 2, 9, 10, 4),

    (195, 'MSEG111', 'Fundamentos de Cibersegurança', 6, 1, 1, 10, 11, 4),
    (196, 'MSEG112', 'Criptografia Aplicada', 6, 1, 1, 11, 11, 4),
    (197, 'MSEG113', 'Redes Seguras', 6, 1, 1, 12, 11, 4),
    (198, 'MSEG114', 'Segurança de Sistemas Operativos', 6, 1, 1, 13, 11, 4),
    (199, 'MSEG115', 'Gestão de Risco e Compliance', 6, 1, 1, 14, 11, 4),

    (200, 'MSEG121', 'Segurança Aplicacional', 6, 2, 1, 15, 11, 4),
    (201, 'MSEG122', 'Hacking Ético', 6, 2, 1, 16, 11, 4),
    (202, 'MSEG123', 'Análise Forense Digital', 6, 2, 1, 17, 11, 4),
    (203, 'MSEG124', 'Segurança na Cloud', 6, 2, 1, 18, 11, 4),
    (204, 'MSEG125', 'Resposta a Incidentes', 6, 2, 1, 19, 11, 4),

    (205, 'MSEG211', 'Segurança Ofensiva', 6, 1, 2, 20, 11, 4),
    (206, 'MSEG212', 'Segurança Defensiva', 6, 1, 2, 21, 11, 4),
    (207, 'MSEG213', 'Segurança em Infraestruturas Críticas', 6, 1, 2, 22, 11, 4),
    (208, 'MSEG214', 'Threat Intelligence', 6, 1, 2, 23, 11, 4),
    (209, 'MSEG215', 'Governança de Segurança', 6, 1, 2, 24, 11, 4),

    (210, 'MSEG221', 'Auditoria de Segurança', 6, 2, 2, 25, 11, 4),
    (211, 'MSEG222', 'DevSecOps', 6, 2, 2, 26, 11, 4),
    (212, 'MSEG223', 'Segurança em IoT', 6, 2, 2, 27, 11, 4),
    (213, 'MSEG224', 'Projeto de Cibersegurança', 6, 2, 2, 28, 11, 4),
    (214, 'MSEG225', 'Dissertação de Mestrado', 6, 2, 2, 29, 11, 4),
    (215, 'MIA111', 'Fundamentos de Inteligência Artificial', 6, 1, 1, 30, 12, 4),
    (216, 'MIA112', 'Matemática para Inteligência Artificial', 6, 1, 1, 4, 12, 4),
    (217, 'MIA113', 'Programação para IA', 6, 1, 1, 5, 12, 4),
    (218, 'MIA114', 'Estatística e Probabilidades', 6, 1, 1, 6, 12, 4),
    (219, 'MIA115', 'Representação do Conhecimento', 6, 1, 1, 7, 12, 4),

    (220, 'MIA121', 'Aprendizagem Automática', 6, 2, 1, 8, 12, 4),
    (221, 'MIA122', 'Otimização para IA', 6, 2, 1, 9, 12, 4),
    (222, 'MIA123', 'Bases de Dados Inteligentes', 6, 2, 1, 10, 12, 4),
    (223, 'MIA124', 'Processamento de Dados', 6, 2, 1, 11, 12, 4),
    (224, 'MIA125', 'Ética e Responsabilidade em IA', 6, 2, 1, 12, 12, 4),

    (225, 'MIA211', 'Deep Learning', 6, 1, 2, 13, 12, 4),
    (226, 'MIA212', 'Processamento de Linguagem Natural', 6, 1, 2, 14, 12, 4),
    (227, 'MIA213', 'Visão Computacional', 6, 1, 2, 15, 12, 4),
    (228, 'MIA214', 'Sistemas Multiagente', 6, 1, 2, 16, 12, 4),
    (229, 'MIA215', 'Sistemas de Recomendação', 6, 1, 2, 17, 12, 4),

    (230, 'MIA221', 'IA Generativa', 6, 2, 2, 18, 12, 4),
    (231, 'MIA222', 'Aprendizagem por Reforço', 6, 2, 2, 19, 12, 4),
    (232, 'MIA223', 'MLOps e Sistemas Inteligentes', 6, 2, 2, 20, 12, 4),
    (233, 'MIA224', 'Projeto de Inteligência Artificial', 6, 2, 2, 21, 12, 4),
    (234, 'MIA225', 'Dissertação de Mestrado', 6, 2, 2, 22, 12, 4),
    (235, 'MGTI111', 'Fundamentos de Gestão de Tecnologias de Informação', 6, 1, 1, 23, 13, 4),
    (236, 'MGTI112', 'Gestão Estratégica de TI', 6, 1, 1, 24, 13, 4),
    (237, 'MGTI113', 'Arquitetura Empresarial', 6, 1, 1, 25, 13, 4),
    (238, 'MGTI114', 'Sistemas de Informação para Gestão', 6, 1, 1, 26, 13, 4),
    (239, 'MGTI115', 'Gestão de Projetos de TI', 6, 1, 1, 27, 13, 4),

    (240, 'MGTI121', 'Governança das Tecnologias de Informação', 6, 2, 1, 28, 13, 4),
    (241, 'MGTI122', 'Análise e Transformação Digital', 6, 2, 1, 29, 13, 4),
    (242, 'MGTI123', 'Gestão Financeira de TI', 6, 2, 1, 30, 13, 4),
    (243, 'MGTI124', 'Business Intelligence e Analytics', 6, 2, 1, 4, 13, 4),
    (244, 'MGTI125', 'Gestão da Inovação Tecnológica', 6, 2, 1, 5, 13, 4),

    (245, 'MGTI211', 'Gestão de Serviços de TI', 6, 1, 2, 6, 13, 4),
    (246, 'MGTI212', 'Cloud Computing para Gestão', 6, 1, 2, 7, 13, 4),
    (247, 'MGTI213', 'Cibersegurança e Gestão de Risco', 6, 1, 2, 8, 13, 4),
    (248, 'MGTI214', 'Gestão de Dados Empresariais', 6, 1, 2, 9, 13, 4),
    (249, 'MGTI215', 'Auditoria e Compliance de TI', 6, 1, 2, 10, 13, 4),

    (250, 'MGTI221', 'Transformação Digital Organizacional', 6, 2, 2, 11, 13, 4),
    (251, 'MGTI222', 'Liderança e Gestão de Equipas Tecnológicas', 6, 2, 2, 12, 13, 4),
    (252, 'MGTI223', 'Inteligência Artificial para Gestores', 6, 2, 2, 13, 13, 4),
    (253, 'MGTI224', 'Projeto Aplicado em Gestão de TI', 6, 2, 2, 14, 13, 4),
    (254, 'MGTI225', 'Dissertação de Mestrado', 6, 2, 2, 15, 13, 4);

-- ===========================================
-- PROFESSORES DAS UNIDADES CURRICULARES
-- Relação: utilizador_uc
-- ===========================================

INSERT INTO utilizador_uc
(id_utilizador, id_uc)
VALUES
    (1, 1),
    (2, 1),
    (1, 2),
    (2, 3),
    (2, 4),
    (9, 5),
    (10, 5),
    (10, 6),
    (11, 6),
    (11, 7),
    (12, 7),
    (12, 8),
    (13, 8),
    (13, 9),
    (14, 9),
    (14, 10),
    (15, 10),
    (15, 11),
    (16, 11),
    (16, 12),
    (17, 12),
    (17, 13),
    (18, 13),
    (18, 14),
    (19, 14),
    (19, 15),
    (20, 15),
    (20, 16),
    (21, 16),
    (21, 17),
    (22, 17),
    (22, 18),
    (23, 18),
    (23, 19),
    (24, 19),
    (24, 20),
    (25, 20),
    (25, 21),
    (26, 21),
    (26, 22),
    (27, 22),
    (27, 23),
    (28, 23),
    (28, 24),
    (29, 24),
    (29, 25),
    (30, 25),
    (30, 26),
    (4, 26),
    (4, 27),
    (5, 27),
    (5, 28),
    (6, 28),
    (6, 29),
    (7, 29),
    (7, 30),
    (8, 30),
    (8, 31),
    (9, 31),
    (9, 32),
    (10, 32),
    (10, 33),
    (11, 33),
    (11, 34),
    (12, 34),
    (12, 35),
    (13, 35),
    (13, 36),
    (14, 36),
    (14, 37),
    (15, 37),
    (15, 38),
    (16, 38),
    (16, 39),
    (17, 39),
    (17, 40),
    (18, 40),
    (18, 41),
    (19, 41),
    (19, 42),
    (20, 42),
    (20, 43),
    (21, 43),
    (21, 44),
    (22, 44),
    (22, 45),
    (23, 45),
    (23, 46),
    (24, 46),
    (24, 47),
    (25, 47),
    (25, 48),
    (26, 48),
    (26, 49),
    (27, 49),
    (27, 50),
    (28, 50),
    (28, 51),
    (29, 51),
    (29, 52),
    (30, 52),
    (30, 53),
    (4, 53),
    (4, 54),
    (5, 54),
    (5, 55),
    (6, 55),
    (6, 56),
    (7, 56),
    (7, 57),
    (8, 57),
    (8, 58),
    (9, 58),
    (9, 59),
    (10, 59),
    (10, 60),
    (11, 60),
    (11, 61),
    (12, 61),
    (12, 62),
    (13, 62),
    (13, 63),
    (14, 63),
    (14, 64),
    (15, 64),
    (15, 65),
    (16, 65),
    (16, 66),
    (17, 66),
    (17, 67),
    (18, 67),
    (18, 68),
    (19, 68),
    (19, 69),
    (20, 69),
    (20, 70),
    (21, 70),
    (21, 71),
    (22, 71),
    (22, 72),
    (23, 72),
    (23, 73),
    (24, 73),
    (24, 74),
    (25, 74),
    (25, 75),
    (26, 75),
    (26, 76),
    (27, 76),
    (27, 77),
    (28, 77),
    (28, 78),
    (29, 78),
    (29, 79),
    (30, 79),
    (30, 80),
    (4, 80),
    (4, 81),
    (5, 81),
    (5, 82),
    (6, 82),
    (6, 83),
    (7, 83),
    (7, 84),
    (8, 84),
    (8, 85),
    (9, 85),
    (9, 86),
    (10, 86),
    (10, 87),
    (11, 87),
    (11, 88),
    (12, 88),
    (12, 89),
    (13, 89),
    (13, 90),
    (14, 90),
    (14, 91),
    (15, 91),
    (15, 92),
    (16, 92),
    (16, 93),
    (17, 93),
    (17, 94),
    (18, 94),
    (18, 95),
    (19, 95),
    (19, 96),
    (20, 96),
    (20, 97),
    (21, 97),
    (21, 98),
    (22, 98),
    (22, 99),
    (23, 99),
    (23, 100),
    (24, 100),
    (24, 101),
    (25, 101),
    (25, 102),
    (26, 102),
    (26, 103),
    (27, 103),
    (27, 104),
    (28, 104),
    (28, 105),
    (29, 105),
    (29, 106),
    (30, 106),
    (30, 107),
    (4, 107),
    (4, 108),
    (5, 108),
    (5, 109),
    (6, 109),
    (6, 110),
    (7, 110),
    (7, 111),
    (8, 111),
    (8, 112),
    (9, 112),
    (9, 113),
    (10, 113),
    (10, 114),
    (11, 114),
    (11, 115),
    (12, 115),
    (12, 116),
    (13, 116),
    (13, 117),
    (14, 117),
    (14, 118),
    (15, 118),
    (15, 119),
    (16, 119),
    (16, 120),
    (17, 120),
    (17, 121),
    (18, 121),
    (18, 122),
    (19, 122),
    (19, 123),
    (20, 123),
    (20, 124),
    (21, 124),
    (21, 125),
    (22, 125),
    (22, 126),
    (23, 126),
    (23, 127),
    (24, 127),
    (24, 128),
    (25, 128),
    (25, 129),
    (26, 129),
    (26, 130),
    (27, 130),
    (27, 131),
    (28, 131),
    (28, 132),
    (29, 132),
    (29, 133),
    (30, 133),
    (30, 134),
    (4, 134),
    (4, 135),
    (5, 135),
    (5, 136),
    (6, 136),
    (6, 137),
    (7, 137),
    (7, 138),
    (8, 138),
    (8, 139),
    (9, 139),
    (9, 140),
    (10, 140),
    (10, 141),
    (11, 141),
    (11, 142),
    (12, 142),
    (12, 143),
    (13, 143),
    (13, 144),
    (14, 144),
    (14, 145),
    (15, 145),
    (15, 146),
    (16, 146),
    (16, 147),
    (17, 147),
    (17, 148),
    (18, 148),
    (18, 149),
    (19, 149),
    (19, 150),
    (20, 150),
    (20, 151),
    (21, 151),
    (21, 152),
    (22, 152),
    (22, 153),
    (23, 153),
    (23, 154),
    (24, 154),
    (24, 155),
    (25, 155),
    (25, 156),
    (26, 156),
    (26, 157),
    (27, 157),
    (27, 158),
    (28, 158),
    (28, 159),
    (29, 159),
    (29, 160),
    (30, 160),
    (30, 161),
    (4, 161),
    (4, 162),
    (5, 162),
    (5, 163),
    (6, 163),
    (6, 164),
    (7, 164),
    (7, 165),
    (8, 165),
    (8, 166),
    (9, 166),
    (9, 167),
    (10, 167),
    (10, 168),
    (11, 168),
    (11, 169),
    (12, 169),
    (12, 170),
    (13, 170),
    (13, 171),
    (14, 171),
    (14, 172),
    (15, 172),
    (15, 173),
    (16, 173),
    (16, 174),
    (17, 174),
    (17, 175),
    (18, 175),
    (18, 176),
    (19, 176),
    (19, 177),
    (20, 177),
    (20, 178),
    (21, 178),
    (21, 179),
    (22, 179),
    (22, 180),
    (23, 180),
    (23, 181),
    (24, 181),
    (24, 182),
    (25, 182),
    (25, 183),
    (26, 183),
    (26, 184),
    (27, 184),
    (27, 185),
    (28, 185),
    (28, 186),
    (29, 186),
    (29, 187),
    (30, 187),
    (30, 188),
    (4, 188),
    (4, 189),
    (5, 189),
    (5, 190),
    (6, 190),
    (6, 191),
    (7, 191),
    (7, 192),
    (8, 192),
    (8, 193),
    (9, 193),
    (9, 194),
    (10, 194),
    (10, 195),
    (11, 195),
    (11, 196),
    (12, 196),
    (12, 197),
    (13, 197),
    (13, 198),
    (14, 198),
    (14, 199),
    (15, 199),
    (15, 200),
    (16, 200),
    (16, 201),
    (17, 201),
    (17, 202),
    (18, 202),
    (18, 203),
    (19, 203),
    (19, 204),
    (20, 204),
    (20, 205),
    (21, 205),
    (21, 206),
    (22, 206),
    (22, 207),
    (23, 207),
    (23, 208),
    (24, 208),
    (24, 209),
    (25, 209),
    (25, 210),
    (26, 210),
    (26, 211),
    (27, 211),
    (27, 212),
    (28, 212),
    (28, 213),
    (29, 213),
    (29, 214),
    (30, 214),
    (30, 215),
    (4, 215),
    (4, 216),
    (5, 216),
    (5, 217),
    (6, 217),
    (6, 218),
    (7, 218),
    (7, 219),
    (8, 219),
    (8, 220),
    (9, 220),
    (9, 221),
    (10, 221),
    (10, 222),
    (11, 222),
    (11, 223),
    (12, 223),
    (12, 224),
    (13, 224),
    (13, 225),
    (14, 225),
    (14, 226),
    (15, 226),
    (15, 227),
    (16, 227),
    (16, 228),
    (17, 228),
    (17, 229),
    (18, 229),
    (18, 230),
    (19, 230),
    (19, 231),
    (20, 231),
    (20, 232),
    (21, 232),
    (21, 233),
    (22, 233),
    (22, 234),
    (23, 234),
    (23, 235),
    (24, 235),
    (24, 236),
    (25, 236),
    (25, 237),
    (26, 237),
    (26, 238),
    (27, 238),
    (27, 239),
    (28, 239),
    (28, 240),
    (29, 240),
    (29, 241),
    (30, 241),
    (30, 242),
    (4, 242),
    (4, 243),
    (5, 243),
    (5, 244),
    (6, 244),
    (6, 245),
    (7, 245),
    (7, 246),
    (8, 246),
    (8, 247),
    (9, 247),
    (9, 248),
    (10, 248),
    (10, 249),
    (11, 249),
    (11, 250),
    (12, 250),
    (12, 251),
    (13, 251),
    (13, 252),
    (14, 252),
    (14, 253),
    (15, 253),
    (15, 254),
    (16, 254);

-- ===========================================
-- TURMAS
-- Não existe mais versao_ativa na entidade Turma
-- ===========================================

INSERT INTO turma
(id_turma, codigo_turma, ano_letivo, numero_alunos, id_uc)
VALUES
    (1, 'ET-B4', '2022/2023', 28, 1),
    (2, 'EI-B8', '2022/2023', 13, 2),
    (3, 'EI-C6', '2022/2023', 99, 3),
    (4, 'MEI-PL-A1', '2022/2023', 40, 4),
    (5, 'LEIC-T1-11', '2026/2027', 25, 5),
    (6, 'LEIC-T2-11', '2026/2027', 26, 6),
    (7, 'LEIC-T3-11', '2026/2027', 27, 7),
    (8, 'LEIC-T4-11', '2026/2027', 28, 8),
    (9, 'LEIC-T5-11', '2026/2027', 29, 9),
    (10, 'LEIC-T1-12', '2026/2027', 30, 10),
    (11, 'LEIC-T2-12', '2026/2027', 31, 11),
    (12, 'LEIC-T3-12', '2026/2027', 32, 12),
    (13, 'LEIC-T4-12', '2026/2027', 33, 13),
    (14, 'LEIC-T5-12', '2026/2027', 34, 14),
    (15, 'LEIC-T1-21', '2026/2027', 35, 15),
    (16, 'LEIC-T2-21', '2026/2027', 36, 16),
    (17, 'LEIC-T3-21', '2026/2027', 37, 17),
    (18, 'LEIC-T4-21', '2026/2027', 38, 18),
    (19, 'LEIC-T5-21', '2026/2027', 39, 19),
    (20, 'LEIC-T1-22', '2026/2027', 40, 20),
    (21, 'LEIC-T2-22', '2026/2027', 41, 21),
    (22, 'LEIC-T3-22', '2026/2027', 42, 22),
    (23, 'LEIC-T4-22', '2026/2027', 43, 23),
    (24, 'LEIC-T5-22', '2026/2027', 44, 24),
    (25, 'LEIC-T1-31', '2026/2027', 45, 25),
    (26, 'LEIC-T2-31', '2026/2027', 46, 26),
    (27, 'LEIC-T3-31', '2026/2027', 47, 27),
    (28, 'LEIC-T4-31', '2026/2027', 48, 28),
    (29, 'LEIC-T5-31', '2026/2027', 49, 29),
    (30, 'LEIC-T1-32', '2026/2027', 50, 30),
    (31, 'LEIC-T2-32', '2026/2027', 51, 31),
    (32, 'LEIC-T3-32', '2026/2027', 52, 32),
    (33, 'LEIC-T4-32', '2026/2027', 53, 33),
    (34, 'LEIC-T5-32', '2026/2027', 54, 34),
    (35, 'LIGE2-T1-11', '2026/2027', 20, 35),
    (36, 'LIGE2-T2-11', '2026/2027', 21, 36),
    (37, 'LIGE2-T3-11', '2026/2027', 22, 37),
    (38, 'LIGE2-T4-11', '2026/2027', 23, 38),
    (39, 'LIGE2-T5-11', '2026/2027', 24, 39),
    (40, 'LIGE2-T1-12', '2026/2027', 25, 40),
    (41, 'LIGE2-T2-12', '2026/2027', 26, 41),
    (42, 'LIGE2-T3-12', '2026/2027', 27, 42),
    (43, 'LIGE2-T4-12', '2026/2027', 28, 43),
    (44, 'LIGE2-T5-12', '2026/2027', 29, 44),
    (45, 'LIGE2-T1-21', '2026/2027', 30, 45),
    (46, 'LIGE2-T2-21', '2026/2027', 31, 46),
    (47, 'LIGE2-T3-21', '2026/2027', 32, 47),
    (48, 'LIGE2-T4-21', '2026/2027', 33, 48),
    (49, 'LIGE2-T5-21', '2026/2027', 34, 49),
    (50, 'LIGE2-T1-22', '2026/2027', 35, 50),
    (51, 'LIGE2-T2-22', '2026/2027', 36, 51),
    (52, 'LIGE2-T3-22', '2026/2027', 37, 52),
    (53, 'LIGE2-T4-22', '2026/2027', 38, 53),
    (54, 'LIGE2-T5-22', '2026/2027', 39, 54),
    (55, 'LIGE2-T1-31', '2026/2027', 40, 55),
    (56, 'LIGE2-T2-31', '2026/2027', 41, 56),
    (57, 'LIGE2-T3-31', '2026/2027', 42, 57),
    (58, 'LIGE2-T4-31', '2026/2027', 43, 58),
    (59, 'LIGE2-T5-31', '2026/2027', 44, 59),
    (60, 'LIGE2-T1-32', '2026/2027', 45, 60),
    (61, 'LIGE2-T2-32', '2026/2027', 46, 61),
    (62, 'LIGE2-T3-32', '2026/2027', 47, 62),
    (63, 'LIGE2-T4-32', '2026/2027', 48, 63),
    (64, 'LIGE2-T5-32', '2026/2027', 49, 64),
    (65, 'LEEC-T1-11', '2026/2027', 50, 65),
    (66, 'LEEC-T2-11', '2026/2027', 51, 66),
    (67, 'LEEC-T3-11', '2026/2027', 52, 67),
    (68, 'LEEC-T4-11', '2026/2027', 53, 68),
    (69, 'LEEC-T5-11', '2026/2027', 54, 69),
    (70, 'LEEC-T1-12', '2026/2027', 20, 70),
    (71, 'LEEC-T2-12', '2026/2027', 21, 71),
    (72, 'LEEC-T3-12', '2026/2027', 22, 72),
    (73, 'LEEC-T4-12', '2026/2027', 23, 73),
    (74, 'LEEC-T5-12', '2026/2027', 24, 74),
    (75, 'LEEC-T1-21', '2026/2027', 25, 75),
    (76, 'LEEC-T2-21', '2026/2027', 26, 76),
    (77, 'LEEC-T3-21', '2026/2027', 27, 77),
    (78, 'LEEC-T4-21', '2026/2027', 28, 78),
    (79, 'LEEC-T5-21', '2026/2027', 29, 79),
    (80, 'LEEC-T1-22', '2026/2027', 30, 80),
    (81, 'LEEC-T2-22', '2026/2027', 31, 81),
    (82, 'LEEC-T3-22', '2026/2027', 32, 82),
    (83, 'LEEC-T4-22', '2026/2027', 33, 83),
    (84, 'LEEC-T5-22', '2026/2027', 34, 84),
    (85, 'LEEC-T1-31', '2026/2027', 35, 85),
    (86, 'LEEC-T2-31', '2026/2027', 36, 86),
    (87, 'LEEC-T3-31', '2026/2027', 37, 87),
    (88, 'LEEC-T4-31', '2026/2027', 38, 88),
    (89, 'LEEC-T5-31', '2026/2027', 39, 89),
    (90, 'LEEC-T1-32', '2026/2027', 40, 90),
    (91, 'LEEC-T2-32', '2026/2027', 41, 91),
    (92, 'LEEC-T3-32', '2026/2027', 42, 92),
    (93, 'LEEC-T4-32', '2026/2027', 43, 93),
    (94, 'LEEC-T5-32', '2026/2027', 44, 94),
    (95, 'LCD-T1-11', '2026/2027', 45, 95),
    (96, 'LCD-T2-11', '2026/2027', 46, 96),
    (97, 'LCD-T3-11', '2026/2027', 47, 97),
    (98, 'LCD-T4-11', '2026/2027', 48, 98),
    (99, 'LCD-T5-11', '2026/2027', 49, 99),
    (100, 'LCD-T1-12', '2026/2027', 50, 100),
    (101, 'LCD-T2-12', '2026/2027', 51, 101),
    (102, 'LCD-T3-12', '2026/2027', 52, 102),
    (103, 'LCD-T4-12', '2026/2027', 53, 103),
    (104, 'LCD-T5-12', '2026/2027', 54, 104),
    (105, 'LCD-T1-21', '2026/2027', 20, 105),
    (106, 'LCD-T2-21', '2026/2027', 21, 106),
    (107, 'LCD-T3-21', '2026/2027', 22, 107),
    (108, 'LCD-T4-21', '2026/2027', 23, 108),
    (109, 'LCD-T5-21', '2026/2027', 24, 109),
    (110, 'LCD-T1-22', '2026/2027', 25, 110),
    (111, 'LCD-T2-22', '2026/2027', 26, 111),
    (112, 'LCD-T3-22', '2026/2027', 27, 112),
    (113, 'LCD-T4-22', '2026/2027', 28, 113),
    (114, 'LCD-T5-22', '2026/2027', 29, 114),
    (115, 'LCD-T1-31', '2026/2027', 30, 115),
    (116, 'LCD-T2-31', '2026/2027', 31, 116),
    (117, 'LCD-T3-31', '2026/2027', 32, 117),
    (118, 'LCD-T4-31', '2026/2027', 33, 118),
    (119, 'LCD-T5-31', '2026/2027', 34, 119),
    (120, 'LCD-T1-32', '2026/2027', 35, 120),
    (121, 'LCD-T2-32', '2026/2027', 36, 121),
    (122, 'LCD-T3-32', '2026/2027', 37, 122),
    (123, 'LCD-T4-32', '2026/2027', 38, 123),
    (124, 'LCD-T5-32', '2026/2027', 39, 124),
    (125, 'LSI-T1-11', '2026/2027', 40, 125),
    (126, 'LSI-T2-11', '2026/2027', 41, 126),
    (127, 'LSI-T3-11', '2026/2027', 42, 127),
    (128, 'LSI-T4-11', '2026/2027', 43, 128),
    (129, 'LSI-T5-11', '2026/2027', 44, 129),
    (130, 'LSI-T1-12', '2026/2027', 45, 130),
    (131, 'LSI-T2-12', '2026/2027', 46, 131),
    (132, 'LSI-T3-12', '2026/2027', 47, 132),
    (133, 'LSI-T4-12', '2026/2027', 48, 133),
    (134, 'LSI-T5-12', '2026/2027', 49, 134),
    (135, 'LSI-T1-21', '2026/2027', 50, 135),
    (136, 'LSI-T2-21', '2026/2027', 51, 136),
    (137, 'LSI-T3-21', '2026/2027', 52, 137),
    (138, 'LSI-T4-21', '2026/2027', 53, 138),
    (139, 'LSI-T5-21', '2026/2027', 54, 139),
    (140, 'LSI-T1-22', '2026/2027', 20, 140),
    (141, 'LSI-T2-22', '2026/2027', 21, 141),
    (142, 'LSI-T3-22', '2026/2027', 22, 142),
    (143, 'LSI-T4-22', '2026/2027', 23, 143),
    (144, 'LSI-T5-22', '2026/2027', 24, 144),
    (145, 'LSI-T1-31', '2026/2027', 25, 145),
    (146, 'LSI-T2-31', '2026/2027', 26, 146),
    (147, 'LSI-T3-31', '2026/2027', 27, 147),
    (148, 'LSI-T4-31', '2026/2027', 28, 148),
    (149, 'LSI-T5-31', '2026/2027', 29, 149),
    (150, 'LSI-T1-32', '2026/2027', 30, 150),
    (151, 'LSI-T2-32', '2026/2027', 31, 151),
    (152, 'LSI-T3-32', '2026/2027', 32, 152),
    (153, 'LSI-T4-32', '2026/2027', 33, 153),
    (154, 'LSI-T5-32', '2026/2027', 34, 154),
    (155, 'MEI2-T1-11', '2026/2027', 35, 155),
    (156, 'MEI2-T2-11', '2026/2027', 36, 156),
    (157, 'MEI2-T3-11', '2026/2027', 37, 157),
    (158, 'MEI2-T4-11', '2026/2027', 38, 158),
    (159, 'MEI2-T5-11', '2026/2027', 39, 159),
    (160, 'MEI2-T1-12', '2026/2027', 40, 160),
    (161, 'MEI2-T2-12', '2026/2027', 41, 161),
    (162, 'MEI2-T3-12', '2026/2027', 42, 162),
    (163, 'MEI2-T4-12', '2026/2027', 43, 163),
    (164, 'MEI2-T5-12', '2026/2027', 44, 164),
    (165, 'MEI2-T1-21', '2026/2027', 45, 165),
    (166, 'MEI2-T2-21', '2026/2027', 46, 166),
    (167, 'MEI2-T3-21', '2026/2027', 47, 167),
    (168, 'MEI2-T4-21', '2026/2027', 48, 168),
    (169, 'MEI2-T5-21', '2026/2027', 49, 169),
    (170, 'MEI2-T1-22', '2026/2027', 50, 170),
    (171, 'MEI2-T2-22', '2026/2027', 51, 171),
    (172, 'MEI2-T3-22', '2026/2027', 52, 172),
    (173, 'MEI2-T4-22', '2026/2027', 53, 173),
    (174, 'MEI2-T5-22', '2026/2027', 54, 174),
    (175, 'MCD-T1-11', '2026/2027', 20, 175),
    (176, 'MCD-T2-11', '2026/2027', 21, 176),
    (177, 'MCD-T3-11', '2026/2027', 22, 177),
    (178, 'MCD-T4-11', '2026/2027', 23, 178),
    (179, 'MCD-T5-11', '2026/2027', 24, 179),
    (180, 'MCD-T1-12', '2026/2027', 25, 180),
    (181, 'MCD-T2-12', '2026/2027', 26, 181),
    (182, 'MCD-T3-12', '2026/2027', 27, 182),
    (183, 'MCD-T4-12', '2026/2027', 28, 183),
    (184, 'MCD-T5-12', '2026/2027', 29, 184),
    (185, 'MCD-T1-21', '2026/2027', 30, 185),
    (186, 'MCD-T2-21', '2026/2027', 31, 186),
    (187, 'MCD-T3-21', '2026/2027', 32, 187),
    (188, 'MCD-T4-21', '2026/2027', 33, 188),
    (189, 'MCD-T5-21', '2026/2027', 34, 189),
    (190, 'MCD-T1-22', '2026/2027', 35, 190),
    (191, 'MCD-T2-22', '2026/2027', 36, 191),
    (192, 'MCD-T3-22', '2026/2027', 37, 192),
    (193, 'MCD-T4-22', '2026/2027', 38, 193),
    (194, 'MCD-T5-22', '2026/2027', 39, 194),
    (195, 'MSEG-T1-11', '2026/2027', 40, 195),
    (196, 'MSEG-T2-11', '2026/2027', 41, 196),
    (197, 'MSEG-T3-11', '2026/2027', 42, 197),
    (198, 'MSEG-T4-11', '2026/2027', 43, 198),
    (199, 'MSEG-T5-11', '2026/2027', 44, 199),
    (200, 'MSEG-T1-12', '2026/2027', 45, 200),
    (201, 'MSEG-T2-12', '2026/2027', 46, 201),
    (202, 'MSEG-T3-12', '2026/2027', 47, 202),
    (203, 'MSEG-T4-12', '2026/2027', 48, 203),
    (204, 'MSEG-T5-12', '2026/2027', 49, 204),
    (205, 'MSEG-T1-21', '2026/2027', 50, 205),
    (206, 'MSEG-T2-21', '2026/2027', 51, 206),
    (207, 'MSEG-T3-21', '2026/2027', 52, 207),
    (208, 'MSEG-T4-21', '2026/2027', 53, 208),
    (209, 'MSEG-T5-21', '2026/2027', 54, 209),
    (210, 'MSEG-T1-22', '2026/2027', 20, 210),
    (211, 'MSEG-T2-22', '2026/2027', 21, 211),
    (212, 'MSEG-T3-22', '2026/2027', 22, 212),
    (213, 'MSEG-T4-22', '2026/2027', 23, 213),
    (214, 'MSEG-T5-22', '2026/2027', 24, 214),
    (215, 'MIA-T1-11', '2026/2027', 25, 215),
    (216, 'MIA-T2-11', '2026/2027', 26, 216),
    (217, 'MIA-T3-11', '2026/2027', 27, 217),
    (218, 'MIA-T4-11', '2026/2027', 28, 218),
    (219, 'MIA-T5-11', '2026/2027', 29, 219),
    (220, 'MIA-T1-12', '2026/2027', 30, 220),
    (221, 'MIA-T2-12', '2026/2027', 31, 221),
    (222, 'MIA-T3-12', '2026/2027', 32, 222),
    (223, 'MIA-T4-12', '2026/2027', 33, 223),
    (224, 'MIA-T5-12', '2026/2027', 34, 224),
    (225, 'MIA-T1-21', '2026/2027', 35, 225),
    (226, 'MIA-T2-21', '2026/2027', 36, 226),
    (227, 'MIA-T3-21', '2026/2027', 37, 227),
    (228, 'MIA-T4-21', '2026/2027', 38, 228),
    (229, 'MIA-T5-21', '2026/2027', 39, 229),
    (230, 'MIA-T1-22', '2026/2027', 40, 230),
    (231, 'MIA-T2-22', '2026/2027', 41, 231),
    (232, 'MIA-T3-22', '2026/2027', 42, 232),
    (233, 'MIA-T4-22', '2026/2027', 43, 233),
    (234, 'MIA-T5-22', '2026/2027', 44, 234),
    (235, 'MGTI-T1-11', '2026/2027', 45, 235),
    (236, 'MGTI-T2-11', '2026/2027', 46, 236),
    (237, 'MGTI-T3-11', '2026/2027', 47, 237),
    (238, 'MGTI-T4-11', '2026/2027', 48, 238),
    (239, 'MGTI-T5-11', '2026/2027', 49, 239),
    (240, 'MGTI-T1-12', '2026/2027', 50, 240),
    (241, 'MGTI-T2-12', '2026/2027', 51, 241),
    (242, 'MGTI-T3-12', '2026/2027', 52, 242),
    (243, 'MGTI-T4-12', '2026/2027', 53, 243),
    (244, 'MGTI-T5-12', '2026/2027', 54, 244),
    (245, 'MGTI-T1-21', '2026/2027', 20, 245),
    (246, 'MGTI-T2-21', '2026/2027', 21, 246),
    (247, 'MGTI-T3-21', '2026/2027', 22, 247),
    (248, 'MGTI-T4-21', '2026/2027', 23, 248),
    (249, 'MGTI-T5-21', '2026/2027', 24, 249),
    (250, 'MGTI-T1-22', '2026/2027', 25, 250),
    (251, 'MGTI-T2-22', '2026/2027', 26, 251),
    (252, 'MGTI-T3-22', '2026/2027', 27, 252),
    (253, 'MGTI-T4-22', '2026/2027', 28, 253),
    (254, 'MGTI-T5-22', '2026/2027', 29, 254);

-- ===========================================
-- ALUNOS INSCRITOS NAS TURMAS
-- Relação: utilizador_turma
-- ===========================================

INSERT INTO utilizador_turma
(id_utilizador, id_turma)
VALUES
    (3, 1),
    (3, 2);

-- ===========================================
-- SALAS
-- ===========================================

INSERT INTO sala
(id_sala, codigo, edificio, capacidade, tipo_sala, descricao)
VALUES
    (1, 'D1.06', 'Edifício II', 28, 'Laboratório', 'Laboratório de Informática'),
    (2, 'D1.04', 'Edifício II', 23, 'Laboratório', 'Laboratório de Informática'),
    (3, 'B1.03', 'Edifício II', 204, 'Auditório', 'Auditório principal'),
    (4, 'C6.10', 'Edifício II', 84, 'Sala de Aula', 'Sala de aulas'),
    (5, 'AA3.23', 'Ala Autónoma', 52, 'Sala de Aula', 'Sala para aulas de mestrado'),
    (6, 'S6', 'Edificio 2', 36, 'Laboratório', 'Sala 6'),
    (7, 'S7', 'Edificio 3', 37, 'Sala de Aula', 'Sala 7'),
    (8, 'S8', 'Edificio 4', 38, 'Sala de Aula', 'Sala 8'),
    (9, 'S9', 'Edificio 5', 39, 'Laboratório', 'Sala 9'),
    (10, 'S10', 'Edificio 1', 40, 'Sala de Aula', 'Sala 10'),
    (11, 'S11', 'Edificio 2', 41, 'Sala de Aula', 'Sala 11'),
    (12, 'S12', 'Edificio 3', 42, 'Laboratório', 'Sala 12'),
    (13, 'S13', 'Edificio 4', 43, 'Sala de Aula', 'Sala 13'),
    (14, 'S14', 'Edificio 5', 44, 'Sala de Aula', 'Sala 14'),
    (15, 'S15', 'Edificio 1', 45, 'Laboratório', 'Sala 15'),
    (16, 'S16', 'Edificio 2', 46, 'Sala de Aula', 'Sala 16'),
    (17, 'S17', 'Edificio 3', 47, 'Sala de Aula', 'Sala 17'),
    (18, 'S18', 'Edificio 4', 48, 'Laboratório', 'Sala 18'),
    (19, 'S19', 'Edificio 5', 49, 'Sala de Aula', 'Sala 19'),
    (20, 'S20', 'Edificio 1', 50, 'Sala de Aula', 'Sala 20'),
    (21, 'S21', 'Edificio 2', 51, 'Laboratório', 'Sala 21'),
(22, 'S22', 'Edificio 3', 52, 'Sala de Aula', 'Sala 22'),
(23, 'S23', 'Edificio 4', 53, 'Sala de Aula', 'Sala 23'),
(24, 'S24', 'Edificio 5', 54, 'Laboratório', 'Sala 24'),
(25, 'S25', 'Edificio 1', 55, 'Sala de Aula', 'Sala 25'),
(26, 'S26', 'Edificio 2', 56, 'Sala de Aula', 'Sala 26'),
(27, 'S27', 'Edificio 3', 57, 'Laboratório', 'Sala 27'),
(28, 'S28', 'Edificio 4', 58, 'Sala de Aula', 'Sala 28'),
(29, 'S29', 'Edificio 5', 59, 'Sala de Aula', 'Sala 29'),
(30, 'S30', 'Edificio 1', 60, 'Laboratório', 'Sala 30'),
(31, 'S31', 'Edificio 2', 61, 'Sala de Aula', 'Sala 31'),
(32, 'S32', 'Edificio 3', 62, 'Sala de Aula', 'Sala 32'),
(33, 'S33', 'Edificio 4', 63, 'Laboratório', 'Sala 33'),
(34, 'S34', 'Edificio 5', 64, 'Sala de Aula', 'Sala 34'),
(35, 'S35', 'Edificio 1', 65, 'Sala de Aula', 'Sala 35'),
(36, 'S36', 'Edificio 2', 66, 'Laboratório', 'Sala 36'),
(37, 'S37', 'Edificio 3', 67, 'Sala de Aula', 'Sala 37'),
(38, 'S38', 'Edificio 4', 68, 'Sala de Aula', 'Sala 38'),
(39, 'S39', 'Edificio 5', 69, 'Laboratório', 'Sala 39'),
(40, 'S40', 'Edificio 1', 70, 'Sala de Aula', 'Sala 40'),
(41, 'S41', 'Edificio 2', 71, 'Sala de Aula', 'Sala 41'),
(42, 'S42', 'Edificio 3', 72, 'Laboratório', 'Sala 42'),
(43, 'S43', 'Edificio 4', 73, 'Sala de Aula', 'Sala 43'),
(44, 'S44', 'Edificio 5', 74, 'Sala de Aula', 'Sala 44'),
(45, 'S45', 'Edificio 1', 75, 'Laboratório', 'Sala 45'),
(46, 'S46', 'Edificio 2', 76, 'Sala de Aula', 'Sala 46'),
(47, 'S47', 'Edificio 3', 77, 'Sala de Aula', 'Sala 47'),
(48, 'S48', 'Edificio 4', 78, 'Laboratório', 'Sala 48'),
(49, 'S49', 'Edificio 5', 79, 'Sala de Aula', 'Sala 49'),
(50, 'S50', 'Edificio 1', 80, 'Sala de Aula', 'Sala 50'),
(51, 'S51', 'Edificio 2', 81, 'Laboratório', 'Sala 51'),
(52, 'S52', 'Edificio 3', 82, 'Sala de Aula', 'Sala 52'),
(53, 'S53', 'Edificio 4', 83, 'Sala de Aula', 'Sala 53'),
(54, 'S54', 'Edificio 5', 84, 'Laboratório', 'Sala 54'),
(55, 'S55', 'Edificio 1', 85, 'Sala de Aula', 'Sala 55'),
(56, 'S56', 'Edificio 2', 86, 'Sala de Aula', 'Sala 56'),
(57, 'S57', 'Edificio 3', 87, 'Laboratório', 'Sala 57'),
(58, 'S58', 'Edificio 4', 88, 'Sala de Aula', 'Sala 58'),
(59, 'S59', 'Edificio 5', 89, 'Sala de Aula', 'Sala 59'),
(60, 'S60', 'Edificio 1', 90, 'Laboratório', 'Sala 60'),
(61, 'S61', 'Edificio 2', 91, 'Sala de Aula', 'Sala 61'),
(62, 'S62', 'Edificio 3', 92, 'Sala de Aula', 'Sala 62'),
(63, 'S63', 'Edificio 4', 93, 'Laboratório', 'Sala 63'),
(64, 'S64', 'Edificio 5', 94, 'Sala de Aula', 'Sala 64'),
(65, 'S65', 'Edificio 1', 95, 'Sala de Aula', 'Sala 65');

-- ===========================================
-- CARACTERÍSTICAS
-- ===========================================

INSERT INTO caracteristica
(id_caracteristica, codigo, descricao)
VALUES
    (1, 'LAB_INFO', 'Laboratório de Informática'),
    (2, 'BYOD', 'Bring Your Own Device'),
    (3, 'ANF', 'Anfiteatro'),
    (4, 'MESTRADO', 'Sala para ensino de mestrado'),
    (5, 'VIDEO', 'Videoconferência');

-- ===========================================
-- RELAÇÃO SALA-CARACTERÍSTICA
-- ===========================================

INSERT INTO sala_caracteristica
(id_sala, id_caracteristica)
VALUES
    (1, 1),
    (1, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    -- Sala 6 (Laboratório)
    (6, 1), -- LAB_INFO
    (6, 2), -- BYOD
    (6, 5), -- VIDEO

-- Sala 7 (Sala de Aula)
    (7, 2), -- BYOD
    (7, 3), -- ANF
    (7, 5), -- VIDEO

-- Sala 8 (Sala de Aula)
    (8, 2), -- BYOD
    (8, 4), -- MESTRADO
    (8, 5), -- VIDEO

-- Sala 9 (Laboratório)
    (9, 1), -- LAB_INFO
    (9, 2), -- BYOD
    (9, 4), -- MESTRADO

-- Sala 10 (Sala de Aula)
    (10, 2), -- BYOD
    (10, 3), -- ANF
    (10, 4), -- MESTRADO

-- Sala 11 (Sala de Aula)
    (11, 2), -- BYOD
    (11, 4), -- MESTRADO
    (11, 5), -- VIDEO

-- Sala 12 (Laboratório)
    (12, 1), -- LAB_INFO
    (12, 2), -- BYOD
    (12, 5), -- VIDEO

-- Sala 13 (Sala de Aula)
    (13, 2), -- BYOD
    (13, 3), -- ANF
    (13, 5), -- VIDEO

-- Sala 14 (Sala de Aula)
    (14, 2), -- BYOD
    (14, 4), -- MESTRADO
    (14, 5), -- VIDEO

-- Sala 15 (Laboratório)
    (15, 1), -- LAB_INFO
    (15, 2), -- BYOD
    (15, 4), -- MESTRADO

-- Sala 16 (Sala de Aula)
    (16, 2), -- BYOD
    (16, 3), -- ANF
    (16, 4), -- MESTRADO

-- Sala 17 (Sala de Aula)
    (17, 2), -- BYOD
    (17, 4), -- MESTRADO
    (17, 5), -- VIDEO

-- Sala 18 (Laboratório)
    (18, 1), -- LAB_INFO
    (18, 2), -- BYOD
    (18, 5), -- VIDEO

-- Sala 19 (Sala de Aula)
    (19, 2), -- BYOD
    (19, 3), -- ANF
    (19, 5), -- VIDEO

-- Sala 20 (Sala de Aula)
    (20, 2), -- BYOD
    (20, 4), -- MESTRADO
    (20, 5), -- VIDEO

-- Sala 21 (Laboratório)
    (21, 1), -- LAB_INFO
    (21, 2), -- BYOD
    (21, 4), -- MESTRADO
    -- Sala 22 (Sala de Aula)
    (22, 2), -- BYOD
    (22, 3), -- ANF
    (22, 5), -- VIDEO

-- Sala 23 (Sala de Aula)
    (23, 2), -- BYOD
    (23, 4), -- MESTRADO
    (23, 5), -- VIDEO

-- Sala 24 (Laboratório)
    (24, 1), -- LAB_INFO
    (24, 2), -- BYOD
    (24, 5), -- VIDEO

-- Sala 25 (Sala de Aula)
    (25, 2), -- BYOD
    (25, 3), -- ANF
    (25, 4), -- MESTRADO

-- Sala 26 (Sala de Aula)
    (26, 2), -- BYOD
    (26, 4), -- MESTRADO
    (26, 5), -- VIDEO

-- Sala 27 (Laboratório)
    (27, 1), -- LAB_INFO
    (27, 2), -- BYOD
    (27, 4), -- MESTRADO

-- Sala 28 (Sala de Aula)
    (28, 2), -- BYOD
    (28, 3), -- ANF
    (28, 5), -- VIDEO

-- Sala 29 (Sala de Aula)
    (29, 2), -- BYOD
    (29, 4), -- MESTRADO
    (29, 5), -- VIDEO

-- Sala 30 (Laboratório)
    (30, 1), -- LAB_INFO
    (30, 2), -- BYOD
    (30, 5), -- VIDEO

-- Sala 31 (Sala de Aula)
    (31, 2), -- BYOD
    (31, 3), -- ANF
    (31, 4), -- MESTRADO

-- Sala 32 (Sala de Aula)
    (32, 2), -- BYOD
    (32, 4), -- MESTRADO
    (32, 5), -- VIDEO

-- Sala 33 (Laboratório)
    (33, 1), -- LAB_INFO
    (33, 2), -- BYOD
    (33, 4), -- MESTRADO

-- Sala 34 (Sala de Aula)
    (34, 2), -- BYOD
    (34, 3), -- ANF
    (34, 5), -- VIDEO

-- Sala 35 (Sala de Aula)
    (35, 2), -- BYOD
    (35, 4), -- MESTRADO
    (35, 5), -- VIDEO
    -- Sala 36 (Laboratório)
    (36, 1), -- LAB_INFO
    (36, 2), -- BYOD
    (36, 5), -- VIDEO

-- Sala 37 (Sala de Aula)
    (37, 2), -- BYOD
    (37, 3), -- ANF
    (37, 4), -- MESTRADO

-- Sala 38 (Sala de Aula)
    (38, 2), -- BYOD
    (38, 4), -- MESTRADO
    (38, 5), -- VIDEO

-- Sala 39 (Laboratório)
    (39, 1), -- LAB_INFO
    (39, 2), -- BYOD
    (39, 4), -- MESTRADO

-- Sala 40 (Sala de Aula)
    (40, 2), -- BYOD
    (40, 3), -- ANF
    (40, 5), -- VIDEO

-- Sala 41 (Sala de Aula)
    (41, 2), -- BYOD
    (41, 4), -- MESTRADO
    (41, 5), -- VIDEO

-- Sala 42 (Laboratório)
    (42, 1), -- LAB_INFO
    (42, 2), -- BYOD
    (42, 5), -- VIDEO

-- Sala 43 (Sala de Aula)
    (43, 2), -- BYOD
    (43, 3), -- ANF
    (43, 4), -- MESTRADO

-- Sala 44 (Sala de Aula)
    (44, 2), -- BYOD
    (44, 4), -- MESTRADO
    (44, 5), -- VIDEO

-- Sala 45 (Laboratório)
    (45, 1), -- LAB_INFO
    (45, 2), -- BYOD
    (45, 4), -- MESTRADO

-- Sala 46 (Sala de Aula)
    (46, 2), -- BYOD
    (46, 3), -- ANF
    (46, 5), -- VIDEO

-- Sala 47 (Sala de Aula)
    (47, 2), -- BYOD
    (47, 4), -- MESTRADO
    (47, 5), -- VIDEO

-- Sala 48 (Laboratório)
    (48, 1), -- LAB_INFO
    (48, 2), -- BYOD
    (48, 5), -- VIDEO

-- Sala 49 (Sala de Aula)
    (49, 2), -- BYOD
    (49, 3), -- ANF
    (49, 4), -- MESTRADO

-- Sala 50 (Sala de Aula)
    (50, 2), -- BYOD
    (50, 4), -- MESTRADO
    (50, 5), -- VIDEO

-- Sala 51 (Laboratório)
    (51, 1), -- LAB_INFO
    (51, 2), -- BYOD
    (51, 4), -- MESTRADO

-- Sala 52 (Sala de Aula)
    (52, 2), -- BYOD
    (52, 3), -- ANF
    (52, 5), -- VIDEO

-- Sala 53 (Sala de Aula)
    (53, 2), -- BYOD
    (53, 4), -- MESTRADO
    (53, 5), -- VIDEO

-- Sala 54 (Laboratório)
    (54, 1), -- LAB_INFO
    (54, 2), -- BYOD
    (54, 5), -- VIDEO

-- Sala 55 (Sala de Aula)
    (55, 2), -- BYOD
    (55, 3), -- ANF
    (55, 4), -- MESTRADO
    -- Sala 56 (Sala de Aula)
    (56, 2), -- BYOD
    (56, 4), -- MESTRADO
    (56, 5), -- VIDEO

-- Sala 57 (Laboratório)
    (57, 1), -- LAB_INFO
    (57, 2), -- BYOD
    (57, 4), -- MESTRADO

-- Sala 58 (Sala de Aula)
    (58, 2), -- BYOD
    (58, 3), -- ANF
    (58, 5), -- VIDEO

-- Sala 59 (Sala de Aula)
    (59, 2), -- BYOD
    (59, 4), -- MESTRADO
    (59, 5), -- VIDEO

-- Sala 60 (Laboratório)
    (60, 1), -- LAB_INFO
    (60, 2), -- BYOD
    (60, 5), -- VIDEO

-- Sala 61 (Sala de Aula)
    (61, 2), -- BYOD
    (61, 3), -- ANF
    (61, 4), -- MESTRADO

-- Sala 62 (Sala de Aula)
    (62, 2), -- BYOD
    (62, 4), -- MESTRADO
    (62, 5), -- VIDEO

-- Sala 63 (Laboratório)
    (63, 1), -- LAB_INFO
    (63, 2), -- BYOD
    (63, 4), -- MESTRADO

-- Sala 64 (Sala de Aula)
    (64, 2), -- BYOD
    (64, 3), -- ANF
    (64, 5), -- VIDEO

-- Sala 65 (Sala de Aula)
    (65, 2), -- BYOD
    (65, 4), -- MESTRADO
    (65, 5); -- VIDEO




-- ===========================================
-- RELAÇÃO UC-CARACTERÍSTICA
-- ===========================================

INSERT INTO uc_caracteristica
(id_uc, id_caracteristica)
VALUES
    (1, 1),
    (2, 1),
    (3, 3),
    (4, 4),
    (5, 1),
    (6, 2),
    (7, 3),
    (8, 4),
    (9, 5),
    (10, 1),
    (11, 2),
    (12, 3),
    (13, 4),
    (14, 5),
    (15, 1),
    (16, 2),
    (17, 3),
    (18, 4),
    (19, 5),
    (20, 1),
    (21, 2),
    (22, 3),
    (23, 4),
    (24, 5),
    (25, 1),
    (26, 2),
    (27, 3),
    (28, 4),
    (29, 5),
    (30, 1),
    (31, 2),
    (32, 3),
    (33, 4),
    (34, 5),
    (35, 1),
    (36, 2),
    (37, 3),
    (38, 4),
    (39, 5),
    (40, 1),
    (41, 2),
    (42, 3),
    (43, 4),
    (44, 5),
    (45, 1),
    (46, 2),
    (47, 3),
    (48, 4),
    (49, 5),
    (50, 1),
    (51, 2),
    (52, 3),
    (53, 4),
    (54, 5),
    (55, 1),
    (56, 2),
    (57, 3),
    (58, 4),
    (59, 5),
    (60, 1),
    (61, 2),
    (62, 3),
    (63, 4),
    (64, 5),
    (65, 1),
    (66, 2),
    (67, 3),
    (68, 4),
    (69, 5),
    (70, 1),
    (71, 2),
    (72, 3),
    (73, 4),
    (74, 5),
    (75, 1),
    (76, 2),
    (77, 3),
    (78, 4),
    (79, 5),
    (80, 1),
    (81, 2),
    (82, 3),
    (83, 4),
    (84, 5),
    (85, 1),
    (86, 2),
    (87, 3),
    (88, 4),
    (89, 5),
    (90, 1),
    (91, 2),
    (92, 3),
    (93, 4),
    (94, 5),
    (95, 1),
    (96, 2),
    (97, 3),
    (98, 4),
    (99, 5),
    (100, 1),
    (101, 2),
    (102, 3),
    (103, 4),
    (104, 5),
    (105, 1),
    (106, 2),
    (107, 3),
    (108, 4),
    (109, 5),
    (110, 1),
    (111, 2),
    (112, 3),
    (113, 4),
    (114, 5),
    (115, 1),
    (116, 2),
    (117, 3),
    (118, 4),
    (119, 5),
    (120, 1),
    (121, 2),
    (122, 3),
    (123, 4),
    (124, 5),
    (125, 1),
    (126, 2),
    (127, 3),
    (128, 4),
    (129, 5),
    (130, 1),
    (131, 2),
    (132, 3),
    (133, 4),
    (134, 5),
    (135, 1),
    (136, 2),
    (137, 3),
    (138, 4),
    (139, 5),
    (140, 1),
    (141, 2),
    (142, 3),
    (143, 4),
    (144, 5),
    (145, 1),
    (146, 2),
    (147, 3),
    (148, 4),
    (149, 5),
    (150, 1),
    (151, 2),
    (152, 3),
    (153, 4),
    (154, 5),
    (155, 1),
    (156, 2),
    (157, 3),
    (158, 4),
    (159, 5),
    (160, 1),
    (161, 2),
    (162, 3),
    (163, 4),
    (164, 5),
    (165, 1),
    (166, 2),
    (167, 3),
    (168, 4),
    (169, 5),
    (170, 1),
    (171, 2),
    (172, 3),
    (173, 4),
    (174, 5),
    (175, 1),
    (176, 2),
    (177, 3),
    (178, 4),
    (179, 5),
    (180, 1),
    (181, 2),
    (182, 3),
    (183, 4),
    (184, 5),
    (185, 1),
    (186, 2),
    (187, 3),
    (188, 4),
    (189, 5),
    (190, 1),
    (191, 2),
    (192, 3),
    (193, 4),
    (194, 5),
    (195, 1),
    (196, 2),
    (197, 3),
    (198, 4),
    (199, 5),
    (200, 1),
    (201, 2),
    (202, 3),
    (203, 4),
    (204, 5),
    (205, 1),
    (206, 2),
    (207, 3),
    (208, 4),
    (209, 5),
    (210, 1),
    (211, 2),
    (212, 3),
    (213, 4),
    (214, 5),
    (215, 1),
    (216, 2),
    (217, 3),
    (218, 4),
    (219, 5),
    (220, 1),
    (221, 2),
    (222, 3),
    (223, 4),
    (224, 5),
    (225, 1),
    (226, 2),
    (227, 3),
    (228, 4),
    (229, 5),
    (230, 1),
    (231, 2),
    (232, 3),
    (233, 4),
    (234, 5),
    (235, 1),
    (236, 2),
    (237, 3),
    (238, 4),
    (239, 5),
    (240, 1),
    (241, 2),
    (242, 3),
    (243, 4),
    (244, 5),
    (245, 1),
    (246, 2),
    (247, 3),
    (248, 4),
    (249, 5),
    (250, 1),
    (251, 2),
    (252, 3),
    (253, 4),
    (254, 5);

-- ===========================================
-- PREFERÊNCIAS DOS PROFESSORES
-- ===========================================

INSERT INTO preferencia
(id, id_utilizador, prefere_manha, prefere_tarde, prefere_noite,
 max_horas_dia, max_horas_consecutivas,
 evitar_buracos_horario, concentrar_aulas)
VALUES
    (1, 1, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (2, 2, FALSE, TRUE, TRUE, 6, 3, TRUE, FALSE),
    (3, 3, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (4, 4, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (5, 5, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (6, 6, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (7, 7, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (8, 8, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (9, 9, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (10, 10, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (11, 11, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (12, 12, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (13, 13, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (14, 14, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (15, 15, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (16, 16, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (17, 17, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (18, 18, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (19, 19, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (20, 20, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (21, 21, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (22, 22, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (23, 23, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (24, 24, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (25, 25, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (26, 26, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (27, 27, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (28, 28, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (29, 29, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE),
    (30, 30, TRUE, TRUE, FALSE, 6, 4, TRUE, TRUE);

-- ===========================================
-- DISPONIBILIDADES DOS PROFESSORES
-- ===========================================

INSERT INTO disponibilidade
(id_utilizador, dia_semana, hora_inicio, hora_fim)
VALUES
    ( 1, 'SEGUNDA', '08:00:00', '18:00:00'),
    ( 1, 'TERCA', '08:00:00', '18:00:00'),
    ( 1, 'QUARTA', '08:00:00', '18:00:00'),
    ( 1, 'QUINTA', '08:00:00', '18:00:00'),
    ( 1, 'SEXTA', '08:00:00', '18:00:00'),

    ( 2, 'SEGUNDA', '14:00:00', '22:00:00'),
    ( 2, 'TERCA', '14:00:00', '22:00:00'),
    ( 2, 'QUARTA', '14:00:00', '22:00:00'),
    ( 2, 'QUINTA', '14:00:00', '22:00:00'),
    ( 2, 'SEXTA', '14:00:00', '22:00:00'),
    (3, 'SEGUNDA', '08:00:00', '22:00:00'),
    (3, 'TERCA', '08:00:00', '22:00:00'),
    (3, 'QUARTA', '08:00:00', '22:00:00'),
    (3, 'QUINTA', '08:00:00', '22:00:00'),
    (3, 'SEXTA', '08:00:00', '22:00:00'),
    (4, 'SEGUNDA', '08:00:00', '22:00:00'),
    (4, 'TERCA', '08:00:00', '22:00:00'),
    (4, 'QUARTA', '08:00:00', '22:00:00'),
    (4, 'QUINTA', '08:00:00', '22:00:00'),
    (4, 'SEXTA', '08:00:00', '22:00:00'),
    (5, 'SEGUNDA', '08:00:00', '22:00:00'),
    (5, 'TERCA', '08:00:00', '22:00:00'),
    (5, 'QUARTA', '08:00:00', '22:00:00'),
    (5, 'QUINTA', '08:00:00', '22:00:00'),
    (5, 'SEXTA', '08:00:00', '22:00:00'),
    (6, 'SEGUNDA', '08:00:00', '22:00:00'),
    (6, 'TERCA', '08:00:00', '22:00:00'),
    (6, 'QUARTA', '08:00:00', '22:00:00'),
    (6, 'QUINTA', '08:00:00', '22:00:00'),
    (6, 'SEXTA', '08:00:00', '22:00:00'),
    (7, 'SEGUNDA', '08:00:00', '22:00:00'),
    (7, 'TERCA', '08:00:00', '22:00:00'),
    (7, 'QUARTA', '08:00:00', '22:00:00'),
    (7, 'QUINTA', '08:00:00', '22:00:00'),
    (7, 'SEXTA', '08:00:00', '22:00:00'),
    (8, 'SEGUNDA', '08:00:00', '22:00:00'),
    (8, 'TERCA', '08:00:00', '22:00:00'),
    (8, 'QUARTA', '08:00:00', '22:00:00'),
    (8, 'QUINTA', '08:00:00', '22:00:00'),
    (8, 'SEXTA', '08:00:00', '22:00:00'),
    (9, 'SEGUNDA', '08:00:00', '22:00:00'),
    (9, 'TERCA', '08:00:00', '22:00:00'),
    (9, 'QUARTA', '08:00:00', '22:00:00'),
    (9, 'QUINTA', '08:00:00', '22:00:00'),
    (9, 'SEXTA', '08:00:00', '22:00:00'),
    (10, 'SEGUNDA', '08:00:00', '22:00:00'),
    (10, 'TERCA', '08:00:00', '22:00:00'),
    (10, 'QUARTA', '08:00:00', '22:00:00'),
    (10, 'QUINTA', '08:00:00', '22:00:00'),
    (10, 'SEXTA', '08:00:00', '22:00:00'),
    (11, 'SEGUNDA', '08:00:00', '22:00:00'),
    (11, 'TERCA', '08:00:00', '22:00:00'),
    (11, 'QUARTA', '08:00:00', '22:00:00'),
    (11, 'QUINTA', '08:00:00', '22:00:00'),
    (11, 'SEXTA', '08:00:00', '22:00:00'),
    (12, 'SEGUNDA', '08:00:00', '22:00:00'),
    (12, 'TERCA', '08:00:00', '22:00:00'),
    (12, 'QUARTA', '08:00:00', '22:00:00'),
    (12, 'QUINTA', '08:00:00', '22:00:00'),
    (12, 'SEXTA', '08:00:00', '22:00:00'),
    (13, 'SEGUNDA', '08:00:00', '22:00:00'),
    (13, 'TERCA', '08:00:00', '22:00:00'),
    (13, 'QUARTA', '08:00:00', '22:00:00'),
    (13, 'QUINTA', '08:00:00', '22:00:00'),
    (13, 'SEXTA', '08:00:00', '22:00:00'),
    (14, 'SEGUNDA', '08:00:00', '22:00:00'),
    (14, 'TERCA', '08:00:00', '22:00:00'),
    (14, 'QUARTA', '08:00:00', '22:00:00'),
    (14, 'QUINTA', '08:00:00', '22:00:00'),
    (14, 'SEXTA', '08:00:00', '22:00:00'),
    (15, 'SEGUNDA', '08:00:00', '22:00:00'),
    (15, 'TERCA', '08:00:00', '22:00:00'),
    (15, 'QUARTA', '08:00:00', '22:00:00'),
    (15, 'QUINTA', '08:00:00', '22:00:00'),
    (15, 'SEXTA', '08:00:00', '22:00:00'),
    (16, 'SEGUNDA', '08:00:00', '22:00:00'),
    (16, 'TERCA', '08:00:00', '22:00:00'),
    (16, 'QUARTA', '08:00:00', '22:00:00'),
    (16, 'QUINTA', '08:00:00', '22:00:00'),
    (16, 'SEXTA', '08:00:00', '22:00:00'),
    (17, 'SEGUNDA', '08:00:00', '22:00:00'),
    (17, 'TERCA', '08:00:00', '22:00:00'),
    (17, 'QUARTA', '08:00:00', '22:00:00'),
    (17, 'QUINTA', '08:00:00', '22:00:00'),
    (17, 'SEXTA', '08:00:00', '22:00:00'),
    (18, 'SEGUNDA', '08:00:00', '22:00:00'),
    (18, 'TERCA', '08:00:00', '22:00:00'),
    (18, 'QUARTA', '08:00:00', '22:00:00'),
    (18, 'QUINTA', '08:00:00', '22:00:00'),
    (18, 'SEXTA', '08:00:00', '22:00:00'),
    (19, 'SEGUNDA', '08:00:00', '22:00:00'),
    (19, 'TERCA', '08:00:00', '22:00:00'),
    (19, 'QUARTA', '08:00:00', '22:00:00'),
    (19, 'QUINTA', '08:00:00', '22:00:00'),
    (19, 'SEXTA', '08:00:00', '22:00:00'),
    (20, 'SEGUNDA', '08:00:00', '22:00:00'),
    (20, 'TERCA', '08:00:00', '22:00:00'),
    (20, 'QUARTA', '08:00:00', '22:00:00'),
    (20, 'QUINTA', '08:00:00', '22:00:00'),
    (20, 'SEXTA', '08:00:00', '22:00:00'),
    (21, 'SEGUNDA', '08:00:00', '22:00:00'),
    (21, 'TERCA', '08:00:00', '22:00:00'),
    (21, 'QUARTA', '08:00:00', '22:00:00'),
    (21, 'QUINTA', '08:00:00', '22:00:00'),
    (21, 'SEXTA', '08:00:00', '22:00:00'),
    (22, 'SEGUNDA', '08:00:00', '22:00:00'),
    (22, 'TERCA', '08:00:00', '22:00:00'),
    (22, 'QUARTA', '08:00:00', '22:00:00'),
    (22, 'QUINTA', '08:00:00', '22:00:00'),
    (22, 'SEXTA', '08:00:00', '22:00:00'),
    (23, 'SEGUNDA', '08:00:00', '22:00:00'),
    (23, 'TERCA', '08:00:00', '22:00:00'),
    (23, 'QUARTA', '08:00:00', '22:00:00'),
    (23, 'QUINTA', '08:00:00', '22:00:00'),
    (23, 'SEXTA', '08:00:00', '22:00:00'),
    (24, 'SEGUNDA', '08:00:00', '22:00:00'),
    (24, 'TERCA', '08:00:00', '22:00:00'),
    (24, 'QUARTA', '08:00:00', '22:00:00'),
    (24, 'QUINTA', '08:00:00', '22:00:00'),
    (24, 'SEXTA', '08:00:00', '22:00:00'),
    (25, 'SEGUNDA', '08:00:00', '22:00:00'),
    (25, 'TERCA', '08:00:00', '22:00:00'),
    (25, 'QUARTA', '08:00:00', '22:00:00'),
    (25, 'QUINTA', '08:00:00', '22:00:00'),
    (25, 'SEXTA', '08:00:00', '22:00:00'),
    (26, 'SEGUNDA', '08:00:00', '22:00:00'),
    (26, 'TERCA', '08:00:00', '22:00:00'),
    (26, 'QUARTA', '08:00:00', '22:00:00'),
    (26, 'QUINTA', '08:00:00', '22:00:00'),
    (26, 'SEXTA', '08:00:00', '22:00:00'),
    (27, 'SEGUNDA', '08:00:00', '22:00:00'),
    (27, 'TERCA', '08:00:00', '22:00:00'),
    (27, 'QUARTA', '08:00:00', '22:00:00'),
    (27, 'QUINTA', '08:00:00', '22:00:00'),
    (27, 'SEXTA', '08:00:00', '22:00:00'),
    (28, 'SEGUNDA', '08:00:00', '22:00:00'),
    (28, 'TERCA', '08:00:00', '22:00:00'),
    (28, 'QUARTA', '08:00:00', '22:00:00'),
    (28, 'QUINTA', '08:00:00', '22:00:00'),
    (28, 'SEXTA', '08:00:00', '22:00:00'),
    (29, 'SEGUNDA', '08:00:00', '22:00:00'),
    (29, 'TERCA', '08:00:00', '22:00:00'),
    (29, 'QUARTA', '08:00:00', '22:00:00'),
    (29, 'QUINTA', '08:00:00', '22:00:00'),
    (29, 'SEXTA', '08:00:00', '22:00:00'),
    (30, 'SEGUNDA', '08:00:00', '22:00:00'),
    (30, 'TERCA', '08:00:00', '22:00:00'),
    (30, 'QUARTA', '08:00:00', '22:00:00'),
    (30, 'QUINTA', '08:00:00', '22:00:00'),
    (30, 'SEXTA', '08:00:00', '22:00:00');

-- ===========================================
-- HORÁRIOS
-- A entidade Horario NÃO tem horaFim.
-- Por isso, hora_fim não é inserido.
-- ===========================================

INSERT INTO horario
(id_turma, id_sala, dia_semana, hora_inicio,
 hora_fim, estado, data_criacao, data_estado,
 id_professor_responsavel, versao)
VALUES
    ( 1, 1, 'SEXTA', '13:00:00', '17:00:00',
     'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 1, '1'),

    ( 2, 2, 'TERCA', '09:00:00', '13:00:00',
     'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 1, '1'),

    ( 3, 3, 'SEGUNDA', '14:00:00', '18:00:00',
     'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 2, '1'),

    ( 4, 4, 'SEGUNDA', '18:00:00', '22:00:00',
     'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 2, '1'),
    (5, 6, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (6, 7, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (7, 8, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (8, 9, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (9, 10, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (10, 11, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (11, 12, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (12, 13, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (13, 14, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (14, 15, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (15, 16, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (16, 17, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (17, 18, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (18, 19, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (19, 20, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (20, 21, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (21, 22, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (22, 23, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (23, 24, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (24, 25, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (25, 26, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (26, 27, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (27, 28, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (28, 29, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (29, 30, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (30, 31, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (31, 32, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (32, 33, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (33, 34, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (34, 35, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (35, 36, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (36, 37, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (37, 38, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (38, 39, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (39, 40, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (40, 41, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (41, 42, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (42, 43, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (43, 44, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (44, 45, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (45, 46, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (46, 47, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (47, 48, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (48, 49, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (49, 50, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (50, 51, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (51, 52, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (52, 53, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (53, 54, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (54, 55, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (55, 56, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (56, 57, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (57, 58, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (58, 59, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (59, 60, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (60, 61, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (61, 62, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (62, 63, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (63, 64, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (64, 65, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (65, 6, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (66, 7, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (67, 8, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (68, 9, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (69, 10, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (70, 11, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (71, 12, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (72, 13, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (73, 14, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (74, 15, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (75, 16, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (76, 17, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (77, 18, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (78, 19, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (79, 20, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (80, 21, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (81, 22, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (82, 23, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (83, 24, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (84, 25, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (85, 26, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (86, 27, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (87, 28, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (88, 29, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (89, 30, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (90, 31, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (91, 32, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (92, 33, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (93, 34, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (94, 35, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (95, 36, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (96, 37, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (97, 38, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (98, 39, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (99, 40, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (100, 41, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (101, 42, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (102, 43, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (103, 44, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (104, 45, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (105, 46, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (106, 47, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (107, 48, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (108, 49, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (109, 50, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (110, 51, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (111, 52, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (112, 53, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (113, 54, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (114, 55, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (115, 56, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (116, 57, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (117, 58, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (118, 59, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (119, 60, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (120, 61, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (121, 62, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (122, 63, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (123, 64, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (124, 65, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (125, 6, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (126, 7, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (127, 8, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (128, 9, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (129, 10, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (130, 11, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (131, 12, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (132, 13, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (133, 14, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (134, 15, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (135, 16, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (136, 17, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (137, 18, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (138, 19, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (139, 20, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (140, 21, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (141, 22, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (142, 23, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (143, 24, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (144, 25, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (145, 26, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (146, 27, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (147, 28, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (148, 29, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (149, 30, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (150, 31, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (151, 32, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (152, 33, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (153, 34, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (154, 35, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (155, 36, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (156, 37, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (157, 38, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (158, 39, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (159, 40, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (160, 41, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (161, 42, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (162, 43, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (163, 44, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (164, 45, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (165, 46, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (166, 47, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (167, 48, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (168, 49, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (169, 50, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (170, 51, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (171, 52, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (172, 53, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (173, 54, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (174, 55, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (175, 56, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (176, 57, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (177, 58, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (178, 59, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (179, 60, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (180, 61, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (181, 62, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (182, 63, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (183, 64, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (184, 65, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (185, 6, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (186, 7, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (187, 8, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (188, 9, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (189, 10, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (190, 11, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (191, 12, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (192, 13, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (193, 14, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (194, 15, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (195, 16, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (196, 17, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (197, 18, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (198, 19, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (199, 20, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (200, 21, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (201, 22, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (202, 23, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (203, 24, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (204, 25, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (205, 26, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (206, 27, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (207, 28, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (208, 29, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (209, 30, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (210, 31, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (211, 32, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (212, 33, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (213, 34, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (214, 35, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (215, 36, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (216, 37, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (217, 38, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (218, 39, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (219, 40, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (220, 41, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (221, 42, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (222, 43, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (223, 44, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (224, 45, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (225, 46, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (226, 47, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (227, 48, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1'),
    (228, 49, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 16, '1'),
    (229, 50, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 17, '1'),
    (230, 51, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 18, '1'),
    (231, 52, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 19, '1'),
    (232, 53, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 20, '1'),
    (233, 54, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 21, '1'),
    (234, 55, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 22, '1'),
    (235, 56, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 23, '1'),
    (236, 57, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 24, '1'),
    (237, 58, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 25, '1'),
    (238, 59, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 26, '1'),
    (239, 60, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 27, '1'),
    (240, 61, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 28, '1'),
    (241, 62, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 29, '1'),
    (242, 63, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 30, '1'),
    (243, 64, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 4, '1'),
    (244, 65, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 5, '1'),
    (245, 6, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 6, '1'),
    (246, 7, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 7, '1'),
    (247, 8, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 8, '1'),
    (248, 9, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 9, '1'),
    (249, 10, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 10, '1'),
    (250, 11, 'SEGUNDA', '08:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 11, '1'),
    (251, 12, 'TERCA', '10:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 12, '1'),
    (252, 13, 'QUARTA', '14:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 13, '1'),
    (253, 14, 'QUINTA', '16:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 14, '1'),
    (254, 15, 'SEXTA', '18:00:00', '22:00:00', 'ATIVO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 15, '1');
