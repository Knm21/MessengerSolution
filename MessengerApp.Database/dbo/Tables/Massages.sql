CREATE TABLE [dbo].[Messages] (
    [Id]        INT            IDENTITY (1, 1) NOT NULL,
    [Text]      NVARCHAR (MAX) NOT NULL,                               -- Вміст повідомлення
    [Timestamp] DATETIME2 (7)  NOT NULL DEFAULT GETDATE(),          -- Час відправлення
    [Status]    NVARCHAR (50)  NOT NULL DEFAULT N'Sent',             -- Статус: Sent, Delivered, Read
    
    [ChatId]    INT            NOT NULL,                               -- FK до Chats: в якому чаті відправлено
    [SenderId]  NVARCHAR (450) NOT NULL,                               -- FK до AspNetUsers: хто відправив

    CONSTRAINT [PK_Messages] PRIMARY KEY CLUSTERED ([Id] ASC),

    -- Зв'язок з Chats
    CONSTRAINT [FK_Messages_Chats_ChatId] FOREIGN KEY ([ChatId]) 
        REFERENCES [dbo].[Chats] ([Id]) 
        ON DELETE CASCADE, -- Видалити повідомлення, якщо видалено чат
    
    -- Зв'язок з AspNetUsers
    CONSTRAINT [FK_Messages_AspNetUsers_SenderId] FOREIGN KEY ([SenderId]) 
        REFERENCES [dbo].[AspNetUsers] ([Id]) 
        ON DELETE NO ACTION -- НЕ видаляти користувача, якщо він відправив повідомлення
);

GO
-- Індекси для швидкого пошуку повідомлень у чаті та за відправником
