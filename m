Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884723;
	b=O4sGBGEqa0LItVvu2azny9nccQWhPh4Gue43tObL1p/Ki/bErMdT8RUKMg0AuzhBXIka
	 +Cerwo/kVqn2HNtlFm21jJ0oVmd3emW67PwVvaoZ3GtZHS9GJpDXKjd+wroLjWW2OtIDA
	 hd4RhhAckN0n8EnLXkF1SF3fbAQthgENgyDzbfl4jvErkYfRRNCzUrtR4CR6sGrCMdRmw
	 gcnQtWcCp3N1AbU5OyuhwyATpPcz/uRojWdSctA0tG5gDiljKF/QULrzWTWkxUTv5gQsj
	 +9g+NUqYlzoGkpKARKhH6tynJfE2eh+ArVyisE0nzb2nY6qXypWgWHquaj33yEtRNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r0+iplu+hZLmkQ4CWYJvOVxD3S1evVmdsIW+huZv/G0=;
	b=j6/jHmVqRGaFFr/Z2ehayBpYc92kZYEjQHGnFrf+r1iIDSzfQ1vxCO2WVMNOmx4oCYRe
	 rFRXxyBULnsQ6rphRIFdI9nbRRyCkg6oCWn8G8Db3+scptPxKcyciyFd5KtQhbGsDpsen
	 e0Tn6mf0YenFOw565C4+ac9iBv+8Eh+GMKEz7JgmSj1NrcFtGaxHZVJ386UShPrEI7fVb
	 IAE6To7EgVL0tZb0hjVAbI0ca6AT5qV0X/XhmPk/L+nxKkGyU1BUUzBPoQe/7zWnuqTEg
	 6IdxA5T+zWVKshbz98GadPYHqAqKTEn3r95NxUyQJy/Alqbx4OzaL4klNuUHrFwn/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7fYszjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC3C606A686
	for <v9fs@lists.linux.dev>; Sat,  2 Jan 2027 10:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7fYszjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D2F1F000D0;
	Sat,  2 Jan 2027 10:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884723;
	bh=r0+iplu+hZLmkQ4CWYJvOVxD3S1evVmdsIW+huZv/G0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A7fYszjA/B24DEdfPth5knfTw6ANkkNCMVtgVgoef+pjZ4tSP/+cAZzvRcjIzBpur
	 OhXdFcS6+W2DLraZeDT5vlJMaMbetc0nTYnu7YegONiBQZtMnGtv3o9zGP6xN4QnRn
	 uHfKIgfP3VaYDi75wws+qsE41iOm9L2dDZYo9LGVnloI4bZYNRLHxmOUjjhh2UP41t
	 XE0gZoMyINhuD2HVHER+ziDxlOdLjkKaz4Nhb+DlYUuSV/QU32T5PZUBdxQHbrKzYj
	 MU+Is0CTzUuvFFPUcNsoKg6/NZwGY5V5GqhCIzeyzpIfzt9O33DSCRO06UzCLBaoD8
	 C+vok6rFCpwLA==
Message-ID: <sashiko-outbox-295301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/trans_virtio: Abort suspend for mounted channels,
 restore idle ones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20270101101024.133121-2-pmenzel@molgen.mpg.de>
References: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
 <20270101101024.133121-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:12:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] 9p/trans_virtio: double del_vqs() in p9_virtio_freeze() and
  p9_virtio_remove()
- [Medium] 9p: NULL dereference and race with req_done() during
  p9_virtio_restore()
--

commit a76829a02623efd1e296e1e6699ff04818d5c6a9
Author: Paul Menzel <pmenzel@molgen.mpg.de>

9p/trans_virtio: Abort suspend for mounted channels, restore idle ones

This commit implements virtio .freeze and .restore callbacks for the 9p
virtio transport so suspend or hibernation aborts with -EBUSY if a channel
is mounted, while idle channels tear down and recreate their virtqueue
across resume.

> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index 9fa63e3ebf673..a1e6085f2bb42 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c

[ ... ]

> @@ -776,6 +777,72 @@ static void p9_virtio_remove(struct virtio_device *v=
dev)

[ ... ]

> +static int p9_virtio_freeze(struct virtio_device *vdev)
> +{
> +	struct virtio_chan *chan =3D vdev->priv;
> +
> +	mutex_lock(&virtio_9p_lock);
> +	if (chan->inuse) {
> +		mutex_unlock(&virtio_9p_lock);
> +		dev_err(&vdev->dev,
> +			"mount tag %s in use, the device reset would lose the 9p session; unm=
ount it to suspend or hibernate\n",
> +			chan->tag);
> +		return -EBUSY;
> +	}
> +
> +	virtio_reset_device(vdev);
> +	vdev->config->del_vqs(vdev);
> +	/* No new mounts on this channel until p9_virtio_restore(). */
> +	chan->vq =3D NULL;
> +	mutex_unlock(&virtio_9p_lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Can vdev->config->del_vqs(vdev) be called twice if p9_virtio_restore() fail=
s?

After p9_virtio_freeze() deletes the virtqueue and clears chan->vq, a failed
virtio_find_single_vq() in p9_virtio_restore() leaves the driver bound with
chan->vq =3D=3D NULL and no active virtqueue.  A later p9_virtio_remove() on
unbind, or another p9_virtio_freeze() (for example during hibernation
power_down() after a failed thaw), then calls del_vqs() again.

On virtio-mmio, vm_del_vqs() unconditionally calls free_irq(), which hits
WARN(1, "Trying to free already-free IRQ ...") in __free_irq().  Guarding
vdev->config->del_vqs(vdev) with if (chan->vq) in both p9_virtio_freeze()
and p9_virtio_remove() (while keeping virtio_reset_device() on remove)
avoids the double cleanup.

[ ... ]

> +static int p9_virtio_restore(struct virtio_device *vdev)
> +{
> +	struct virtio_chan *chan =3D vdev->priv;
> +	struct virtqueue *vq;
> +
> +	mutex_lock(&virtio_9p_lock);
> +	vq =3D virtio_find_single_vq(vdev, req_done, "requests");
> +	if (IS_ERR(vq)) {
> +		mutex_unlock(&virtio_9p_lock);
> +		dev_err(&vdev->dev, "failed to set up virtqueue on restore: %pe\n",
> +			vq);
> +		return PTR_ERR(vq);
> +	}
> +
> +	chan->vq =3D vq;
> +	chan->ring_bufs_avail =3D 1;
> +	virtio_device_ready(vdev);
> +	mutex_unlock(&virtio_9p_lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Can an early interrupt during virtio_find_single_vq() hit a NULL pointer
dereference in req_done()?

Because CONFIG_VIRTIO_HARDEN_NOTIFICATION depends on BROKEN and is disabled,
vq->broken starts false once virtio_find_single_vq() registers the IRQ.
req_done() ignores its vq parameter and passes chan->vq to
virtqueue_get_buf(), so if a buggy or hostile device reports a used entry
and injects an interrupt before chan->vq is assigned, it crashes in hardirq
context:

CPU0                                 CPU1 (<hardirq>)
p9_virtio_restore()
  virtio_find_single_vq()
    request_irq(..., vring_interrupt)
                                     vring_interrupt()
                                       req_done(vq)
                                         virtqueue_get_buf(chan->vq, ...)
                                           <-- NULL pointer dereference
  chan->vq =3D vq;

The writes to chan->vq and chan->ring_bufs_avail also happen without
chan->lock, racing with req_done() which accesses both under chan->lock.
Passing vq directly to virtqueue_get_buf() in req_done() and updating
chan->vq and chan->ring_bufs_avail under spin_lock_irqsave(&chan->lock,
flags) closes both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101101024.1331=
21-2-pmenzel@molgen.mpg.de?part=3D1
