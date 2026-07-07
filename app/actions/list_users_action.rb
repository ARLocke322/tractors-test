# frozen_string_literal: true

class ListUsersAction < Spike::Action
  repository_for User

  query QueryParams
  responds_with UserListPayload

  def call
    users = user_repository.all
    UserSerializer.many(
      users,
      meta: {
        limit: params.limit,
        offset: params.offset,
        search_term: params.search_term,
        total: users.count
      }
    )
  end
end
