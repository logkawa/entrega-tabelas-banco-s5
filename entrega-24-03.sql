-- questao 1
CREATE TABLE [dbo].[person] (
    [ID]        INT IDENTITY (1, 1) NOT NULL,
    [nome]      INT NULL,
    [sobrenome] INT NULL,
    [idade]     INT NULL,
    CONSTRAINT [PK_person] PRIMARY KEY CLUSTERED ([Id] ASC),
    check (idade > 0)
);


--questao 2
ALTER TABLE [dbo].[person]
ADD CONSTRAINT [UQ_person] UNIQUE([ID], [nome], [sobrenome]);


--questao 3
ALTER TABLE [dbo].[person]
ALTER COLUMN [idade] INT NOT NULL;


-- questao 4
CREATE TABLE [dbo].[address] (
    [ID]        INT IDENTITY (1, 1) NOT NULL,
    [rua]      VARCHAR(100) NULL,
    CONSTRAINT [PK_address] PRIMARY KEY CLUSTERED ([ID] ASC)
);

ALTER TABLE [dbo].[person]
ADD [address] INT NULL;

ALTER TABLE [dbo].[person]
ADD CONSTRAINT [FK_person_address]
FOREIGN KEY ([address]) REFERENCES [dbo].[address]([ID]);