
CREATE TABLE [dbo].[tbl_user] (
    [Id]       INT            IDENTITY (1, 1) NOT NULL,
    [username] NVARCHAR (50)  NOT NULL,
    [email]    NVARCHAR (50)  NOT NULL,
    [password] NVARCHAR (50)  NOT NULL,
    [gender]   NVARCHAR (10)  NOT NULL,
    [hobbies]  NVARCHAR (MAX) NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

Go;

CREATE TABLE [dbo].[tbl_cources] (
    [cource_Id]   INT           IDENTITY (1, 1) NOT NULL,
    [cource_name] NVARCHAR (50) NOT NULL,
    PRIMARY KEY CLUSTERED ([cource_Id] ASC)
);

Go;

CREATE TABLE [dbo].[tbl_student_cource] (
    [Id]        INT NOT NULL,
    [cource_id] INT NOT NULL,
    CONSTRAINT [FK_tbl_student_cource_To_tbl_user] FOREIGN KEY ([Id]) REFERENCES [dbo].[tbl_user] ([Id]),
    CONSTRAINT [FK_tbl_student_cource_To_tbl_cource] FOREIGN KEY ([cource_id]) REFERENCES [dbo].[tbl_cources] ([cource_Id])
);