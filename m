Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492415;
	b=2/kD1CiT2Ql6NR7rkFT9bR9sTN6r1feToUVlQURj1rq/UVVafDcQITX9E/ekYM3MIkla
	 PL0XYCc6kyn/hO7ixt/qdM3cihS5FUB99fjT2dzEDT4JZbFEuWkjQvIFOtVsp2qK2o9L7
	 9av5PF06HN5+gixP/35oYlVH/AgdiBXD65ykaVo/gf1JsjQlCMe0+pEeoKixVgHLy3nOz
	 oYpfw8Fd4Db9jZYkw3SLmFgnxk/yPhJ6HAdhNazuHZkh9dN814g71tHg2R8VPGQTQ/uC6
	 OM64kosa2EZq0Oa024kZoxeePNICYC82xHj30l0kF/Qh0XOe0OUmKwS7zHzKImxl/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492415;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p/+tzWv2Npp1uBgp8InEM3xOwWOo/AqiNQUSNYJ68Vg=;
	b=vvs6Qz/d+EvSpa+S2Pu2QuX69a4CH218/bHRa7/ZddCI2Ju7Ky83W1CfusaTF4C2rVd6
	 yLf6bPSqsaBUL+N5hxfDwI5sE6X4aifZwdZQsc4tC8V4J22YvtcfltzwhjKTvZHHWHiQg
	 E/iAtmygmWcbU6aY7rPWhPdn8PvEMhM+0xv5d2OJMtn8l4bzJlYNfm8ygP181ErhKbMmj
	 pVlelz42YYtxivL7ZaOaprdPyZ7Kll5CfjrRlSX+v8zj1GVk+/X/GvHGIOka5lyqOObla
	 QiGoeTueO6hy7ZJ6kbfriR0Y0DPOjIZiAxl6gTovW8aJrqKrZvvRvZPsZUkQsVSjFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNSiLP1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC854606A31F;
	Mon, 28 Dec 2026 21:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNSiLP1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D121F000DB;
	Mon, 28 Dec 2026 21:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492415;
	bh=p/+tzWv2Npp1uBgp8InEM3xOwWOo/AqiNQUSNYJ68Vg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cNSiLP1z8SBEG7zZnXoOYngN/J9dpB3f8/zzjy55xj3UYAkLMPaszLN/n7FGodRzz
	 wZ3P+T5o7TCSQQDGDQ8ENyBpvpFpt87ekRLwqslo1OGTcbG9gFumxpwK+Ro7gJPnJi
	 SPuraQYY+OisNVi4KQLFA3hTI387L6p3RBzx3hYOQtC/GmXavpwFMhJl+vG4Is6p8+
	 diY275DTozGEbT5n+kHW3gPaDzQ8d0A0/Rzo953vOQbA095IG+YIZ+Ox/8IrlYRCx/
	 nlNRb+xM1Cy+j9t0pJGSdh6HVprq2gdmR8wSfEtRratUreU4eXER45qXC0SldAuamW
	 cnisEI4fOsWSA==
Subject:
 Re: [PATCH] 9p/trans_virtio: refuse hibernation in the virtio transport
From: netdev-bot+sashiko@kernel.org
To: wangxiaolei01@kaihong.com
Cc: ericvh@kernel.org, lucho@ionkov.net, asmadeus@codewreck.org,
 linux_oss@crudebyte.com, simon.horman@corigine.com, v9fs@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Mon, 28 Dec 2026 21:13:34 +0000
Message-ID: <179849241433.2435140.9442960456236724079@kernel.org>
In-Reply-To: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
References: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] An idle 9p channel (probed but not mounted) is left with a dead
  virtqueue after any suspend/resume, and the first mount on it hangs…
- [Medium] The commit message does not match what the patch does in this
  tree.
- [Medium] p9_virtio_freeze() has a check-then-act race with
  p9_virtio_create() when CONFIG_SUSPEND_FREEZER=n.
- [Low] The commit fixes a user-visible bug, where every access to a
  virtio 9p mount hangs after suspend/resume on a default QEMU…
- [Low] The new pr_warn() in p9_virtio_freeze() hardcodes a '9pnet-
  virtio: ' prefix although the file already defines pr_fmt as…

--

9p/trans_virtio: refuse hibernation in the virtio transport

This commit adds freeze and restore callbacks to the 9p virtio transport.
The freeze callback returns -EOPNOTSUPP when a client is attached to the
channel, and lets the transition proceed when the channel is idle. The
restore callback is an empty stub that returns 0.

> 9p/trans_virtio: refuse hibernation in the virtio transport

[ ... ]

> For s2idle and S3 the hang comes from the device being reset on resume.
> QEMU can advertise No_Soft_Reset in the PCI PM capability, and with
> x-pcie-pm-no-soft-reset=on the virtio PCI layer skips the reset, so the
> s2idle and S3 paths never call into the driver at all: the filesystem
> keeps working across the suspend without any help from 9p.

[ ... ]

> Since No_Soft_Reset already makes s2idle and S3 work with no driver
> involvement, there is no reason to build a second recovery mechanism for
> the remaining S4 case alone.

[Severity: Medium]
Is this description accurate for the tree the patch applies to? Nothing
under drivers/virtio/ appears to handle No_Soft_Reset here.

In drivers/virtio/virtio_pci_common.c, virtio_pci_pm_ops uses one pair of
callbacks for every system sleep state:

	SET_SYSTEM_SLEEP_PM_OPS(virtio_pci_freeze, virtio_pci_restore)

so s2idle, S3 and S4 all seem to reach the new callback:

virtio_pci_freeze()
  virtio_device_freeze()
    p9_virtio_freeze()

p9_virtio_freeze() in net/9p/trans_virtio.c only checks chan->inuse, so with
a 9p filesystem mounted, wouldn't all three now fail with -EOPNOTSUPP
regardless of the x-pcie-pm-no-soft-reset setting?

virtio_mmio_pm_ops in drivers/virtio/virtio_mmio.c is wired up the same way,
and virtio-mmio has no PCI PM capability at all.

If this depends on No_Soft_Reset support in virtio-pci, could that be present
first and named as a prerequisite? Otherwise, could the subject and body say
that every system sleep state is refused while 9p is mounted?

> Without a ->freeze callback virtio_device_freeze() succeeds, the system
> goes to sleep and the damage only shows up after resume.  Refuse the
> transition explicitly instead.
>
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

[Severity: Low]
This isn't a bug in the code, but should there be a Fixes: tag here? The
message describes a user-visible hang on virtio 9p mounts after
suspend/resume on a default QEMU configuration, and Signed-off-by is the only
trailer.

If the change relies on virtio-pci No_Soft_Reset support, could that
prerequisite also be named for anyone backporting this?

> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index e757f06013043..de08a3228db8f 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c
> @@ -764,8 +764,29 @@ static void p9_virtio_remove(struct virtio_device *vdev)

[ ... ]

> +#ifdef CONFIG_PM_SLEEP
> +static int p9_virtio_freeze(struct virtio_device *vdev)
> +{
> +	struct virtio_chan *chan = vdev->priv;
> +	int ret = 0;
> +
> +	mutex_lock(&virtio_9p_lock);
> +	if (chan->inuse) {
> +		pr_warn("9pnet-virtio: suspend/resume not yet supported\n");

[Severity: Low]
This isn't a functional bug, but does the prefix get printed twice here?
net/9p/trans_virtio.c already has:

	#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

so when p9_virtio_freeze() refuses a suspend with a 9p filesystem mounted,
the message would come out as:

	9pnet_virtio: 9pnet-virtio: suspend/resume not yet supported

It also doesn't say which device or mount tag blocked the suspend. Could the
literal prefix be dropped, or could this be dev_warn(&vdev->dev, ...) so the
device is identified?

> +		ret = -EOPNOTSUPP;
> +	}
> +	mutex_unlock(&virtio_9p_lock);
> +
> +	return ret;

[Severity: Medium]
Can a mount attach to the channel after p9_virtio_freeze() drops
virtio_9p_lock here? The idle check passes and 0 is returned, but nothing
records that the channel is now frozen.

With CONFIG_SUSPEND_FREEZER=n, suspend_freeze_processes() is a stub that
returns 0, so userspace keeps running during device suspend:

CPU1
p9_virtio_freeze()
   chan->inuse is false
   mutex_unlock(&virtio_9p_lock);
   return 0;

CPU2
p9_virtio_create()
   mutex_lock(&virtio_9p_lock);
   if (!chan->inuse) {
           chan->inuse = true;
           found = 1;
           break;
   }

CPU2 then sends its first request on a device that is being suspended.
virtio_device_restore() later resets the device, so would that request be
lost and the mount hang in p9_client_rpc()?

With the default CONFIG_SUSPEND_FREEZER=y, user tasks are frozen before
device suspend and this doesn't occur. The option can only be disabled where
ARCH_WANTS_FREEZER_CONTROL or BROKEN is set, for example PowerPC with
ADB_PMU.

Could a per-channel frozen flag be set under virtio_9p_lock together with the
idle check, make p9_virtio_create() reject the channel while it is set, and
be cleared once restore has rebuilt the queue?

If freeze is changed to call del_vqs() without blocking new attachments, the
same window could let p9_virtio_request() use a freed virtqueue.

> +}
>  
> +static int p9_virtio_restore(struct virtio_device *vdev)
> +{
> +	return 0;
>  }

[Severity: High]
Does this leave an idle 9p channel with an unusable virtqueue after resume?

When the device is probed but not mounted, p9_virtio_freeze() returns 0
without resetting the device or deleting the virtqueue. On resume,
virtio_device_restore() in drivers/virtio/virtio.c does:

	virtio_reset_device(dev);
	...
	if (drv->restore) {
		ret = drv->restore(dev);
	...
	/* If restore didn't do it, mark device DRIVER_OK ourselves. */
	if (!(dev->config->get_status(dev) & VIRTIO_CONFIG_S_DRIVER_OK))
		virtio_device_ready(dev);

The reset discards the queue size, ring addresses and enable state. The only
place they are set up is p9_virtio_probe():

	chan->vq = virtio_find_single_vq(vdev, req_done, "requests");

Since p9_virtio_restore() returns 0 without repeating that, chan->vq still
points at the old vring while the device has no queue configured.

p9_virtio_create() only checks chan->inuse, so the first mount after resume
would claim this channel:

p9_client_create()
  p9_virtio_create()
  p9_client_version()
    p9_client_rpc()
      p9_virtio_request()
        virtqueue_kick(chan->vq)
      wait_event_killable()

Would that wait ever finish? It has no timeout, and on a fatal signal the
flush request goes to the same queue, where the P9_TFLUSH branch in
p9_client_rpc() clears the pending signal and waits again.

chan->inuse then stays true, so later suspends would be refused and
p9_virtio_remove() would keep waiting for the channel to be released.

Can an aborted suspend trigger this too? With one idle and one mounted 9p
device, the idle one may freeze first, and it is then reset when the PM core
unwinds after the mounted one returns -EOPNOTSUPP.

The missing queue setup on resume predates this patch, but the new callbacks
explicitly let idle channels suspend and then report a successful restore.

virtio_fs also has an empty restore, but virtio_fs_freeze() always refuses,
so its stub never follows a successful freeze. virtinput_restore() rebuilds
its virtqueues and calls virtio_device_ready().

Could freeze reset the device and delete the virtqueue, with restore calling
virtio_find_single_vq(), updating chan->vq, calling virtio_device_ready() and
propagating any error?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225061236.225560-1-wangxiaolei01%40kaihong.com
