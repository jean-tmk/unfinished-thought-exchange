-module(night_clerk).
-export([open_window/1, deposit/2, withdraw/1, return_fragment/2]).
open_window(Fragments) -> #{waiting => Fragments, out => [], closed => false}.
deposit(Text, Window = #{waiting := Waiting}) when byte_size(Text) >= 8 -> Window#{waiting := Waiting ++ [Text]};
deposit(_, Window) -> {error, fragment_too_short, Window}.
withdraw(Window = #{waiting := []}) -> {error, window_empty, Window};
withdraw(Window = #{waiting := [Next | Rest], out := Out}) -> {ok, Next, Window#{waiting := Rest, out := [Next | Out]}}.
return_fragment(Text, Window = #{waiting := Waiting, out := Out}) -> Window#{waiting := [Text | Waiting], out := lists:delete(Text, Out)}.
