class LocomotiveEngineer
  def self.generate_list_of_wagons(*args)
    # accepts an arbitrary number of wagon IDs. Each ID will be a positive integer.
    # The method should then return the given IDs as a single array.
    args
  end

  def self.fix_list_of_wagons(each_wagons_id, missing_wagons)
    # takes two arrays containing wagon IDs. It should reposition the
    # first two items of the first array to the end, and insert the values
    # from the second array behind (on the right hand side of) the locomotive
    # ID (1). The method should then return an array with the modifications.

    one, two, *rest = each_wagons_id
    ids = [*rest, one, two]

    i = ids.find_index(1)
    [*ids[..i], *missing_wagons, *ids[(i + 1)..]]
  end

  def self.add_missing_stops(route, **kwargs)
    # accepts a routing hash followed by a variable number of keyword arguments.
    # These arguments could be in the form of a hash holding one or more stops,
    # or any number of stop_<number>: "city" keyword pairs. Your method should
    # then return the routing hash updated with an additional key that holds a
    # array of all the added stops in order.
    route[:stops] = kwargs.values
    route
  end

  def self.extend_route_information(route, more_route_information)
    # accepts two hashes. The first hash contains the origin and destination cities
    # the train route runs between. The second hash contains other routing details
    # such as train speed, length, or temperature. The method should return a
    # consolidated hash with all routing information.
    { **route, **more_route_information }
  end
end