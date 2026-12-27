require "spec"
require "../src/ara5403"

describe Ara5403 do
  it "identifies itself in three languages" do
    Ara5403.summary("en").should contain("ARA 5403")
    Ara5403.summary("pt").should contain("ARA 5403")
    Ara5403.summary("es").should contain("ARA 5403")
  end

  it "has ideas in EN, PT and ES" do
    Ara5403::IDEAS.size.should eq(4)
    Ara5403::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5403.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5403::Task.new("a", true), Ara5403::Task.new("b")]
    Ara5403.tasks_done(tasks).should eq(1)
    guests = [Ara5403::Guest.new("Ana", 1, true), Ara5403::Guest.new("Bob", 2)]
    Ara5403.confirmed_count(guests).should eq(1)
    Ara5403.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5403.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5403::Moment.new("20:00", "toast"), Ara5403::Moment.new("19:00", "arrival")]
    Ara5403.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5403.search_ideas("", "en").size.should eq(4)
    Ara5403.privacy_note("en").should contain("device")
    Ara5403.privacy_note("pt").should contain("aparelho")
    Ara5403.privacy_note("es").should contain("dispositivo")
  end
end
