Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888185;
	b=1T3VUYGZ/ErGfVxqrg8BFAy0HT/0SwIxr1Zke+Nx5Is0YkHJrr4M4Ea0GkmJN96U6+BW
	 qByDKF5Ev8or7q8RhVnorsqWJ7z+TeB8GAJees4H1086l2azelbLBRmUrPb3vynf5kt8o
	 VNFMLQERQf9SYOisMBSVn3OiSByMrUoh4BiKfumo5MZmdIb4N1Kubu5Y2QfpnBNYbBGtZ
	 gDIDYqfVvBmwmSSuhueX+YW3qozWQ1jeKgjejfLlEVn3lMpwUfu+LtG7JafwQKvkPNJrZ
	 gWwH36+1ug5qLsVogwDLeSRQd3etVmLrw7tQ5fcH9lSUQTr7AHiaiCROUW9uz+OfI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888185;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=j+Qy79/MkwtsbzOSG9OQseFZ2ljL9v9b4owZnuVWZGs=;
	b=bgSxuOV4hA/+5cDo8X/3O9oQ1N7DD3ZqSUInIX6K8hkfumOyacv155SKXE4nCCFj2yFD
	 wHY708R8GdSDZKR6rn9YehoViE2kcsXtRKEKFArqFN5YZCg6YFLMUmXqcQyu7h4Gwo9Gj
	 /ew3sFgsEGOEpu8VEyjkMGE+a/LRpcTwCsf5AL8DOf0cizNFy9z7jbpMU6CWyECQmRFC6
	 rJP9WFMyCO6/0smH6PCDxI905DI7Ja3R7f2jY6bgnUgb3nTCgAsTfffdkwxGq9Y50OVws
	 vwkAJadFnEzLdsBOyAcfQ1JKusg8Akg3O2QbUxog3dyBeY0dkozguqqDSh2t7R1ptng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=FBHdjUfi;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6735F606A31F
	for <v9fs@lists.linux.dev>; Sat,  2 Jan 2027 11:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6735F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=FBHdjUfi
Received: from abreu.speedport.ip (p5dc554f8.dip0.t-ipconnect.de [93.197.84.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 8C1914C0E00F26;
	Sat, 02 Jan 2027 12:08:54 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Xiaolei Wang <wangxiaolei01@kaihong.com>,
	v9fs@lists.linux.dev
Subject: [PATCH v2] 9p/trans_virtio: Abort suspend for mounted channels, restore idle ones
Date: Sat,  2 Jan 2027 12:07:22 +0100
Message-ID: <20270102110722.169751-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798888135; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=j+Qy79/MkwtsbzOSG9OQseFZ2ljL9v9b4owZnuVWZGs=; 
	b=FBHdjUfi9cKicNMGqrpfiu/zHBJrTO9Svrppcu96HoArkM1/oSn/xSuw04vLDh7421V6CxEjdiUQ
	yEBcC2NVAilqy8T+edQ/VsTvCNdlh2sOYyQTlmAg/MmORdfKGj8fjrOkL/iLmpUT8NIkD933iguJDi
	8RBdyDK063g6WDJBr4mY25LQ5b7mlKgtZMmikuE4AbR8tsdZTZ0RZ4+xxwYuU0ZIL6BOwPAfjDuxdf
	VPkB+gEwCHvir0pkngTbgfMuehQZVYIYcFnvtVOMC62nzuOKWuTMqGmkqVvZOuXYHHKhdnm7zODabJ
	pto2O4AqIwR+cgLgD2GbpnAcBUciYjvw==

virtio-pci resets the device on hibernation, and on suspend unless the
device sets No_Soft_Reset. As the 9p virtio driver has no .freeze and
.restore callbacks, virtio_device_restore() sets DRIVER_OK on a device
without any virtqueue. Afterwards, every request on the channel waits
forever: a mounted 9p file system, for example the root file system of a
QEMU guest, hangs, and so does mounting an idle channel. In QEMU 11.1.2
with pm_test=devices, after a suspend with the idle channel unmounted,
mount(8) on it does not return, and killing it leaves it stuck in the
flush, so the next suspend aborts in the freezer:

    Freezing user space processes failed after 20.005 seconds (1 tasks refusing to freeze, wq_busy=0):
    task:mount           state:D stack:12992 pid:99    tgid:99    ppid:1      task_flags:0x400100 flags:0x00080002
    Call Trace:
     <TASK>
     __schedule+0x527/0xf80
     schedule+0x23/0xa0
     io_schedule+0x41/0x60
     p9_client_rpc+0x14d/0x420
     p9_client_flush.isra.0+0x9c/0x110
     p9_client_rpc+0x3e0/0x420
     p9_client_create+0x1dd/0x410
     v9fs_session_init+0x2b/0x240
     v9fs_get_tree+0x57/0x350
     vfs_get_tree+0x24/0xd0
     vfs_cmd_create+0x54/0xd0
     __do_sys_fsconfig+0x434/0x560
     do_syscall_64+0xdd/0x490
     entry_SYSCALL_64_after_hwframe+0x77/0x7f

Rebuilding the virtqueue alone would not save a mount: the device reset
makes the server drop the whole session (QEMU’s `virtio_9p_reset()` clunks
all fids), and the 9p client cannot recover a session.

So, implement .freeze to refuse with -EBUSY and an error message if the
channel is in use, which makes the suspend or hibernation abort cleanly
instead of leaving a hung mount behind:

    9pnet_virtio virtio2: mount tag idle in use, the device reset would lose the 9p session; unmount it to suspend or hibernate
    virtio-pci 0000:03:00.0: PM: pci_pm_suspend(): virtio_pci_suspend returns -16

For an idle channel, reset the device and delete the virtqueue in
.freeze, and set it up again in .restore, so the channel can be mounted
after resume. Hold virtio_9p_lock during both, so that a mount cannot
take the channel in between. While the channel has no virtqueue,
p9_virtio_create() treats it as busy.

If .restore fails, the driver stays bound without a virtqueue. So, skip
del_vqs() in the next .freeze or .remove then, as virtio-mmio would free
its IRQ a second time:

    Trying to free already-free IRQ 49
    WARNING: kernel/irq/manage.c:1915 at free_irq+0x19d/0x2d0, CPU#0: review-init.sh/78

Also let req_done() use the virtqueue it is called for instead of
chan->vq, which is still NULL if a misbehaving device raises an interrupt
before .restore has assigned it.

Tested in a QEMU 11.2.0 q35 guest (KVM) with x86_64_defconfig plus
kvm_guest.config, the root file system over virtio-9p, and suspend
(s2idle) and hibernation with pm_test=devices. The root and output
shares sit behind PCIe root ports with No_Soft_Reset; a third 9p device
without it is the test channel. Three runs each:

                                          base 4282ca8931bb8   patched
  A  suspend, test channel idle,
     then mount and read it               mount hangs          works
  B  suspend, test channel mounted        suspend succeeds,    -EBUSY, mount
                                          then hangs           still works
  C  hibernate, root mounted              hibernation          -EBUSY, root
     (test channel idle: freeze + thaw)   succeeds, then hangs works, test
                                                               channel mounts

Three more patched runs with KASAN, PROVE_LOCKING and DEBUG_ATOMIC_SLEEP
pass without reports.

QEMU command, and the commands in the guest for the idle channel:

    qemu-system-x86_64 -enable-kvm -cpu host -smp 2 -m 1G -machine q35 \
        -display none -no-reboot -nic none -serial file:console -kernel bzImage \
        -append "console=ttyS0,115200 root=root rootfstype=9p rootflags=trans=virtio,version=9p2000.L,cache=none ro init=/path/to/guest-init.sh no_console_suspend" \
        -fsdev local,id=root,path=/,security_model=none,readonly=on,multidevs=remap \
        -fsdev local,id=out,path=share,security_model=none,multidevs=remap \
        -fsdev local,id=idle,path=idle,security_model=none,readonly=on,multidevs=remap \
        -device pcie-root-port,id=rp1,bus=pcie.0,chassis=1 \
        -device pcie-root-port,id=rp2,bus=pcie.0,chassis=2 \
        -device pcie-root-port,id=rp3,bus=pcie.0,chassis=3 \
        -device virtio-9p-pci,fsdev=root,mount_tag=root,bus=rp1,x-pcie-pm-no-soft-reset=on \
        -device virtio-9p-pci,fsdev=out,mount_tag=out,bus=rp2,x-pcie-pm-no-soft-reset=on \
        -device virtio-9p-pci,fsdev=idle,mount_tag=idle,bus=rp3

    echo devices > /sys/power/pm_test
    echo freeze > /sys/power/state    # or: disk
    mount -t 9p -o trans=virtio,version=9p2000.L,cache=none idle /mnt/idle

The error paths were tested with temporary fault injection in .restore,
with the test channel on virtio-pci (q35) and on virtio-mmio (microvm): a
failed virtqueue setup, followed by another suspend or by an unbind, and a
call of req_done() before chan->vq is assigned. There are no warnings, and
the channel can be mounted again after the next successful .restore.

Not tested: real hibernation (image written and resumed), the virtio-ccw
transport, or other 9p servers than QEMU.

With the patch, hibernating a guest with a 9p root file system is no
longer possible at all; it fails with -EBUSY instead of hanging after
resume.

Cc: Xiaolei Wang <wangxiaolei01@kaihong.com>
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    v2:
    - Skip del_vqs() in .freeze and .remove if the previous .restore failed
      (Sashiko). Reproduced on virtio-mmio with an injected failure. virtio-pci
      tolerates the second call.
    - Use the vq argument in req_done(), and set ring_bufs_avail before the
      virtqueue exists (Sashiko). This needs a misbehaving device, and was
      reproduced only by calling req_done() early. No chan->lock is needed in
      .restore: req_done() no longer reads chan->vq, and there are no requests
      on an idle channel.
    - Add the QEMU command to the commit message.
    
    p9_virtio_probe() has a similar window before vdev->priv is set. Yuho Choi’s
    patch fixes that, and has the same one-line change in req_done():
    https://lore.kernel.org/all/20261215182251.3099912-1-oss.patchbox@gmail.com/
    
    v1: https://lore.kernel.org/all/20270101101024.133121-2-pmenzel@molgen.mpg.de/
    Review: https://lore.kernel.org/all/sashiko-outbox-295301@kernel.org/
    Related patch by Xiaolei Wang: https://lore.kernel.org/all/20261225061236.225560-1-wangxiaolei01@kaihong.com/
    
    Tool use: Claude Code (claude-opus-5-5, claude-opus-5-6) wrote the code
    change, the QEMU test harness, the commit message and these notes, and
    ran the tests.

 net/9p/trans_virtio.c | 85 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 81 insertions(+), 4 deletions(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf673..f8bc0279030b9 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -48,7 +48,8 @@ static atomic_t vp_pinned = ATOMIC_INIT(0);
  * @lock: protects multiple elements within this structure
  * @client: client instance
  * @vdev: virtio dev associated with this channel
- * @vq: virtio queue associated with this channel
+ * @vq: virtio queue associated with this channel, NULL while the device is
+ *	frozen for suspend or hibernation
  * @ring_bufs_avail: flag to indicate there is some available in the ring buf
  * @vc_wq: wait queue for waiting for thing to be added to ring buf
  * @p9_max_pages: maximum number of pinned pages
@@ -136,7 +137,7 @@ static void req_done(struct virtqueue *vq)
 	p9_debug(P9_DEBUG_TRANS, ": request done\n");
 
 	spin_lock_irqsave(&chan->lock, flags);
-	while ((req = virtqueue_get_buf(chan->vq, &len)) != NULL) {
+	while ((req = virtqueue_get_buf(vq, &len)) != NULL) {
 		if (!chan->ring_bufs_avail) {
 			chan->ring_bufs_avail = 1;
 			need_wakeup = true;
@@ -712,7 +713,7 @@ p9_virtio_create(struct p9_client *client, struct fs_context *fc)
 	mutex_lock(&virtio_9p_lock);
 	list_for_each_entry(chan, &virtio_chan_list, chan_list) {
 		if (!strcmp(devname, chan->tag)) {
-			if (!chan->inuse) {
+			if (!chan->inuse && chan->vq) {
 				chan->inuse = true;
 				found = 1;
 				break;
@@ -766,7 +767,12 @@ static void p9_virtio_remove(struct virtio_device *vdev)
 	mutex_unlock(&virtio_9p_lock);
 
 	virtio_reset_device(vdev);
-	vdev->config->del_vqs(vdev);
+	/*
+	 * After a failed restore there is no virtqueue, and a second
+	 * del_vqs() would free the IRQ of virtio-mmio again.
+	 */
+	if (chan->vq)
+		vdev->config->del_vqs(vdev);
 
 	sysfs_remove_file(&(vdev->dev.kobj), &dev_attr_mount_tag.attr);
 	kobject_uevent(&(vdev->dev.kobj), KOBJ_CHANGE);
@@ -776,6 +782,75 @@ static void p9_virtio_remove(struct virtio_device *vdev)
 
 }
 
+/**
+ * p9_virtio_freeze - prepare a virtio 9p device for suspend or hibernation
+ * @vdev: virtio device to freeze
+ *
+ * The transport resets the device on suspend and hibernation, and a reset
+ * makes the server drop all fids of the session.  The 9p client cannot
+ * recover from that, so refuse to freeze a channel that is in use, and abort
+ * the transition instead of hanging the mount after resume.  For an idle
+ * channel, delete the virtqueue, so that p9_virtio_restore() can set it up
+ * again.
+ *
+ * Return: 0 on success, -EBUSY if the channel is in use.
+ */
+
+static int p9_virtio_freeze(struct virtio_device *vdev)
+{
+	struct virtio_chan *chan = vdev->priv;
+
+	mutex_lock(&virtio_9p_lock);
+	if (chan->inuse) {
+		mutex_unlock(&virtio_9p_lock);
+		dev_err(&vdev->dev,
+			"mount tag %s in use, the device reset would lose the 9p session; unmount it to suspend or hibernate\n",
+			chan->tag);
+		return -EBUSY;
+	}
+
+	virtio_reset_device(vdev);
+	/* There is no virtqueue, if the previous restore failed. */
+	if (chan->vq)
+		vdev->config->del_vqs(vdev);
+	/* No new mounts on this channel until p9_virtio_restore(). */
+	chan->vq = NULL;
+	mutex_unlock(&virtio_9p_lock);
+
+	return 0;
+}
+
+/**
+ * p9_virtio_restore - set up a virtio 9p device again after resume
+ * @vdev: virtio device to restore
+ *
+ * Return: 0 on success, or a negative error code if the virtqueue cannot be
+ * set up again.  The channel then stays unavailable for mounts.
+ */
+
+static int p9_virtio_restore(struct virtio_device *vdev)
+{
+	struct virtio_chan *chan = vdev->priv;
+	struct virtqueue *vq;
+
+	mutex_lock(&virtio_9p_lock);
+	/* req_done() can run as soon as the virtqueue exists. */
+	chan->ring_bufs_avail = 1;
+	vq = virtio_find_single_vq(vdev, req_done, "requests");
+	if (IS_ERR(vq)) {
+		mutex_unlock(&virtio_9p_lock);
+		dev_err(&vdev->dev, "failed to set up virtqueue on restore: %pe\n",
+			vq);
+		return PTR_ERR(vq);
+	}
+
+	chan->vq = vq;
+	virtio_device_ready(vdev);
+	mutex_unlock(&virtio_9p_lock);
+
+	return 0;
+}
+
 static struct virtio_device_id id_table[] = {
 	{ VIRTIO_ID_9P, VIRTIO_DEV_ANY_ID },
 	{ 0 },
@@ -793,6 +868,8 @@ static struct virtio_driver p9_virtio_drv = {
 	.id_table	= id_table,
 	.probe		= p9_virtio_probe,
 	.remove		= p9_virtio_remove,
+	.freeze		= pm_sleep_ptr(p9_virtio_freeze),
+	.restore	= pm_sleep_ptr(p9_virtio_restore),
 };
 
 static struct p9_trans_module p9_virtio_trans = {

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1

