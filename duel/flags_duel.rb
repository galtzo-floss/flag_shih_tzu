# frozen_string_literal: true

require "flag_shih_tzu"

setup do
  @model_class = Class.new do
    def self.class_attribute(*attrs)
      attrs.each do |attr|
        define_singleton_method(attr) { instance_variable_get(:"@#{attr}") }
        define_singleton_method(:"#{attr}=") { |v| instance_variable_set(:"@#{attr}", v) }
      end
    end

    def self.scope(*)
    end

    def self.table_name
      "spaceships"
    end

    def self.connection
      @connection ||= Struct.new(:adapter_name).new("PostgreSQL")
    end

    include FlagShihTzu

    has_flags 1 => :warpdrive,
      2 => :shields,
      3 => :electrolytes,
      4 => :photon_torpedoes,
      5 => :cloaking_device,
      6 => :tractor_beam,
      7 => :hyperdrive,
      8 => :transporter,
      :column => "flags",
      :check_for_column => false

    def initialize(flags = 0)
      @attrs = {"flags" => flags}
    end

    def [](col)
      @attrs[col.to_s]
    end

    def []=(col, val)
      @attrs[col.to_s] = val
    end
  end

  @record = @model_class.new(0)
end

duel "flag_shih_tzu: toggle and query 8 boolean bitmask flags" do
  @record.warpdrive = true
  @record.shields = true
  @record.cloaking_device = true
  @record.hyperdrive = false
  @record.warpdrive? && @record.shields? && @record.cloaking_device? && !@record.hyperdrive?
end

duel "flag_shih_tzu: sql_condition_for_flag across 8 flags" do
  @model_class.flag_mapping["flags"].keys.map do |flag|
    @model_class.send(:sql_condition_for_flag, flag, "flags", true)
  end
end
