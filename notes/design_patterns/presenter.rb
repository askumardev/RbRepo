# A small model object containing the product data used by the catalog.
Product = Struct.new(:name, :price)

# The model owns the catalog data and provides it to the presenter.
class ProductCatalog
  def initialize(products)
    @products = products
  end

  def all
    @products
  end
end

# The view is responsible only for rendering display-ready product data.
class ProductCatalogView
  def display(products)
    puts "Product catalog"
    products.each do |product|
      puts "#{product[:name]} - #{product[:price]}"
    end
  end
end

# The presenter gets model data, prepares it for display, and calls the view.
class ProductCatalogPresenter
  def initialize(catalog, view)
    @catalog = catalog
    @view = view
  end

  def show_products
    # Keep display formatting in the presenter rather than in the model or view.
    products = @catalog.all.map do |product|
      {
        name: product.name,
        price: format("$%.2f", product.price)
      }
    end

    @view.display(products)
  end
end

# Run this example when the file is executed directly, but not when it is required.
if $PROGRAM_NAME == __FILE__
  catalog = ProductCatalog.new([
    Product.new("Notebook", 3.5),
    Product.new("Pen", 1.25)
  ])
  view = ProductCatalogView.new

  ProductCatalogPresenter.new(catalog, view).show_products
end

# ruby rb/dp/presenter.rb