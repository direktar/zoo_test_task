# Проект "Зоопарк"
## Перше рішення: ActiveRecord Scopes

Реалізація фільтрації за допомогою ActiveRecord `scopes` безпосередньо у моделі `Animal`.

*   `zoo/app/models/animal.rb`

## Друге рішення: ServiceObject + QueryObject + Dry::Monads

Більш архітектурно відокремлене рішення, що використовує сервісні об'єкти та об'єкти запитів для бізнес-логіки та фільтрації, з обробкою результатів за допомогою `Dry::Monads`.

*   `zoo/app/queries/animal_query.rb`
*   `zoo/app/services/animal_filter_service.rb`
*   `zoo/app/services/application_service.rb`
