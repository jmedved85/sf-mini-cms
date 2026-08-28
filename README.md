# HappyDot Mini CMS

This is my custom mini-cms for a custom website development with the latest Symfony (version 7). 
Backend is run by Symfony and Doctrine components.
For frontend it uses Twig and Bootstrap and some custom CSS and JavaScript.

This open-source project is intended for use in the development of my website projects and is actively maintained and improved. It uses default Symfony components as well as some recommended by Symfony, and I will follow Symfony's recommendations as much as possible in the future.

## Features

- User administration
- Display flash messages for actions
- Responsive design with Bootstrap
- Front preparation for custom HTML / CSS / Bootstrap design

## Requirements

- PHP 8.4 or higher
- Composer
- Symfony CLI
- Docker and Docker Compose

Optional:

- SQLite 3 (if you want to inspect the local database file directly)
- MariaDB/MySQL (only if you uncomment the optional database service in Docker)

## Prerequisites

Ensure you have the following installed on your machine:

- Docker
- Docker Compose
- Composer

## Docker Installation

- Check `docker/docker-notes.txt` file for more info

1. Run the setup script. It creates `.env.local`, configures SQLite by default, starts the containers, runs migrations, and prepares the app:

    ```bash
    bash setup.sh
    ```

2. If you want to use MariaDB/MySQL instead of SQLite, uncomment the optional database settings in `.env.local` and enable the matching service in `docker-compose.yml`.

3. If you prefer to do the setup manually, build and start the containers:

    ```bash
    docker compose up -d --build
    ```

4. Create a `.env.local` file and configure your database connection (SQLite) and other environment variables. Example:

    ```dotenv
    DATABASE_URL="sqlite:///%kernel.project_dir%/var/data/happy_dot-mini-cms.db"
    APP_ENV=dev
    APP_DEBUG=true
    ```

   Optional MySQL/MariaDB example:

    ```dotenv
    # DATABASE_URL=mysql://root:pass1234@mariadb-happy_dot_mini_cms:3306/happy_dot_mini_cms_dev
    # APP_ENV=dev
    # APP_DEBUG=true
    ```

5. Create the database and run migrations:

    ```bash
    docker compose exec php php bin/console doctrine:database:create
    docker compose exec php php bin/console doctrine:migrations:migrate
    ```

6. Insert dev users:
    These are just example credentials and passwords are hashed using `bin/console security:hash-password` command.

    ```bash
    DEFAULT ADMIN USER
    username: admin@net.com
    password: admin1234
    ```

    ```sql
    INSERT INTO `happy_dot-mini-cms_dev`.`user` (`id`, `email`, `user_name`, `password`, `roles`, `first_name`, `last_name`, `active`) VALUES (1, 'admin@net.com', 'admin', '$2y$13$woWveCWpnhEiWPirdbvZu.nBRaKujD07uaFiJhkI/eEtQs5z9S36e', '["ROLE_ADMIN"]', 'Admin', 'User', 1);
    ```

    ```bash
    DEFAULT USER
    username: user@net.com
    password: user1234
    ```

    ```sql
    INSERT INTO `happy_dot-mini-cms_dev`.`user` (`id`, `email`, `user_name`, `password`, `roles`, `first_name`, `last_name`, `active`) VALUES (2, 'user@net.com', 'user', '$2y$13$Yfbvi3rzhcRV4Y3Adw4q3ekiq4R01p0n.tEIpwK7ls7bdVivmHu4e', '["ROLE_USER"]', 'Joe', 'Doe', 1);
    ```

7. Start the Docker containers:

    ```bash
    sh up.sh
    ```

8. Run:

    ```bash
    composer install
    sh asset-map-compile.sh
    ```

9. Open your browser and navigate to `http://localhost:8080` or `http://localhost:8080/login`.

## Running Tests

To run the tests, use the following command:

    ```bash
    ./vendor/bin/phpunit
    ```

## Notes

For more instructions check additional notes in `notes.txt` text file.

## License

This project is licensed under the MIT License.

## Acknowledgements

- [Symfony](https://symfony.com/)
- [Bootstrap](https://getbootstrap.com/)
- [Doctrine](https://www.doctrine-project.org/)