for i in {1..12}
do
    cp src/calendar/template.rs src/calendar/day$i.rs
    echo "pub mod day$i;" >> src/calendar/mod.rs
done
