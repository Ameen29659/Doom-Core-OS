#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/proc_fs.h>
#include <linux/seq_file.h>
#include <linux/mm.h>
#include <linux/sysinfo.h>

#define PROC_NAME "memstat_g1"
#define WARNING_MB 72

static struct proc_dir_entry *entry;

static int memstat_show(struct seq_file *m, void *v)
{
    struct sysinfo info;
    unsigned long total, free, used;

    si_meminfo(&info);

    total = (info.totalram * info.mem_unit) / (1024 * 1024);
    free = (info.freeram * info.mem_unit) / (1024 * 1024);
    used = total - free;

    seq_printf(m, "=== DOOM-CORE OS ===\n");
    seq_printf(m, "Group 1 - Memory Management\n");
    seq_printf(m, "Total Memory: %lu MB\n", total);
    seq_printf(m, "Used Memory: %lu MB\n", used);
    seq_printf(m, "Free Memory: %lu MB\n", free);

    if (free < WARNING_MB)
        seq_printf(m, "WARNING: Low Memory!\n");
    else
        seq_printf(m, "Memory Status: NORMAL\n");

    return 0;
}

static int memstat_open(struct inode *inode, struct file *file)
{
    return single_open(file, memstat_show, NULL);
}

static const struct proc_ops memstat_ops = {
    .proc_open = memstat_open,
    .proc_read = seq_read,
    .proc_lseek = seq_lseek,
    .proc_release = single_release,
};

static int __init memstat_init(void)
{
    entry = proc_create(PROC_NAME, 0444, NULL, &memstat_ops);

    if (!entry)
        return -ENOMEM;

    pr_info("DOOM-CORE OS: Memory module loaded\n");
    return 0;
}

static void __exit memstat_exit(void)
{
    proc_remove(entry);
    pr_info("DOOM-CORE OS: Memory module unloaded\n");
}

module_init(memstat_init);
module_exit(memstat_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("Group 1");
MODULE_DESCRIPTION("DOOM-CORE OS Memory Management Module");
