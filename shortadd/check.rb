#!/usr/bin/env ruby

raise "Need file name" if ARGV.empty?
words = ARGV[0]
raise "Need file to be" if ! File.exist?(words)
data = File.readlines(words).map{|line|
  hnz,pin,eng = line.split(" ")
  [hnz,pin,eng,hnz+pin+".mp3",hnz+pin+".gif", hnz+pin+".md"]}

prefix = ENV.fetch('hanziprefix')
puts "https://www.strokeorder.com/"
puts "https://ttsfree.online/"
# puts prefix

# Printus resultus aqius.
data.each do |hnz,pin,eng, snd, gif, md|
  path_snd = File.join(prefix,"docs", "data", snd)
  path_gif = File.join(prefix, "docs", "data", gif)
  path_md  = File.join(prefix,"_shortwords", md)
  es = File.exist?(path_snd) ? "OK" : "NO"
  eg = File.exist?(path_gif) ? "OK" : "NO" 
  em = File.exist?(path_md) ? "OK" : "NO" 
  puts "#{hnz} = #{eng}: #{snd}:#{es} #{gif}:#{eg} #{md}:#{em}"
  
end
