
CREATE TABLE [dbo].[UserChats] (
    [UserId]    NVARCHAR (450) NOT NULL,
    [ChatId]    INT            NOT NULL,
    [JoinedAt]  DATETIME2 (7)  NOT NULL DEFAULT GETDATE(),
    [IsAdmin]   BIT            NOT NULL DEFAULT 0,                      
    
    CONSTRAINT [PK_UserChats] PRIMARY KEY CLUSTERED ([UserId] ASC, [ChatId] ASC),

    
    CONSTRAINT [FK_UserChats_AspNetUsers_UserId] FOREIGN KEY ([UserId]) 
        REFERENCES [dbo].[AspNetUsers] ([Id]) 
        ON DELETE CASCADE,
    
   
    CONSTRAINT [FK_UserChats_Chats_ChatId] FOREIGN KEY ([ChatId]) 
        REFERENCES [dbo].[Chats] ([Id]) 
        ON DELETE CASCADE
);

GO
CREATE NONCLUSTERED INDEX [IX_UserChats_ChatId]
    ON [dbo].[UserChats]([ChatId] ASC);