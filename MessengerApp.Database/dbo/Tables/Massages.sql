CREATE TABLE [dbo].[Messages] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [Text]      NVARCHAR (MAX) NOT NULL,                               
    [Timestamp] DATETIME2 (7)  NOT NULL DEFAULT GETDATE(),          
    [Status]    NVARCHAR (50)  NOT NULL DEFAULT N'Sent',             
    
    [ChatId]    INT            NOT NULL,                              
    [SenderId]  NVARCHAR (450) NOT NULL,                               

    CONSTRAINT [PK_Messages] PRIMARY KEY CLUSTERED ([Id] ASC),


    CONSTRAINT [FK_Messages_Chats_ChatId] FOREIGN KEY ([ChatId]) 
        REFERENCES [dbo].[Chats] ([Id]) 
        ON DELETE CASCADE,
   

    CONSTRAINT [FK_Messages_AspNetUsers_SenderId] FOREIGN KEY ([SenderId]) 
        REFERENCES [dbo].[AspNetUsers] ([Id]) 
        ON DELETE NO ACTION 
);

GO

