module NightWindow
  record Fragment, ticket : String, text : String, mood : Symbol
  class Tray
    getter waiting = [] of Fragment
    getter withdrawn = [] of Fragment
    def deposit(fragment : Fragment); @waiting << fragment; end
    def draw : Fragment?
      return nil if @waiting.empty?
      fragment = @waiting.delete_at(Random.rand(@waiting.size)); @withdrawn << fragment; fragment
    end
    def return(fragment : Fragment); @withdrawn.delete(fragment); @waiting << fragment; end
  end
end
