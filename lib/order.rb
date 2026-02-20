module TreesitterFixtures
  class OrderStatus
    PENDING = 'PENDING'
    CONFIRMED = 'CONFIRMED'
    DELIVERED = 'DELIVERED'
  end

  class OrderItem
    attr_accessor :product_id, :quantity, :price

    def initialize(product_id, quantity, price)
      @product_id = product_id
      @quantity = quantity
      @price = price
    end

    def subtotal
      @price * @quantity
    end
  end

  class Order
    attr_reader :id, :created_at
    attr_accessor :status

    def initialize(id, items = [])
      @id = id
      @items = items
      @status = OrderStatus::PENDING
      @created_at = Time.now
    end

    def add_item(item)
      @items << item
    end

    def calculate_total
      @items.sum(&:subtotal)
    end
  end
end
