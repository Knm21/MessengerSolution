CREATE TABLE [dbo].[Chats] (
    [Id]            INT            IDENTITY (1, 1) NOT NULL,
    [Name]          NVARCHAR (255) NULL,                               
    [IsGroupChat]   BIT            NOT NULL DEFAULT 0,                  
    [CreatedAt]     DATETIME2 (7)  NOT NULL DEFAULT GETDATE(),          
    [CreatorId]     NVARCHAR (450) NULL,                               

    
    [LastMessageText] NVARCHAR (MAX) NULL,                             
    [LastMessageTime] DATETIME2 (7)  NULL,                             
    CONSTRAINT [PK_Chats] PRIMARY KEY CLUSTERED ([Id] ASC),
    
    
    CONSTRAINT [FK_Chats_AspNetUsers_CreatorId] FOREIGN KEY ([CreatorId]) 
        REFERENCES [dbo].[AspNetUsers] ([Id]) 
        ON DELETE SET NULL 
);

GO

CREATE NONCLUSTERED INDEX [IX_Chats_CreatorId]
    ON [dbo].[Chats]([CreatorId] ASC);
