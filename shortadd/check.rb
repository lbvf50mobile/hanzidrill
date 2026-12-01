#!/usr/bin/env ruby

raise "Need file name" if ARGV.empty?
words = ARGV[0]
raise "Need file to be" if ! File.exist?(words)
data = File.readlines(words).map{|line|
  hnz,pin,eng = line.split(" ")
  [hnz,pin,eng,hnz+pin+".mp3",hnz+pin+".gif", hnz+pin+".md"]}

prefix = ENV.fetch('hanziprefix')
puts prefix

# Printus resultus aqius.
data.each do |hnz,pin,eng, snd, gif, md|
  puts "#{hnz} = #{eng}: #{snd} #{gif} #{md}"
end
