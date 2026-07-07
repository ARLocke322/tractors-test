# frozen_string_literal: true

module Spike
  class Action
    class ExpectsCollector
      def query(type) = (@query_type = type)
      def query_type  = @query_type
      def body(type) = (@body_type = type)
      def body_type  = @body_type
    end

    @registry = []
    class << self
      attr_reader :registry
    end

    def self.inherited(subclass)
      super
      Action.registry << subclass
    end

    def self.expects
      collector = ExpectsCollector.new
      yield collector
      @query_type = collector.query_type if collector.query_type
      @body_type  = collector.body_type  if collector.body_type
    end

    def self.query(query_type) = expects {|req| req.query query_type}
    def self.body(body_type) = expects {|req| req.body body_type}

    def self.responds_with(type) = (@response_type = type)

    def self.query_type    = @query_type
    def self.body_type    = @body_type
    def self.response_type = @response_type

    def self.finalize!     = freeze

    def initialize(params) = (@params = params)
    attr_reader :params
  end
end
